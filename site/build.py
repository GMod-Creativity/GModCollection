"""Builds the GModCollection search site from every info.md in the repo.

    python site/build.py            build into site/dist
    python site/build.py --serve    build, then preview on http://localhost:8777
    python site/build.py --check    only list problems in the info.md files

Only the standard library is required. If Pillow is installed, small
thumbnails are made; without it the site loads the full-size images.
"""
import argparse
import collections
import concurrent.futures
import datetime
import functools
import hashlib
import html
import http.server
import json
import lzma
import os
import re
import shutil
import urllib.parse

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
DIST = os.path.join(HERE, "dist")
REPO = os.environ.get("GITHUB_REPOSITORY", "GMod-Creativity/GModCollection")
BRANCH = os.environ.get("GITHUB_REF_NAME", "main")
PORT = 8777
# where the site is published, for the addresses that search engines get
SITE = "https://gmod-creativity.github.io/GModCollection/"

# folder (relative to GarrysMod/garrysmod/) -> name on the site, where files go
TYPES = {
    "data/expression2": ("Expression 2", "garrysmod/data/expression2"),
    "data/advdupe2": ("Advanced Duplicator 2", "garrysmod/data/advdupe2"),
    "data/adv_duplicator": ("Advanced Duplicator", "garrysmod/data/adv_duplicator"),
    "data/pac3": ("PAC3", "garrysmod/data/pac3"),
    "data/starfall": ("Starfall", "garrysmod/data/starfall"),
    "data/cpuchip": ("ZCPU", "garrysmod/data/cpuchip"),
    "data/gpuchip": ("ZGPU", "garrysmod/data/gpuchip"),
    "data/expadv2": ("Expression Advanced", "garrysmod/data/expadv2"),
    "data/expadv3": ("Expression Advanced", "garrysmod/data/expadv3"),
    "dupes": ("Dupe", "garrysmod/dupes"),
    "maps": ("Map", "garrysmod/maps"),
    "data/other/projects": ("Large project", ""),
}
# "Pack Type" in the info.md of packs -> name on the site
CONTENTS = {
    "expression2": "Expression 2", "expression 2": "Expression 2", "e2files": "Expression 2",
    "expressiongate": "Expression 1",
    "advdupe2": "Advanced Duplicator 2", "adv_duplicator": "Advanced Duplicator",
    "starfall": "Starfall", "pac3": "PAC3", "pac3_editor": "PAC3", "expadv": "Expression Advanced",
    "expadv2": "Expression Advanced", "cpuchip": "ZCPU", "gpuchip": "ZGPU", "spuchip": "ZSPU",
    "fpgachip": "FPGA", "maps": "Map", "lua": "Lua", "php": "PHP", "python": "Python",
    "obj": "3D model", "textures": "Textures",
}
CODE_TYPES = {"Expression 2", "Starfall", "ZCPU", "ZGPU", "Expression Advanced"}
VERSION = re.compile(
    r"^(v?\d+(\.\d+)*( beta)?|var\d+|original|early version|repurposed|fix(ed\b.*)?|updated?_edit"
    r"|edit.*|.*_edit|v\d+_edit.*)$", re.I)
# where a project was found -> name in the "Found on" filter
SITES = {
    "wiremod.com": "Wiremod forum", "youtube.com": "YouTube", "youtu.be": "YouTube",
    "pastebin.com": "Pastebin", "github.com": "GitHub", "gist.github.com": "GitHub",
    "steamcommunity.com": "Steam Community", "reddit.com": "Reddit", "moddb.com": "ModDB",
    "facepunch.com": "Facepunch", "gamebanana.com": "GameBanana",
    "dropbox.com": "Dropbox", "dl.dropbox.com": "Dropbox", "dl.dropboxusercontent.com": "Dropbox",
    "mediafire.com": "MediaFire", "drive.google.com": "Google Drive",
}
# these only store files, so nobody would look for a project there
FILE_HOSTS = re.compile(
    r"(dropbox|dropboxusercontent|mediafire|drive\.google|mixtape|imgur|githubusercontent)\.", re.I)
IMAGE = re.compile(r"\.(png|jpe?g|gif|webp)$", re.I)
JUNK = re.compile(r"(^|/)(thumbs\.db|desktop\.ini|\.gitignore|\.gitattributes)$", re.I)


def native(rel):
    """Real path for a repo path. The prefix lifts Windows' 260 character limit."""
    path = os.path.join(ROOT, *rel.split("/"))
    return "\\\\?\\" + path if os.name == "nt" else path


def read(rel):
    with open(native(rel), "rb") as f:
        return f.read().decode("utf-8-sig", "replace").replace("\r\n", "\n")


def list_files():
    base = native("GarrysMod")
    out = {}
    for folder, _, names in os.walk(base):
        for name in names:
            full = os.path.join(folder, name)
            rel = "GarrysMod/" + os.path.relpath(full, base).replace("\\", "/")
            if not JUNK.search(rel):
                out[rel] = os.path.getsize(full)
    return out


# --- markdown -------------------------------------------------------------
# The descriptions were written by many people, so no HTML in them is trusted:
# everything is escaped, and only the tags produced below reach the page.

def is_web(url):
    return re.match(r"https?://[^\s]+$", url, re.I) is not None


class Markdown:
    def __init__(self, folder, files):
        self.folder, self.files, self.images = folder, files, []

    def local(self, url):
        path = urllib.parse.unquote(url.split("#")[0])
        path = os.path.normpath(self.folder + "/" + path).replace("\\", "/")
        return path if path in self.files else None

    def image(self, alt, url):
        url = html.unescape(url.strip().strip("<>"))
        alt = html.escape(alt, True)
        if is_web(url):
            return (f'<img loading="lazy" referrerpolicy="no-referrer" '
                    f'src="{html.escape(url, True)}" alt="{alt}">')
        path = self.local(url)
        if not path or not IMAGE.search(path):
            return ""
        self.images.append(path)
        return f'<img loading="lazy" data-file="{html.escape(path, True)}" alt="{alt}">'

    def link(self, label, url):
        url = html.unescape(url.strip().strip("<>"))
        if is_web(url):
            return (f'<a href="{html.escape(url, True)}" rel="noopener nofollow">'
                    f"{self.inline(label)}</a>")
        path = self.local(url)
        if path:
            return f'<a data-file="{html.escape(path, True)}">{self.inline(label)}</a>'
        return self.inline(label)

    def inline(self, text):
        kept = []

        def keep(value):
            kept.append(value)
            return f"\x00{len(kept) - 1}\x00"

        target = r"\((<[^>]+>|(?:[^()\s]|\([^()\s]*\))+)(?:\s+[^)]*)?\)"
        text = text.replace("\x00", "")
        text = re.sub(r"(`+)(.+?)\1",
                      lambda m: keep(f"<code>{html.escape(m[2].strip())}</code>"), text)
        text = re.sub(r"\\([\\`*_{}\[\]()#+.!<>~|-])", lambda m: keep(html.escape(m[1])), text)
        text = re.sub(r"!\[([^\]]*)\]" + target, lambda m: keep(self.image(m[1], m[2])), text)
        text = re.sub(r"<img\b[^>]*?\bsrc=\"([^\"]+)\"[^>]*>",
                      lambda m: keep(self.image("", m[1])), text, flags=re.I)
        text = re.sub(r"\[((?:[^\[\]]|\[[^\[\]]*\])*)\]" + target,
                      lambda m: keep(self.link(m[1], m[2])), text)
        text = re.sub(r"<?(https?://[^\s<>\x00]+[^\s<>\x00.,;:!?)'\"])>?",
                      lambda m: keep(f'<a href="{html.escape(html.unescape(m[1]), True)}" '
                                     f'rel="noopener nofollow">{html.escape(html.unescape(m[1]))}</a>'),
                      text)
        text = re.sub(r"<br\s*/?>", lambda m: keep("<br>"), text, flags=re.I)
        text = re.sub(r"</?(p|b|i|u|em|strong|div|span|center|details|summary|a|img|sub|sup|h\d)\b[^>]*>",
                      "", text, flags=re.I)
        text = html.escape(html.unescape(text), False)
        text = re.sub(r"\*\*(?=\S)(.+?)(?<=\S)\*\*", r"<strong>\1</strong>", text)
        text = re.sub(r"(?<![\w*])\*(?=[^\s*])(.+?)(?<=[^\s*])\*(?![\w*])", r"<em>\1</em>", text)
        text = re.sub(r"~~(.+?)~~", r"<del>\1</del>", text)
        while "\x00" in text:
            text = re.sub(r"\x00(\d+)\x00", lambda m: kept[int(m[1])], text)
        return text

    def render(self, text):
        out, para = [], []
        lines = re.sub(r"<!--.*?-->", "", text, flags=re.S).split("\n")
        item = re.compile(r"^(\s*)([-*+]|\d+[.)])\s+(.*)$")

        def flush():
            if para:
                body = "".join(self.inline(p.strip()) + ("<br>" if p.endswith("  ") else " ")
                               for p in para).strip()
                body = re.sub(r"(<br>\s*)+$", "", body)
                if body:
                    out.append(f"<p>{body}</p>")
                para.clear()

        i = 0
        while i < len(lines):
            line = lines[i]
            fence = re.match(r"^\s*(`{3,}|~{3,})", line)
            if fence:
                flush()
                block = []
                i += 1
                while i < len(lines) and not lines[i].strip().startswith(fence[1]):
                    block.append(lines[i])
                    i += 1
                out.append("<pre><code>" + html.escape("\n".join(block)) + "</code></pre>")
            elif re.match(r"^#{1,6}\s+\S", line):
                flush()
                level = min(6, max(3, len(line) - len(line.lstrip("#"))))
                out.append(f"<h{level}>{self.inline(line.strip('# ').strip())}</h{level}>")
            elif re.match(r"^\s*([-*_])(\s*\1){2,}\s*$", line):
                flush()
                out.append("<hr>")
            elif line.lstrip().startswith(">"):
                flush()
                block = []
                while i < len(lines) and lines[i].lstrip().startswith(">"):
                    block.append(re.sub(r"^\s*> ?", "", lines[i]))
                    i += 1
                i -= 1
                alert = re.match(r"^\[!(\w+)\]\s*$", block[0])
                if alert:
                    block[0] = f"**{alert[1].capitalize()}**  "
                out.append("<blockquote>" + self.render("\n".join(block)) + "</blockquote>")
            elif (line.count("|") > 1 and i + 1 < len(lines)
                  and re.match(r"^\s*\|?\s*:?-+:?\s*(\|\s*:?-+:?\s*)*\|?\s*$", lines[i + 1])):
                flush()
                rows = []
                while i < len(lines) and "|" in lines[i]:
                    rows.append([c.strip() for c in lines[i].strip().strip("|").split("|")])
                    i += 1
                i -= 1
                cells = lambda row, tag: "".join(f"<{tag}>{self.inline(c)}</{tag}>" for c in row)
                out.append('<div class="scroll"><table><thead><tr>' + cells(rows[0], "th")
                           + "</tr></thead><tbody>"
                           + "".join(f"<tr>{cells(r, 'td')}</tr>" for r in rows[2:])
                           + "</tbody></table></div>")
            elif item.match(line):
                flush()
                stack = []
                while i < len(lines):
                    m = item.match(lines[i])
                    if m:
                        depth = len(m[1].expandtabs(4))
                        tag = "ol" if m[2][0].isdigit() else "ul"
                        while stack and depth < stack[-1][0]:
                            out.append(f"</li></{stack.pop()[1]}>")
                        if stack and depth <= stack[-1][0] + 1:
                            out.append("</li><li>")
                        else:
                            out.append(f"<{tag}><li>")
                            stack.append((depth, tag))
                        out.append(self.inline(m[3]))
                    elif lines[i].strip() and lines[i][0] in " \t":
                        out.append(" " + self.inline(lines[i].strip()))
                    else:
                        break
                    i += 1
                i -= 1
                while stack:
                    out.append(f"</li></{stack.pop()[1]}>")
            elif not line.strip():
                flush()
            else:
                para.append(line)
            i += 1
        flush()
        return "".join(out)


# --- info.md --------------------------------------------------------------

def find_date(value):
    """dd-mm-yyyy as written, or None."""
    try:
        return datetime.datetime.strptime(value.strip(), "%d-%m-%Y").date()
    except ValueError:
        return None


def find_sites(text):
    """Names of the websites in the Source lines, looking through web.archive.org."""
    found = []
    for value in re.findall(r"^- (?:Original )?Source\d?:\s*(.+)$", text, re.M):
        value = re.sub(r"https?://web\.archive\.org/web/[^/]+/(?=http)", "", value)
        url = re.search(r"https?://(?:www\.)?([^/\s:)]+)", value, re.I)
        if url:
            host = url[1].lower()
            found.append(None if FILE_HOSTS.search(host) else SITES.get(host, host))
        elif re.match(r"Wiremod Discord", value, re.I):
            found.append("Wiremod Discord")
        elif re.match(r"(ACF|Armored Combat Framework) Discord", value, re.I):
            found.append("ACF Discord")
    return list(dict.fromkeys(site for site in found if site))


def source_name(url):
    """The website a link goes to, looking through web.archive.org."""
    url = re.sub(r"https?://web\.archive\.org/web/[^/]+/(?=http)", "", url)
    host = re.sub(r"^https?://(?:www\.)?|[/:?#].*$", "", url, flags=re.I).lower()
    return SITES.get(host, host)


def content_names(value):
    """'expression2, advdupe2' -> ['Expression 2', 'Advanced Duplicator 2']"""
    names = [CONTENTS.get(part.strip().lower(), part.strip()) for part in value.split(",")]
    return list(dict.fromkeys(name for name in names if name))


def tidy_pack(rendered):
    """Turns the 'Date, Source, Pack Type' lists of packs into tags and one readable line.
    Also returns the dates and sources of each part, for the details of the page."""
    published = []

    def written(value):
        date = find_date(value)
        return f"{date.day} {date:%B} {date.year}" if date else value

    def tidy(match):
        items = [re.fullmatch(r"([^:<]{2,45}?)\s*(?:\(dd-mm-yyyy\))?:\s*(.+)", item, re.S)
                 for item in re.findall(r"<li>(.*?)</li>", match[1], re.S)]
        if not all(items) or not {"Source", "Pack Type"} & {item[1] for item in items}:
            return match[0]
        text, tags, facts, sources, seen = [], "", [], [], collections.Counter()
        heads = re.findall(r"<h\d[^>]*>(?:\d+\. )?(.*?)</h\d>", match.string[:match.start()], re.S)
        part = html.unescape(re.sub(r"<[^>]+>", "", heads[-1])) if heads else ""
        published.append((part, [
            [item[1], html.unescape(re.sub(r"<[^>]+>", "", link[1] if link else item[2])).strip()]
            for item in items for link in [re.fullmatch(r'<a href="([^"]+)"[^>]*>.*?</a>', item[2].strip(), re.S)]
            if re.search(r"date|source|released", item[1], re.I)]))
        for item in items:
            key, value = item[1], item[2].strip()
            link = re.fullmatch(r'<a href="([^"]+)"([^>]*)>.*?</a>', value, re.S)
            if key == "Pack Type":
                tags = "".join(f'<span class="type type-{re.sub("[^a-z0-9]+", "-", name.lower())}">{name}</span>'
                               for name in content_names(value))
            elif key == "Date":
                facts.append(written(value))
            elif "edit released" in key.lower():
                facts.append(f"Edit released {written(value)}")
            elif key == "Source Accessed":
                facts.append(f"Saved {written(value)}")
            elif key == "Source" and link:
                name = html.escape(source_name(html.unescape(link[1])))
                seen[name] += 1
                number = f" ({seen[name]})" if seen[name] > 1 else ""
                sources.append(f'<a href="{link[1]}"{link[2]}>{name}{number}</a>')
            elif key == "Source":
                sources.append(value)
            elif key in ("Title", "Description"):
                text.append(f"<p>{value}</p>")
            else:
                text.append(f"<p>{key}: {value}</p>")
        if sources:
            facts.append("Found on: " + ", ".join(sources))
        return ((f'<p class="types">{tags}</p>' if tags else "") + "".join(text)
                + "".join(f'<p class="pack-facts">{" &middot; ".join(facts)}</p>' for _ in facts[:1]))

    rendered = re.sub(r"<ul>((?:(?!</?ul>).)*)</ul>", tidy, rendered, flags=re.S)
    # "1. name" only helps when there is more than one part
    if len(re.findall(r"<h\d>\d+\. ", rendered)) == 1:
        rendered = re.sub(r"(<h\d>)\d+\. ", r"\1", rendered)
    # the same tags are already below the title of the page
    if rendered.count('<p class="types">') == 1:
        rendered = re.sub(r'<p class="types">.*?</p>', "", rendered)
    # with one part, everything in the readable line is already in the details
    if len(published) == 1:
        rendered = re.sub(r'<p class="pack-facts">.*?</p>', "", rendered, flags=re.S)
    return rendered, [["Publication Info" + (f": {part}" if len(published) > 1 and part else ""), key, value]
                      for part, facts in published for key, value in facts]


def recognise(files):
    """What a pack holds, read from the start of its files. Looks at 60 files at most."""
    texts = [rel for rel, _ in files if re.search(r"\.(txt|e2|lua)$", rel, re.I)]
    found = collections.Counter()
    for rel in texts[::max(1, -(-len(texts) // 60))]:
        with open(native(rel), "rb") as f:
            start = f.read(3000).decode("utf-8", "replace").lstrip("\ufeff")
        if start.startswith("AD2F"):
            found["Advanced Duplicator 2"] += 1
        elif start.lstrip().startswith("[Info]"):
            found["Advanced Duplicator"] += 1
        elif re.search(r"^\s*--@", start, re.M):
            found["Starfall"] += 1
        elif re.search(r"^\s*@(name|inputs|outputs|persist|trigger|model)\b", start, re.M):
            found["Expression 2"] += 1
        elif start.lstrip().startswith("{") and re.search(r'\["?(children|self|ClassName)"?\]', start):
            found["PAC3"] += 1
        elif rel.lower().endswith(".lua"):
            found["Lua"] += 1
    return [name for name, _ in found.most_common()]


def pack_contents(info, infos):
    """The Pack Type of a pack: as written, as written for it in the pack above, or recognised."""
    written = [name for value in info["pack_types"].values() for name in content_names(value)]
    if not written:
        above, folder = os.path.split(info["dir"])
        written = content_names(infos[above]["pack_types"].get(folder.lower(), "")) if above in infos else []
    return list(dict.fromkeys(written)) or recognise(info["files"])


# stands in for the <No Description> tag until the page is rendered
NO_DESCRIPTION = "NoDescriptionByTheAuthor"


def parse_info(rel, files, warn):
    text = read(rel)
    folder = os.path.dirname(rel)
    pack = "/packs/" in rel or "/addon-packs/" in rel or "/archive/" in rel or text.startswith("# Packs - ")
    heading = re.search(r"^# (.+)$", text, re.M)
    if not heading:
        warn(rel, "has no '# Type - Title' heading")

    start = re.search(r"^## Details\s*$", text, re.M)
    if start:
        end = re.search(r"^## (?!Details|Publication Info|Publisher)", text[start.end():], re.M)
        cut = start.end() + end.start() if end else len(text)
        details, body = text[start.end():cut], text[cut:]
    else:
        first = re.search(r"^## ", text, re.M)
        cut = first.start() if first and re.search(r"^- Author:", text[:first.start()], re.M) else 0
        details = re.sub(r"<!--.*?-->|^# .+$", "", text[:cut], flags=re.S | re.M)
        body = re.sub(r"^# .+$", "", text[cut:], count=1, flags=re.M)
    body = re.sub(r"^## Description\s*$", "", body, count=1, flags=re.M)
    body = re.sub(r"\\?<No Description\\?>", NO_DESCRIPTION, body, flags=re.I)

    meta, section, title, authors, date, year = [], "", "", [], None, None
    published = {}
    for line in details.split("\n"):
        head = re.match(r"^#{2,4}\s+(.+?)\s*$", line)
        if head:
            section = head[1]
            continue
        m = re.match(r"^- ([^:\n]{2,45}?)\s*:\s*(.*)$", line)
        if not m:
            if line.strip():
                meta.append([section, "", line.strip().lstrip("- ")])
            continue
        raw_key, value = m[1], re.sub(r"\\([<>_*\[\]])", r"\1", m[2].strip())
        key = re.sub(r"\s*\((dd-)?mm-yyyy\)", "", raw_key)
        month_only = "(mm-yyyy)" in raw_key and re.fullmatch(r"(0[1-9]|1[0-2])-\d{4}", value)
        if not value:
            continue
        low = key.lower()
        if low in ("alias", "aliases"):
            # from here on these are part of the name: "Name (alias) (alias)"
            person = meta[-1] if meta and re.search(r"(author|publisher|edited by)$", meta[-1][1], re.I) else None
            if not person:
                warn(rel, "has an 'Aliases' line that is not right below an author, publisher or editor")
                continue
            full = person[2] + "".join(f" ({alias.strip()})" for alias in value.split(",") if alias.strip())
            if authors and person[1].lower().endswith("author"):
                authors[-1] = full
            person[2] = full
            continue
        if low.endswith("author") and value.startswith("<"):
            if value != "<Unknown Author>":
                warn(rel, f"'{value}' should be '<Unknown Author>'")
            value = "Unknown author"
        meta.append([section, key, value])
        if low.endswith("author"):
            authors.append(value)
        elif low == "title" and not title:
            title = value
        elif "date" in low or "accessed" in low:
            parsed = find_date(value)
            if not parsed and not month_only:
                warn(rel, f"'{key}' is not a valid dd-mm-yyyy date: {value[:60]}")
            elif parsed and parsed > datetime.date.today():
                warn(rel, f"'{key}' is in the future: {value}")
            if "accessed" in low:
                if parsed and published.get(section) and published[section] > parsed:
                    warn(rel, f"published ({published[section]}) after it was accessed ({parsed})")
            elif low == "date":
                published.setdefault(section, parsed)
            if low == "date" and not year:
                date = parsed
                found = re.search(r"(?<!\d)(20[0-2]\d)(?!\d)", value)
                year = parsed.year if parsed else int(found[1]) if found else None
    if not pack:
        for name, value in (("Title", title), ("Author", authors), ("Date", year)):
            if not value:
                warn(rel, f"has no usable {name}")
        if "source" not in " ".join(k.lower() for _, k, _ in meta):
            warn(rel, "has no Source")
    if not title:
        title = heading[1].split(" - ", 1)[-1] if heading else os.path.basename(folder)

    md = Markdown(folder, files)
    rendered = md.render(body)
    pack_types, pack_meta = {}, []
    if pack:
        rendered, pack_meta = tidy_pack(rendered)
        part = ""
        for line in text.split("\n"):
            head = re.match(r"^#{2,4} (?:\d+\. )?(.+?)\s*$", line)
            kind = re.match(r"^- Pack Type:\s*(.+)$", line)
            part = head[1].lower() if head else part
            if kind:
                pack_types[part] = kind[1]
    for m in re.finditer(r"!\[[^\]]*\]\(((?:[^()\s]|\([^()\s]*\))+)\)", re.sub(r"<!--.*?-->", "", body, flags=re.S)):
        if not is_web(m[1]) and not md.local(html.unescape(m[1])):
            warn(rel, f"image not found: {m[1][:90]}")
    # the words of the author come first on the cards, our own notes after them
    note = re.compile(r"<blockquote><p>GModCollection Comment: (.*?)</blockquote>", re.S)
    written = rendered.replace(NO_DESCRIPTION, "")
    words = " ".join([note.sub(" ", written)] + note.findall(written))
    plain = html.unescape(re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", words))).strip()
    prose = re.sub(r"<(h\d|a)\b.*?</\1>|<[^>]+>|\s", "", written)
    if not pack and len(prose) < 15:
        warn(rel, "has little or no description")
    return {
        "dir": folder, "title": title.strip(), "authors": authors, "meta": meta, "pack_meta": pack_meta,
        "date": date.isoformat() if date else None, "year": year, "pack": pack,
        "html": rendered.replace(NO_DESCRIPTION, '<span class="none">No description by the author</span>'), "plain": plain, "images": md.images, "files": [],
        "sites": find_sites(text), "pack_types": pack_types, "no_pack_link": "<!-- no pack link -->" in text,
        "cover": re.findall(r"<!-- cover: (.+?) -->", text),
    }


def edited_by(version):
    return [value for _, key, value in version["meta"] if key.lower() == "edited by"]


def find_editors(versions):
    """Who changed somebody else's work: the author of a version that also names an original author,
    and everyone in an 'Edited by' line."""
    makers, editors = set(), {}
    for v in versions:
        found = [(section, value) for section, key, value in v["meta"] if key.lower().endswith("author")]
        edited = any(section == "Original Author" for section, _ in found)
        for section, value in found:
            if edited and section == "Author":
                editors[value] = True
            else:
                makers.add(value.split(" (")[0])
        editors.update((value, True) for value in edited_by(v))
    return [] if versions[0]["pack"] else [e for e in editors if e.split(" (")[0] not in makers]


def split_author(author):
    """"Name (alias) (alias (x))" -> "Name", ["alias", "alias (x)"]; app.js does the same."""
    found = re.match(r"(.+?)(?:\s+\((?:[^()]|\([^()]*\))+\))+\s*$", author)
    if not found:
        return author, []
    return found[1], [a.strip() for a in re.findall(r"\(((?:[^()]|\([^()]*\))+)\)", author[len(found[1]):])]


def combine_aliases(infos, warn):
    """Gives every author the aliases from all of their projects: {name: "Name (alias) (alias)"}.
    Not when two Steam accounts have the same name, those can be different people."""
    aliases, steam, where = {}, collections.defaultdict(set), {}
    for info in infos.values():
        rel = info["dir"] + "/info.md"
        for section, key, value in info["meta"]:
            if not key.lower().endswith(("author", "edited by")):
                continue
            name, found = split_author(value)
            where.setdefault(name, rel)
            known = aliases.setdefault(name, {})
            known.update((a.lower(), a) for a in found if a.lower() not in known)
            for other, _, link in info["meta"]:
                account = re.search(r"steamcommunity\.com/profiles/(\d+)", link)
                if other == section and account:
                    steam[name].add(account[1])
    used, spelled = collections.defaultdict(set), collections.defaultdict(set)
    for name, known in aliases.items():
        spelled[re.sub(r"[\W_]+", "", name).lower() or name].add(name)
        for alias in {name.lower(), *known}:
            used[alias].add(name)
    pairs = {tuple(sorted(names)) for names in [*used.values(), *spelled.values()] if len(names) > 1}
    for names in sorted(pairs):
        warn(where[names[0]], f"these can be the same author: {', '.join(names)}")
    for name in sorted(name for name, accounts in steam.items() if len(accounts) > 1):
        warn(where[name], f"'{name}' has more than one Steam account: if these are different people, write [something] behind the name")
    return {name: name + "".join(f" ({a})" for a in known.values())
            for name, known in aliases.items() if known and len(steam[name]) < 2}


def version_key(info):
    name = os.path.basename(info["dir"]).lower()
    number = [int(n) for n in re.findall(r"\d+", name)[:3]] if re.match(r"v?\d", name) else []
    return (0 if name == "original" else 1, number, name)


def classify(folder):
    rel = folder.replace("GarrysMod/garrysmod/", "", 1).split("/")
    for depth in (3, 2, 1):
        known = TYPES.get("/".join(rel[:depth]))
        if known:
            category = rel[depth] if len(rel) > depth + 1 else ""
            return known[0], category, known[1]
    return "Other", "", ""


def excerpt(info):
    """First lines of the code, shown on cards that have no picture."""
    for path, _ in info["files"]:
        if re.search(r"\.(txt|e2|lua)$", path, re.I) or "." not in os.path.basename(path):
            lines = [l.rstrip()[:58] for l in read(path)[:4000].split("\n") if l.strip()]
            if len(lines) > 2:
                return "\n".join(lines[:9])
    return ""


# a quick look first, the full check is slow on large dupes
CHECKS_NAME = re.compile(r":(?:steamID|name)\(\)\s*[!=]=|findPlayerBySteamID\(")
# owner():steamID() != "STEAM_0:0:1", also through a variable that holds the owner
QUOTE = "[\"\ufffd]"
OWNER_CHECK = re.compile(
    r"(?P<not>!\(\s*)?\b(?P<who>(?:entity\(\):)?owner\(\)|[A-Z]\w*)(?::(?P<by>steamID|name)\(\)\s*(?P<is>[!=]=)\s*|\s*!=\s*findPlayerBySteamID\()"
    + QUOTE + r"(?P<value>[^\"\ufffd\n]+)" + QUOTE)


def closing(text, start, pair):
    """The place after the bracket that closes the one at start."""
    depth = 0
    for i in range(start, len(text)):
        depth += (text[i] == pair[0]) - (text[i] == pair[1])
        if not depth:
            return i + 1
    return len(text)


def read_code(rel, size):
    """The text of a script or dupe, or None when it can not be read."""
    if size > 1.5e6 or not re.search(r"(\.(txt|e2|lua)|/[^/.]+)$", rel, re.I):
        return ""
    with open(native(rel), "rb") as f:
        raw = f.read()
    if raw.startswith(b"AD2F"):
        try:
            raw = lzma.LZMADecompressor(format=lzma.FORMAT_ALONE).decompress(raw[raw.index(b"\x5d\x00\x00"):], 20_000_000)
        except (lzma.LZMAError, ValueError, EOFError):
            return None
    return raw.decode("utf-8", "replace")


def read_all(files):
    """Every script and dupe as (file, text), several at a time because unpacking dupes is slow."""
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        yield from zip((rel for rel, _ in files), pool.map(lambda file: read_code(*file), files))


def switched_off(condition, text):
    """If the check only runs with a setting that is always 0, such as if(Lock & owner():steamID() != ...)."""
    for name in re.findall(r"\(\s*([A-Z]\w*)\s*&", condition):
        values = re.findall(rf"\b{name}\s*(?:=(?!=)\s*(\w+)|\+\+|[+*/-]=)", text)
        if values and set(values) == {"0"} and not re.search(rf"@inputs[^\n]*\b{name}\b", text):
            return True
    return False


def find_locks(files):
    """Scripts that only work for their author: [[file, line, name or steamID, value, effect]]."""
    locks = []
    for rel, text in read_all(files):
        if text is None:
            continue
        if "owner()" not in text or not CHECKS_NAME.search(text):
            continue
        dupe = text.startswith("[Info]") or "/advdupe2" in rel.lower() or "\x00" in text[:2000]
        # comments become spaces, so the line numbers stay right
        text = re.sub(r"#\[[\s\S]*?(?:\]#|\Z)|^[ \t]*#(?!ifn?def|else|endif|include)[^\n]*", lambda m: re.sub(r"[^\n]", " ", m[0]), text, flags=re.M)
        for check in OWNER_CHECK.finditer(text):
            if check["is"] == "==" and not check["not"]:
                continue
            who = check["who"]
            if not who.endswith("owner()") and not re.search(rf"\b{who}\s*=\s*owner\(\)", text):
                continue
            start = text.rfind("if", 0, check.start())
            opening = text.find("(", start)
            if start < 0 or opening > check.start():
                continue
            end = closing(text, opening, "()")
            block = re.match(r"\s*\{", text[end:])
            if end < check.end() or not block:
                continue
            condition, body = text[opening:end], text[end:closing(text, end + block.end() - 1, "{}")]
            if switched_off(condition, text):
                continue
            if re.search(r"httpRequest\(", body):
                effect = "sends"
            elif re.search(r"\bconcmd\(", body):
                effect = "commands"
            elif re.search(r"selfDestruct|propDelete\(|constraintBreak\(", body):
                effect = "duped" if re.search(r"dupe(d|finished)\(\)", condition) and "first()" not in condition else "removes"
            else:
                continue
            line = 0 if dupe else text.count("\n", 0, check.start()) + 1
            lock = [rel, line, "name" if check["by"] == "name" else "SteamID", check["value"], effect]
            if lock not in locks:
                locks.append(lock)
    return locks


DUPE_TYPES = {"Advanced Duplicator", "Advanced Duplicator 2", "Dupe"}
PACK_NOTE = re.compile(r"Part of a pack\b\.?\)?", re.I)


def posts(info):
    """Keys that are the same for everything from one post: its address, or its author and title."""
    keys = set()
    for _, key, value in info["meta"]:
        for url in re.findall(r"https?://[^\s)>\]\"]+", value) if key.lower() == "source" else []:
            url = re.sub(r"^https?://(web\.archive\.org/web/[^/]*/(https?://)?)?(www\.)?", "", url).replace(":80/", "/").lower()
            thread = re.search(r"wiremod\.com/forum/.*?/(\d+)-|wiremod\.com/t/[^/]*/(\d+)", url)
            repo = re.match(r"github\.com/[^/]+/[^/#?]+", url)
            keys.add(f"wiremod {thread[1] or thread[2]}" if thread else repo[0] if repo else url.split("#")[0].rstrip("/"))
    if not info["pack"] and info["authors"]:
        keys.update((info["authors"][0], value) for _, key, value in info["meta"] if key.lower() == "title")
    return keys


def fingerprints(info):
    """What is in the scripts and dupes of a project, without looking at spaces and line ends."""
    found = set()
    for rel, size in info["files"]:
        if 60 < size < 1.5e6 and re.search(r"(\.(txt|e2|lua)|/[^/.]+)$", rel, re.I):
            with open(native(rel), "rb") as f:
                found.add(hashlib.sha1(re.sub(rb"\s+|\xef\xbb\xbf", b"", f.read())).digest())
    return found


def short(folder):
    """The name of a folder. One called Base says nothing without the folder around it."""
    return os.path.basename(os.path.dirname(folder) if folder.endswith("/Base") else folder)


def name_projects(groups, projects):
    """Projects from one post all have the title of that post, so those get the name of their folder."""
    plain = lambda text: re.sub(r"[\W_]+", "", text).lower()
    shared = collections.defaultdict(list)
    for folder, entry in zip(sorted(groups), projects):
        if entry["type"] != "Pack" and entry["authors"]:
            shared[entry["type"], entry["authors"][0], plain(entry["title"])].append((short(folder), entry))
    for (_, author, title), found in shared.items():
        for name, entry in found if len(found) > 1 else []:
            # not when the folder is only a version, or named after the author or the post
            if not re.match(r"[vr]?\d[\d.]*( beta)?$|beta$", name, re.I) and plain(name) not in (title, plain(author.split(" (")[0])):
                entry["name"] = name


def link_packs(groups, projects, details):
    """Links the notes that say 'Part of a pack' to that pack, or to the rest of the same post.
    Other projects get a list of the packs that hold the same script or dupe, unless their info.md has
    <!-- no pack link --> in it."""
    entries = dict(zip(sorted(groups), projects))
    noted = [(folder, v) for folder, versions in groups.items() for v in versions if not v["pack"] and PACK_NOTE.search(v["html"])]
    packs = {folder: versions[0] for folder, versions in groups.items() if versions[0]["pack"]}
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        packs = dict(zip(packs, zip(map(posts, packs.values()), pool.map(fingerprints, packs.values()))))
    others = {folder: set().union(*map(posts, versions)) for folder, versions in groups.items() if not versions[0]["pack"]}
    link = lambda folder, name: f'<a href="#/p/{entries[folder]["id"]}">{html.escape(name)}</a>'
    for folder, info in noted:
        keys, content = posts(info), fingerprints(info)
        # a pack from the same post is certain, a pack with the same script in it comes second
        score = {p: 2 * bool(keys & k) + bool(content & c) for p, (k, c) in packs.items()}
        best = max(score.values())
        matches = sorted(p for p in score if best and score[p] == best)
        matches = [p for p in matches if not any(q.startswith(p + "/") for q in matches)]
        same = sorted((p for p, k in others.items() if p != folder and keys & k), key=lambda p: entries[p]["folder"].lower())
        text = "Part of a pack"
        if matches and (best >= 2 or not same):
            text += ": " + ", ".join(link(p, entries[p]["title"]) for p in matches)
        else:
            if same:
                text += ". From the same post: " + ", ".join(link(p, short(p)) for p in same)
            if matches:
                text += ". Also saved in the pack: " + ", ".join(link(p, entries[p]["title"]) for p in matches)
        page = details[entries[folder]["id"]]["versions"][groups[folder].index(info)]
        page["html"] = PACK_NOTE.sub(lambda m: text + ")" * m[0].endswith(")"), page["html"], count=1)
    holders = collections.defaultdict(set)
    for pack, (_, content) in packs.items():
        for item in content:
            holders[item].add(pack)
    done = {id(info) for _, info in noted}
    for folder in others:
        for info, page in zip(groups[folder], details[entries[folder]["id"]]["versions"]):
            if id(info) not in done and not info["no_pack_link"]:
                found = set().union(*(holders.get(item, ()) for item in fingerprints(info)))
                page["packs"] = [[entries[p]["id"], entries[p]["title"]] for p in sorted(found) if not any(q.startswith(p + "/") for q in found)]


def is_dupe(path):
    if not path.endswith(".txt"):
        return False
    with open(os.path.join(ROOT, path), "rb") as file:
        return file.read(6) in (b"[Info]",) or file.seek(0) == 0 and file.read(4) == b"AD2F"


def dupe_text(path):
    """What is saved in a dupe. The newer kinds of dupes are packed with LZMA."""
    with open(os.path.join(ROOT, path), "rb") as file:
        raw = file.read()
    if raw[:4] in (b"AD2F", b"DUP3"):
        start = raw.find(b"\x5d\x00\x00")
        try:
            raw = lzma.LZMADecompressor(format=lzma.FORMAT_ALONE).decompress(raw[start:])
        except (lzma.LZMAError, EOFError):
            return None
        raw = re.sub(rb"\\u00([0-9a-f]{2})", lambda code: bytes.fromhex(code[1].decode()), raw.replace(b"\\t", b""))
    return raw


def code_lines(raw):
    """The lines that do something: no comments, spaces, directives such as @name, or signs that dupes write differently."""
    lines = re.split(rb"[\r\n\x80]|\\n", raw)
    lines = [re.sub(rb"[^\w+*/=<>(){}\[\].,;:!&|?~$^%-]", b"", line) for line in lines if not re.match(rb"\s*[#@]", line)]
    return [line for line in lines if len(line) > 3]


def compare_code(codes, dupes):
    """'same' when all code is in the dupes, 'other' when the dupes have another version, 'none' when they have no code."""
    texts = [dupe_text(path) for path in dupes]
    if not texts or None in texts:
        return "unknown"
    if not any(b"@name" in text or b"@inputs" in text for text in texts):
        return "none"
    saved = set(line for text in texts for line in code_lines(text))
    lines = []
    for path in codes:
        with open(os.path.join(ROOT, path), "rb") as file:
            lines += code_lines(file.read())
    return "same" if all(line in saved for line in lines) else "other"


def link_dupes(groups, projects, details):
    """Links the code of a creation to its dupe and the other way round, when they are saved in different folders.
    It is the same creation when the author, the title and the post (or title) are the same."""
    plain = lambda text: re.sub(r"[\W_]+", "", text).lower()
    shown = [(entry, info, page, posts(info), {plain(info["title"]), plain(short(info["dir"]))})
             for folder, entry in zip(sorted(groups), projects) if entry["type"] in DUPE_TYPES | {"Expression 2"}
             for info, page in zip(groups[folder], details[entry["id"]]["versions"])]
    for entry, info, page, keys, names in shown:
        dupe = entry["type"] in DUPE_TYPES
        for other, info2, page2, keys2, names2 in shown:
            if (other["type"] in DUPE_TYPES) != dupe and info["authors"][:1] == info2["authors"][:1] and keys & keys2 and names & names2:
                code, saved = (info2, info) if dupe else (info, info2)
                match = compare_code([f for f, _ in code["files"] if f.endswith(".txt")],
                                     [f for f, _ in saved["files"] if f.endswith(".dupe") or is_dupe(f)])
                page.setdefault("twins", []).append([other["id"], other["type"], page2["label"] if other["versions"] > 1 else "", match])


def collect():
    files = list_files()
    problems = []
    warn = lambda path, message: problems.append((path, message))
    infos = {}
    for rel in files:
        if rel.endswith("/info.md"):
            info = parse_info(rel, files, warn)
            infos[info["dir"]] = info

    # every file belongs to the closest folder above it that has an info.md
    for rel, size in files.items():
        folder = os.path.dirname(rel)
        while folder and folder not in infos:
            folder = os.path.dirname(folder)
        if folder:
            if not rel.endswith("/info.md"):
                infos[folder]["files"].append([rel, size])
        elif os.path.dirname(rel) != "GarrysMod":
            warn(rel, "is in a folder without an info.md, so it is not on the site")

    aliases = combine_aliases(infos, warn)
    groups = collections.defaultdict(list)
    for folder, info in infos.items():
        versioned = VERSION.match(os.path.basename(folder)) and (not info["pack"] or "/addon-packs/" in folder)
        groups[os.path.dirname(folder) if versioned else folder].append(info)

    projects, details = [], {}
    for folder, versions in sorted(groups.items()):
        versions.sort(key=version_key)
        numbered = [v for v in versions if re.match(r"v?\d", os.path.basename(v["dir"]), re.I)]
        main = numbered[-1] if numbered else versions[0]
        kind, category, target = classify(folder)
        if main["pack"]:
            kind, category, target = "Pack", "", ""
        name = re.sub(r"[^a-z0-9]+", "-", os.path.basename(folder).lower()).strip("-")[:50]
        pid = f"{name}-{hashlib.sha1(folder.encode()).hexdigest()[:6]}".lstrip("-")
        pictures = [p for v in [main] + versions for p in v["images"]]
        pictures += [f for v in [main] + versions for f, _ in v["files"] if IMAGE.search(f)]
        # <!-- cover: image1.jpg --> in an info.md picks another picture for the card.
        for cover in main["cover"]:
            pictures.sort(key=lambda path: os.path.basename(path) != cover)
        authors = list(dict.fromkeys(aliases.get(split_author(a)[0], a) for v in versions for a in v["authors"] + edited_by(v)))
        # a later version, such as a rebuild, does not make the creation newer
        oldest = min(versions, key=lambda v: v["date"] or f"{v['year'] or 9999}-12-31")
        entry = {
            "id": pid, "title": main["title"], "authors": authors, "type": kind,
            "category": category, "sites": list(dict.fromkeys(s for v in versions for s in v["sites"])),
            "year": oldest["year"], "date": oldest["date"],
            "text": " ".join(dict.fromkeys(v["plain"] for v in versions))[:1800],
            "folder": os.path.basename(folder), "versions": len(versions),
            "files": sum(len(v["files"]) for v in versions),
        }
        other = {v["title"] for v in versions} - {main["title"]}
        editors = find_editors(versions)
        if editors:
            entry["editors"] = editors
        if other:
            entry["also"] = " ".join(sorted(other))
        if kind == "Pack":
            entry["contents"] = list(dict.fromkeys(name for v in versions for name in pack_contents(v, infos)))
        if pictures:
            entry["image"] = pictures[0]
        elif kind in CODE_TYPES:
            code = excerpt(main)
            if code:
                entry["code"] = code
        projects.append(entry)
        details[pid] = {
            "id": pid, "folder": folder, "target": target, "main": versions.index(main),
            "versions": [{
                "label": os.path.basename(v["dir"]), "title": v["title"], "dir": v["dir"],
                "meta": v["meta"] + v["pack_meta"], "html": v["html"], "files": sorted(v["files"]),
                "shown": sorted(set(v["images"])),
                "locks": find_locks(sorted(v["files"])),
            } for v in versions],
        }
    name_projects(groups, projects)
    link_packs(groups, projects, details)
    link_dupes(groups, projects, details)
    return projects, details, problems


# --- output ---------------------------------------------------------------

def make_thumbnail(project):
    from PIL import Image
    target = os.path.join(DIST, "thumbs", project["id"] + ".webp")
    source = native(project["image"])
    try:
        if not (os.path.exists(target) and os.path.getmtime(target) > os.path.getmtime(source)):
            with Image.open(source) as image:
                image.thumbnail((640, 640))
                image.convert("RGB").save(target, "WEBP", quality=72)
        project["thumb"] = f"thumbs/{project['id']}.webp"
    except Exception as error:  # a damaged picture must not stop the build
        print(f"  no thumbnail for {project['image']}: {error}")


def write_json(path, value):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        json.dump(value, f, ensure_ascii=False, separators=(",", ":"))


def stamp_assets(page):
    """Adds ?v=<hash> to the page's own files. Browsers keep files for a while, and
    without this a visitor can get a new page with an old stylesheet."""
    def stamp(match):
        with open(os.path.join(DIST, match[2]), "rb") as f:
            return f'{match[1]}="{match[2]}?v={hashlib.sha1(f.read()).hexdigest()[:8]}"'

    with open(page, encoding="utf-8", newline="") as f:
        text = f.read()
    text = re.sub(r'(href|src)="([\w-]+\.(?:css|js|svg|jpg))"', stamp, text)
    with open(page, "w", encoding="utf-8", newline="") as f:
        f.write(text)


def build(projects, details):
    os.makedirs(os.path.join(DIST, "thumbs"), exist_ok=True)
    data = os.path.join(DIST, "data")
    shutil.rmtree(data, ignore_errors=True)
    os.makedirs(data)
    for name in os.listdir(os.path.join(HERE, "static")):
        shutil.copy(os.path.join(HERE, "static", name), DIST)
    stamp_assets(os.path.join(DIST, "index.html"))
    open(os.path.join(DIST, ".nojekyll"), "w").close()

    try:
        import PIL  # noqa: F401
        with concurrent.futures.ThreadPoolExecutor(4) as pool:
            list(pool.map(make_thumbnail, [p for p in projects if "image" in p]))
    except ImportError:
        print("Pillow is not installed: using full-size images on the cards")

    branch = urllib.parse.quote(BRANCH, safe="")
    write_json(os.path.join(data, "index.json"), {
        "raw": f"https://raw.githubusercontent.com/{REPO}/{branch}/",
        "github": f"https://github.com/{REPO}", "branch": branch, "projects": projects,
    })
    for pid, detail in details.items():
        write_json(os.path.join(data, pid + ".json"), detail)
    # the names of the files in packs, which the site only loads when someone searches
    write_json(os.path.join(data, "pack-files.json"), {
        p["id"]: sorted({path[len(v["dir"]) + 1:] for v in details[p["id"]]["versions"] for path, _ in v["files"]
                         if not re.search(r"\.(png|jpe?g|gif|webp|bmp|md)$", path, re.I)})
        for p in projects if p["type"] == "Pack"})
    write_pages(projects, details)


# --- a page for every creation ----------------------------------------------
# app.js draws these pages again with everything on it. What is written here is for
# search engines, for link previews, and for visitors without JavaScript.

STATIC_FILES = 200  # some packs have thousands of files


def page_shell(up, title, summary, address, image=None, body=None, index=True):
    """index.html with its own title and address. `up` leads from the page to the root of the site."""
    with open(os.path.join(DIST, "index.html"), encoding="utf-8", newline="") as f:
        text = f.read().replace("\r\n", "\n")
    text = re.sub(r'(href|src)="(?!https?:|data:)', lambda m: m[0] + up, text)
    name, about = html.escape(title, True), html.escape(summary, True)
    head = [f"<title>{name}</title>", f'<meta name="description" content="{about}">']
    if index:
        head += [f'<link rel="canonical" href="{SITE}{address}">',
                 '<meta property="og:type" content="website">', '<meta property="og:site_name" content="GModCollection">',
                 f'<meta property="og:title" content="{name}">', f'<meta property="og:description" content="{about}">',
                 f'<meta property="og:url" content="{SITE}{address}">']
        if image:
            head += [f'<meta property="og:image" content="{SITE}{html.escape(image, True)}">',
                     '<meta name="twitter:card" content="summary_large_image">']
    else:
        head.append('<meta name="robots" content="noindex">')
    text = re.sub(r'<title>.*?</title>\n<meta name="description"[^>]*>', lambda m: "\n".join(head), text, count=1, flags=re.S)
    if body is not None:
        text = text.replace('<section id="browse">', '<section id="browse" hidden>', 1)
        text = text.replace('<article id="project" hidden></article>', f'<article id="project">{body}</article>', 1)
    return text


def write_page(rel, text):
    path = os.path.join(DIST, *rel.split("/"))
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)


def github_url(kind, path, raw=False):
    branch = urllib.parse.quote(BRANCH, safe="")
    base = f"https://raw.githubusercontent.com/{REPO}/{branch}/" if raw else f"https://github.com/{REPO}/{kind}/{branch}/"
    return html.escape(base + urllib.parse.quote(path), True)


def static_version(version):
    """One version of a creation as plain HTML: its text, its files and its details."""
    text = re.sub(r'<img([^>]*?) data-file="([^"]*)"',
                  lambda m: f'<img{m[1]} src="{github_url("", html.unescape(m[2]), raw=True)}"', version["html"])
    text = re.sub(r'<a data-file="([^"]*)"', lambda m: f'<a href="{github_url("blob", html.unescape(m[1]))}"', text)
    text = re.sub(r'href="(?:' + re.escape(SITE) + r')?#/p/([\w-]+)"', r'href="../\1/"', text)
    files = [f'<li><a href="{github_url("blob", path)}">{html.escape(path[len(version["dir"]) + 1:])}</a></li>'
             for path, _ in version["files"][:STATIC_FILES]]
    details, part = [], ""
    for section, key, value in version["meta"]:
        if section.startswith("Publication Info: ") and section != part:
            part = section
            details.append(f"</dl><h2>{html.escape(section)}</h2><dl>")
        shown = html.escape(value)
        if is_web(value):
            shown = f'<a href="{html.escape(value, True)}" rel="noopener nofollow">{shown}</a>'
        details.append(f"<dt>{html.escape(key or 'Note')}</dt><dd>{shown}</dd>")
    return (f'<div class="layout"><div class="body"><div class="prose">{text}</div>'
            f'<section class="files"><h2>Files ({len(version["files"])})</h2><ul>{"".join(files)}</ul>'
            f'<p><a href="{github_url("tree", version["dir"])}">Open this folder on GitHub</a></p></section></div>'
            f'<aside class="side"><h2>Details</h2><dl>{"".join(details)}</dl></aside></div>')


def write_pages(projects, details):
    shutil.rmtree(os.path.join(DIST, "creation"), ignore_errors=True)
    shutil.rmtree(os.path.join(DIST, "all"), ignore_errors=True)
    listed = collections.defaultdict(list)
    for project in projects:
        detail, address = details[project["id"]], f"creation/{project['id']}/"
        name = project.get("name") or project["title"]
        editors = {split_author(e)[0] for e in project.get("editors", [])}
        makers = ", ".join(name for name in (split_author(a)[0] for a in project["authors"]) if name not in editors)
        kind = f"{project['type']} for Garry's Mod" + (f" by {makers}" if makers else "")
        versions = detail["versions"]
        main = versions[detail["main"]]
        rest = [v for v in versions if v is not main]
        body = (f'<div class="project-head"><div><h1>{html.escape(name)}</h1><p class="types">{html.escape(kind)}</p></div></div>'
                + static_version(main)
                + "".join(f"<h2>Version: {html.escape(v['label'])}</h2>" + static_version(v) for v in rest))
        # the words of the author, and the comment only when there is nothing else
        own = re.sub(r"<blockquote>(?:(?!</blockquote>).)*GModCollection Comment.*?</blockquote>|<h\d.*?</h\d>|<span class=\"none\">.*?</span>",
                     " ", main["html"], flags=re.S)
        own = html.unescape(re.sub(r"<[^>]+>", " ", own)).strip() or project["text"]
        summary = re.sub(r"\s+([.,!?:;)])", r"\1", re.sub(r"\s+", " ", f"{kind}. {own}")).strip()
        if len(summary) > 200:
            summary = summary[:200].rsplit(" ", 1)[0] + "…"
        write_page(address + "index.html",
                   page_shell("../../", f"{name} | GModCollection", summary, address, project.get("thumb"), body))
        listed[project["type"]].append((name, makers, address))
    count = len(projects)
    groups = "".join(
        f"<h2>{html.escape(kind)} ({len(items)})</h2><ul>"
        + "".join(f'<li><a href="../{address}">{html.escape(name)}</a>{html.escape(f", by {makers}" if makers else "")}</li>'
                  for name, makers, address in sorted(items, key=lambda item: item[0].lower())) + "</ul>"
        for kind, items in sorted(listed.items(), key=lambda group: -len(group[1])))
    write_page("all/index.html", page_shell(
        "../", "All creations | GModCollection", f"All {count} creations and packs in this collection of Garry's Mod creations.",
        "all/", body=f'<h1>All creations</h1><div class="prose">{groups}</div>'))
    # for an address that does not exist (any more). GitHub shows this at any depth, so its links are complete
    write_page("404.html", page_shell(SITE, "Not found | GModCollection", "This page is not in the collection.", "", index=False))
    addresses = ["", "all/"] + [f"creation/{p['id']}/" for p in projects]
    write_page("sitemap.xml", '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
               + "".join(f"<url><loc>{SITE}{a}</loc></url>\n" for a in addresses) + "</urlset>\n")


def report(problems):
    for path, message in problems:
        print(f"{path}: {message}")
    print(f"{len(problems)} problems in {len({p for p, _ in problems})} files")
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as f:
            f.write(f"### {len(problems)} things to fix in the collection\n\n")
            for path, message in problems:
                f.write(f"- `{path.replace('GarrysMod/garrysmod/', '')}`: {message}\n")


class Preview(http.server.SimpleHTTPRequestHandler):
    """Serves dist, plus the repo files under /raw/ like GitHub does."""

    # with the default HTTP/1.0, larger files sometimes stall halfway on Windows
    protocol_version = "HTTP/1.1"

    def translate_path(self, path):
        clean = urllib.parse.unquote(path.split("?")[0].split("#")[0])
        if clean.startswith("/raw/GarrysMod/") and ".." not in clean.split("/"):
            return native(clean[len("/raw/"):])
        return super().translate_path(path)

    def guess_type(self, path):
        kind = super().guess_type(path)
        return kind if kind != "application/octet-stream" else "text/plain; charset=utf-8"

    def end_headers(self):
        self.send_header("Cache-Control", "no-cache")
        super().end_headers()

    def log_message(self, *args):
        pass


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    parser.add_argument("--serve", action="store_true")
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    projects, details, problems = collect()
    if args.check:
        return report(problems)
    build(projects, details)
    packs = sum(p["type"] == "Pack" for p in projects)
    print(f"Built {len(projects) - packs} projects and {packs} packs into {DIST}")
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        report(problems)
    else:
        print(f"{len(problems)} problems found in the collection (list them with --check)")
    if args.serve:
        handler = functools.partial(Preview, directory=DIST)
        print(f"Preview: http://localhost:{PORT}", flush=True)
        http.server.ThreadingHTTPServer(("127.0.0.1", PORT), handler).serve_forever()


if __name__ == "__main__":
    main()
