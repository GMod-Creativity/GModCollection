"use strict";

/* The root of the site. Every address is made from it, because the pages of creations are in their own folders. */
const ROOT = new URL(".", document.currentScript.src).href;
const PAGE = 48;
const $ = id => document.getElementById(id);
const FILTERS = ["type", "category", "author", "site", "year", "from", "to", "sort"];
let data, vocabulary, shown = PAGE, shownFiles, shownPacks, packsOpen = false, matches = [], listScroll = 0, request = 0;

/* Creates an element. Strings become text, never HTML. */
function el(tag, props, ...children) {
  const node = document.createElement(tag);
  for (const [key, value] of Object.entries(props || {})) {
    if (key.startsWith("on")) node.addEventListener(key.slice(2), value);
    else if (key === "class") node.className = value || "";
    else if (value !== undefined) node.setAttribute(key, value);
  }
  node.append(...children.filter(child => child != null));
  return node;
}

const encodePath = path => path.split("/").map(encodeURIComponent).join("/");
/* the page of a creation, with ?file= or ?version= when one is chosen */
const pageUrl = (id, key, value) => `${ROOT}creation/${id}/${value ? `?${key}=${encodeURIComponent(value)}` : ""}`;
const rawUrl = path => data.raw + encodePath(path);
const githubUrl = (kind, path) => `${data.github}/${kind}/${data.branch}/${encodePath(path)}`;
/* "Name (alias) (alias)" -> "Name", so one author is one filter entry */
const shortName = author => author.match(/^(.+?)(?:\s+\((?:[^()]|\([^()]*\))+\))+\s*$/)?.[1] || author;
/* "Name (alias) (alias (x))" -> ["alias", "alias (x)"] */
const aliasesOf = author => shortName(author) === author ? []
  : [...author.slice(shortName(author).length).matchAll(/\(((?:[^()]|\([^()]*\))+)\)/g)].map(match => match[1].trim());

/* ---------- search ---------- */

/* asks if there is a newer version, so an update never shows old and new parts together */
const FRESH = { cache: "no-cache" };
const words = text => (text || "").normalize("NFKD").replace(/[\u0300-\u036f]/g, "")
  .toLowerCase().match(/[\p{L}\p{N}]+/gu) || [];

function prepare() {
  vocabulary = new Set();
  const titles = new Map();
  for (const { title } of data.projects) titles.set(title, (titles.get(title) || 0) + 1);
  for (const project of data.projects) {
    project.names = [...new Set(project.authors.map(shortName))];
    /* several projects from one release share a title: tell them apart by folder */
    project.label = titles.get(project.title) > 1 && words(project.folder).join() !== words(project.title).join()
      ? `${project.folder} – ${project.title}` : project.title;
    project.fields = [
      [10, new Set(words(`${project.title} ${project.also || ""} ${project.folder} ${project.name || ""}`))],
      [6, new Set(words(project.authors.join(" ")))],
      [4, new Set(words(`${project.type} ${project.category} ${(project.contents || []).join(" ")}`))],
      [1, new Set(words(project.text))],
    ];
    for (const [, set] of project.fields) for (const word of set) vocabulary.add(word);
  }
}

/* Is b at most `limit` typing mistakes (including swapped letters) from a? */
function isClose(a, b, limit) {
  if (Math.abs(a.length - b.length) > limit) return false;
  let before = [], previous = Array.from({ length: b.length + 1 }, (_, i) => i);
  for (let i = 1; i <= a.length; i++) {
    const row = [i];
    for (let j = 1; j <= b.length; j++) {
      row[j] = Math.min(previous[j] + 1, row[j - 1] + 1, previous[j - 1] + (a[i - 1] !== b[j - 1]));
      if (i > 1 && j > 1 && a[i - 1] === b[j - 2] && a[i - 2] === b[j - 1]) row[j] = Math.min(row[j], before[j - 2] + 1);
    }
    if (Math.min(...row) > limit) return false;
    before = previous;
    previous = row;
  }
  return previous[b.length] <= limit;
}

/* For each typed word: which words in the collection match it, and how well. */
function expand(term) {
  const found = new Map();
  for (const word of vocabulary) {
    if (word === term) found.set(word, 3);
    else if (word.startsWith(term)) found.set(word, 2);
    else if (term.length > 2 && word.includes(term)) found.set(word, 1);
  }
  if (!found.size && term.length > 3) {
    const limit = term.length > 7 ? 2 : 1;
    for (const word of vocabulary) if (isClose(term, word, limit)) found.set(word, 1);
  }
  return found;
}

/* How well one typed word matches the best of these fields of a project. */
function fieldScore(fields, term) {
  let best = 0;
  for (const [weight, set] of fields) {
    let quality = 0;
    if (term.size < set.size) {
      for (const [word, value] of term) if (value > quality && set.has(word)) quality = value;
    } else {
      for (const word of set) quality = Math.max(quality, term.get(word) || 0);
    }
    best = Math.max(best, weight * quality);
  }
  return best;
}

function score(project, terms) {
  let total = 0;
  for (const term of terms) {
    const best = fieldScore(project.fields, term);
    if (!best) return 0;
    total += best;
  }
  return total;
}

/* ---------- files in packs ---------- */

const FILES_FIRST = 8, FILES_MORE = 40, PACKS_FIRST = 12, PACKS_MORE = 24;
/* undefined: not asked for yet, null: loading, false: failed, otherwise the files */
let packFiles;

async function loadPackFiles() {
  packFiles = null;
  try {
    const response = await fetch(`${ROOT}data/pack-files.json`, FRESH);
    if (!response.ok) throw new Error();
    const found = await response.json();
    const text = value => ` ${words(value).join(" ")}`;
    packFiles = data.projects.filter(p => found[p.id]).flatMap(pack => found[pack.id].map(path => {
      const cut = path.lastIndexOf("/") + 1;
      return { pack, path, name: path.slice(cut), folder: path.slice(0, Math.max(0, cut - 1)), inName: text(path.slice(cut)), inFolder: text(path.slice(0, cut)) };
    }));
  } catch {
    packFiles = false;
  }
  if (!$("browse").hidden) updateList(readState());
}

/* Every typed word has to be in the file name, its folder or the title or author of the pack,
   and at least one in the file name or folder: otherwise the pack itself is the result. */
function findFiles(typed, terms, packs) {
  const inPack = new Map([...packs].map(pack => [pack, terms.map(term => fieldScore(pack.fields.slice(0, 2), term) > 0)]));
  const quality = (text, term) => text.includes(` ${term}`) ? 2 : term.length > 2 && text.includes(term) ? 1 : 0;
  const hits = [];
  for (const file of packFiles) {
    const pack = inPack.get(file.pack);
    if (!pack) continue;
    let total = 0, own = false;
    const all = typed.every((term, i) => {
      const value = quality(file.inName, term) * 3 || quality(file.inFolder, term);
      own ||= value > 0;
      total += value;
      return value || pack[i];
    });
    if (all && own) hits.push({ file, total });
  }
  /* the best first, and with equal scores one of each pack in turn */
  const seen = new Map();
  hits.sort((a, b) => b.total - a.total);
  for (const hit of hits) {
    const key = `${hit.file.pack.id} ${hit.total}`;
    hit.turn = seen.get(key) || 0;
    seen.set(key, hit.turn + 1);
  }
  return hits.sort((a, b) => b.total - a.total || a.turn - b.turn).map(hit => hit.file);
}

function packFileRow({ pack, path, name, folder }) {
  return el("li", {}, el("a", { href: pageUrl(pack.id, "file", path) },
    el("span", { class: "name" }, name),
    el("span", { class: "where" }, `In the pack ${pack.name || pack.label}, ${byline(pack)}`),
    folder ? el("span", { class: "where" }, `Folder: ${folder.replaceAll("/", " / ")}`) : null));
}

/* "4 packs and 10 files inside packs", or "" when nothing was found there */
function packSummary(packs, files) {
  const count = (number, noun) => number ? `${number} ${noun}${number === 1 ? "" : "s"}` : "";
  return [count(packs.length, "pack"), files.length ? `${count(files.length, "file")} inside packs` : ""].filter(Boolean).join(" and ");
}

function openPacks() {
  packsOpen = true;
  const state = readState();
  lastList = listHash(state);
  history.replaceState(null, "", lastList);
  updateList(state);
  $("in-packs").scrollIntoView({ block: "start" });
  $("in-packs").querySelector("h2").focus({ preventScroll: true });
}

/* A list with the first items, and a button that adds more of them. */
function growingList(items, row, listClass, label, count, grow) {
  const list = el("ul", { class: listClass }, ...items.slice(0, count).map(row));
  const more = el("button", { type: "button", onclick: () => {
    const from = list.children.length;
    list.append(...items.slice(from, grow()).map(row));
    more.hidden = items.length <= list.children.length;
    list.children[from].querySelector("a").focus({ preventScroll: true });
  } }, label);
  more.hidden = items.length <= count;
  return [list, more];
}

/* Below the projects: a message that packs match too. The packs, and the files inside them, are shown after a click. */
function drawInPacks(state, packs, files) {
  const box = $("in-packs");
  const listed = state.type === "Pack" ? [] : packs;
  const parts = [];
  const summary = packSummary(listed, files);
  if (summary && !packsOpen) {
    box.replaceChildren(el("p", { class: "pack-note" },
      el("span", {}, `${matches.length ? "Also" : "But"} found: ${summary}.`),
      el("button", { type: "button", onclick: openPacks }, listed.length ? "Show results in packs" : "Show these files")));
    box.hidden = false;
    return;
  }
  if (listed.length) {
    parts.push(el("h3", {}, `Packs (${listed.length})`),
      ...growingList(listed, card, "cards", "Show more packs", shownPacks, () => shownPacks += PACKS_MORE));
  }
  if (files.length) {
    const [list, more] = growingList(files, packFileRow, "file-box pack-files", "Show more files", shownFiles, () => shownFiles += FILES_MORE);
    parts.push(el("h3", {}, `Files inside packs (${files.length})`), el("div", { class: "files" }, list), more);
  }
  box.replaceChildren(el("h2", { class: "divider", tabindex: "-1" }, el("span", {}, "Found in packs")), ...parts);
  box.hidden = !parts.length;
}

/* ---------- list ---------- */

const readState = () => {
  const state = { q: $("q").value.trim(), packs: packsOpen ? "1" : "" };
  for (const name of FILTERS) state[name] = $(name).value;
  return state;
};

/* the choice in the Year menu that opens the From and To fields */
const RANGE = "range";

/* From and To in the right order. A year that is still being typed (0020) does not count yet. */
function rangeOf(state) {
  const [from, to] = [state.from, state.to].map(value => /^[1-9]\d{3}-\d\d-\d\d$/.test(value) ? value : "");
  return from && to && from > to ? [to, from] : [from, to];
}

/* when only the year is known, the whole year counts */
function inRange(project, state) {
  const [from, to] = rangeOf(state);
  if (!from && !to) return true;
  if (!project.year) return false;
  return (!from || (project.date || `${project.year}-12-31`) >= from) && (!to || (project.date || `${project.year}-01-01`) <= to);
}

const passes = (project, state, ...skip) =>
  (skip.includes("type") || (state.type ? project.type === state.type : project.type !== "Pack")) &&
  (skip.includes("category") || !state.category || project.category === state.category) &&
  (skip.includes("author") || !state.author || project.names.includes(state.author)) &&
  (skip.includes("site") || !state.site || project.sites.includes(state.site)) &&
  (skip.includes("year") || (state.year === RANGE ? inRange(project, state) : !state.year || String(project.year) === state.year));

/* Fills a dropdown with only the choices that give results right now. */
function fillSelect(name, label, values, selected, sorter) {
  const counts = new Map();
  for (const value of values) if (value) counts.set(String(value), (counts.get(String(value)) || 0) + 1);
  if (selected && !counts.has(selected)) counts.set(selected, 0);
  const options = [...counts].sort(sorter || ((a, b) => a[0].localeCompare(b[0], "en", { sensitivity: "base" })));
  $(name).replaceChildren(el("option", { value: "" }, label),
    ...options.map(([value, count]) => el("option", { value, class: name === "type" ? typeClass(value) : value === UNKNOWN ? "unknown" : undefined }, `${name === "type" && value === "Pack" ? "Packs" : value} (${count})`)));
  $(name).value = selected;
}

function updateList(state) {
  const terms = words(state.q).map(expand);
  const scores = new Map();
  for (const project of data.projects) {
    const value = terms.length ? score(project, terms) : 1;
    if (value) scores.set(project, value);
  }
  const found = [...scores.keys()];
  /* packs count here too: otherwise an author with only packs seems to be missing */
  const choices = name => found.filter(project => passes(project, state, name) ||
    !state.type && project.type === "Pack" && passes(project, state, name, "type"));
  fillSelect("type", "All creations", choices("type").map(p => p.type), state.type, (a, b) => b[1] - a[1]);
  fillSelect("category", "All categories", choices("category").map(p => p.category), state.category);
  fillSelect("author", "All authors", choices("author").flatMap(p => p.names), state.author, (a, b) =>
    (b[0] === UNKNOWN) - (a[0] === UNKNOWN) || a[0].localeCompare(b[0], "en", { sensitivity: "base" }));
  const sites = choices("site").flatMap(p => p.sites);
  fillSelect("site", "All websites", sites, state.site, (a, b) => b[1] - a[1]);
  fillSelect("year", "All years", choices("year").map(p => p.year), state.year === RANGE ? "" : state.year, (a, b) => b[0] - a[0]);
  $("year").options[0].after(el("option", { value: RANGE }, "Between two dates…"));
  if (state.year === RANGE) $("year").value = RANGE;
  $("range").hidden = state.year !== RANGE;

  const byTitle = (a, b) => a.title.localeCompare(b.title, "en", { sensitivity: "base", numeric: true });
  const when = project => project.date || (project.year ? `${project.year}-00-00` : "");
  const byDate = direction => (a, b) => {
    if (!when(a) || !when(b)) return !when(a) - !when(b) || byTitle(a, b);
    return direction * when(a).localeCompare(when(b)) || byTitle(a, b);
  };
  /* without a search there is no best match: put entries with a picture first */
  const best = (a, b) => scores.get(b) - scores.get(a) || !!b.image - !!a.image || byTitle(a, b);
  const sorter = { new: byDate(-1), old: byDate(1), az: byTitle }[state.sort] || best;
  matches = found.filter(project => passes(project, state)).sort(sorter);

  const narrowed = state.q || state.author || state.site || (state.year === RANGE ? rangeOf(state).some(Boolean) : state.year);
  let packs = narrowed && (!state.type || state.type === "Pack")
    ? found.filter(p => p.type === "Pack" && passes(p, state, "type")).sort(best) : [];
  /* an author or website with only packs: show them as the results */
  const onlyPacks = !state.q && !state.type && !matches.length && packs.length > 0;
  if (onlyPacks) [matches, packs] = [packs.sort(sorter), []];
  let files = [];
  if (state.q && !state.category && (!state.type || state.type === "Pack")) {
    if (packFiles === undefined) loadPackFiles();
    else if (packFiles) {
      files = findFiles(words(state.q), terms, data.projects.filter(p => p.type === "Pack" && passes(p, state, "type")));
    }
  }
  const noun = state.type === "Pack" || onlyPacks ? "pack" : "creation";
  $("count").replaceChildren(`${matches.length} ${noun}${matches.length === 1 ? "" : "s"}`);
  const extra = packSummary(state.type === "Pack" ? [] : packs, files);
  /* without projects, the message right below already says this */
  if (extra && matches.length) $("count").append(", and ", el("button", { type: "button", class: "link", onclick: openPacks }, extra));
  const filtered = Boolean(state.q || FILTERS.some(name => state[name]));
  $("clear").hidden = !filtered;
  if (!filtered) {
    const total = data.projects.filter(project => project.type === "Pack").length;
    if (total) $("count").append(", and ", el("a", { href: listHash({ type: "Pack" }) }, `${total} packs`));
  }
  $("about-packs").hidden = state.type !== "Pack" && !onlyPacks;
  /* on the start page: shortcuts to the websites with the most projects */
  $("sites").hidden = filtered;
  if (!filtered) {
    $("sites").replaceChildren("Browse a website:", ...[...$("site").options].slice(1, 7)
      .map(option => el("a", { href: listHash({ site: option.value }) }, option.textContent)));
  }
  const aliases = state.author ? [...new Set(data.projects.flatMap(p => p.authors)
    .filter(author => shortName(author) === state.author).flatMap(aliasesOf))] : [];
  drawInPacks(state, packs, files);
  $("aliases").hidden = !aliases.length;
  $("aliases").replaceChildren(el("strong", {}, state.author), `, also known as ${aliases.join(", ")}`);
  drawCards();
}

const thumbUrl = project => project.thumb ? ROOT + project.thumb : rawUrl(project.image);

function picture(project) {
  const box = el("div", { class: "shot" });
  if (project.image) {
    const image = el("img", { src: thumbUrl(project), alt: "", loading: "lazy" });
    image.addEventListener("error", () => image.replaceWith(el("span", { class: "none" }, "Picture unavailable")));
    box.append(image);
  } else if (project.code) {
    box.append(el("pre", { "aria-hidden": "true" }, ...highlight(project.code)));
  } else {
    box.append(el("span", { class: "none" }, "No picture"));
  }
  return box;
}

/* the colour of each type is in style.css */
const typeClass = type => `type type-${type.toLowerCase().replace(/[^a-z0-9]+/g, "-")}`;
/* packs also show what is inside */
const typeLabels = project => [project.type, ...(project.contents || [])].map(type => el("span", { class: typeClass(type) }, type));

/* build.py writes this for <Unknown Author> */
const UNKNOWN = "Unknown author";

/* "Name", or "Name (alias)" when the search is for that alias and not for the name */
function withAlias(name, project) {
  const has = (text, term) => words(text).some(word => word.startsWith(term));
  const terms = words($("q").value).filter(term => term.length > 2 && !has(name, term));
  const alias = project.authors.filter(author => shortName(author) === name).flatMap(aliasesOf)
    .find(text => terms.some(term => has(text, term)));
  return alias ? `${name} (${alias})` : name;
}

/* Editors are not shown as authors. They are only named when the original is not on the same page. */
function byline(project) {
  const editors = (project.editors || []).map(shortName);
  const makers = project.names.filter(name => !editors.includes(name));
  if (makers.every(name => name === UNKNOWN)) return "Author unknown";
  return `by ${makers.map(name => withAlias(name, project)).join(", ")}${editors.length && project.versions === 1 ? `, edited by ${editors.join(", ")}` : ""}`;
}

function card(project) {
  const facts = [project.category, project.year,
    project.versions > 1 ? `${project.versions} versions` : ""].filter(Boolean).join(", ");
  return el("li", {}, el("a", { class: "card", href: pageUrl(project.id) },
    picture(project),
    el("div", { class: "card-text" },
      el("h2", {}, project.name || project.label),
      project.name ? el("div", { class: "post" }, `From: ${project.title}`) : null,
      el("div", { class: byline(project) === "Author unknown" ? "by unknown" : "by" }, byline(project)),
      el("div", { class: "facts" }, ...typeLabels(project), facts && el("span", {}, facts)))));
}

function drawCards() {
  const list = $("results");
  if (!matches.length) {
    list.replaceChildren(el("li", { class: "empty" }, $("in-packs").hidden
      ? "No results. Try fewer words, or clear the filters." : $("q").value.trim() ? `No results for “${$("q").value.trim()}”.` : "No results."));
  } else {
    list.replaceChildren(...matches.slice(0, shown).map(card));
  }
  $("more").hidden = matches.length <= shown;
  $("random").hidden = !matches.length;
}

/* ---------- random project ---------- */

const visited = new Set();

/* what the filters show, or every project when the page was reloaded on a random one */
const randomPool = () => matches.length ? matches : data.projects.filter(p => p.type !== "Pack");

/* Opens one of the shown projects, and repeats none until all have been opened. */
function openRandom(current) {
  const others = randomPool().filter(p => p.id !== current);
  let choices = others.filter(p => !visited.has(p.id));
  if (!choices.length) {
    others.forEach(p => visited.delete(p.id));
    choices = others;
  }
  if (!choices.length) return;
  /* the mark stays with this page in the browser history, also after Back or a reload */
  history.pushState({ random: true }, "", pageUrl(choices[Math.floor(Math.random() * choices.length)].id));
  route();
}

/* ---------- code viewer ---------- */

const TOKENS = /(#\[[\s\S]*?\]#|#(?!include|ifdef|ifndef|else|endif)[^\n]*)|("(?:\\.|[^"\\])*")|(^@\w+|#(?:include|ifdef|ifndef|else|endif)\b)|\b(if|else|elseif|while|for|foreach|switch|case|default|break|continue|return|function|local|event|try|catch|do|let|const)\b|\b(\d+(?:\.\d+)?)\b|\b([a-z]\w*)(?=\s*\()|\b([A-Z]\w*)\b/gm;
const CLASSES = ["c", "s", "d", "k", "n", "f", "v"];

function highlight(code) {
  const out = [];
  let last = 0;
  for (const match of code.matchAll(TOKENS)) {
    if (match.index > last) out.push(code.slice(last, match.index));
    out.push(el("span", { class: CLASSES[match.slice(1).findIndex(group => group !== undefined)] }, match[0]));
    last = match.index + match[0].length;
  }
  out.push(code.slice(last));
  return out;
}

async function fetchFile(path) {
  const response = await fetch(rawUrl(path));
  if (!response.ok) throw new Error(`GitHub answered ${response.status}`);
  return response;
}

const baseName = path => path.split("/").pop();
/* dupes are packed data, so there is nothing to read in them, but some have an expression2 or cpuchip folder with code */
const isReadable = (path, size) => size < 1.5e6 && !/\/(advdupe2|adv_duplicator|dupes)\/(?!.*\/(expression2|cpuchip)\/)/i.test(path) &&
  (/\.(txt|e2|lua|md|json|php|py|ini|cfg|vmf|obj|c|cpp|h)$/i.test(path) || !/\.[a-z]\w{0,4}$/i.test(baseName(path)));

async function viewFile(path, viewer) {
  const current = ++request;
  viewer.replaceChildren(el("p", { role: "status" }, "Loading the file…"));
  try {
    const code = await (await fetchFile(path)).text();
    if (current !== request) return;
    const copy = el("button", { type: "button", onclick: async () => {
      try {
        await navigator.clipboard.writeText(code);
        copy.textContent = "Copied";
      } catch {
        copy.textContent = "Copying was blocked";
      }
      setTimeout(() => { copy.textContent = "Copy code"; }, 2000);
    } }, "Copy code");
    const title = el("h2", { tabindex: "-1" }, baseName(path));
    const plain = code.length > 200000 || /\.(json|vmf|obj|md)$/i.test(path);
    viewer.replaceChildren(el("div", { class: "viewer-head" }, title, copy),
      el("pre", { tabindex: "0" }, ...(plain ? [code] : highlight(code))));
    viewer.scrollIntoView({ block: "start" });
    title.focus({ preventScroll: true });
  } catch (error) {
    if (current === request) viewer.replaceChildren(el("p", { role: "alert" }, `Could not load this file. ${error.message}.`));
  }
}

function saveBlob(blob, name) {
  const url = URL.createObjectURL(blob);
  el("a", { href: url, download: name }).click();
  setTimeout(() => URL.revokeObjectURL(url), 60000);
}

async function downloadFile(path, button) {
  button.disabled = true;
  try {
    saveBlob(await (await fetchFile(path)).blob(), baseName(path));
    button.textContent = "Download";
  } catch {
    button.textContent = "Failed, try again";
  }
  button.disabled = false;
}

/* every file is loaded separately, so very large packs are left to GitHub */
const ZIP_FILES = 500, ZIP_BYTES = 100 * 1048576;

const tooLarge = files => files.length > ZIP_FILES || files.reduce((sum, file) => sum + file[1], 0) > ZIP_BYTES;

/* Saves files of a version, with its info.md, as one zip. */
async function downloadAll(version, files, name, button) {
  button.dataset.label ||= button.textContent;
  /* the buttons of folders have less room */
  const short = "short" in button.dataset;
  const paths = [`${version.dir}/info.md`, ...files.map(file => file[0])];
  const loaded = new Array(paths.length);
  let next = 0, done = 0, failed = false;
  const worker = async () => {
    while (next < paths.length && !failed) {
      const i = next++;
      try {
        const bytes = new Uint8Array(await (await fetchFile(paths[i])).arrayBuffer());
        loaded[i] = [`${name}/${paths[i].slice(version.dir.length + 1)}`, bytes];
      } catch (error) {
        failed = true;
        throw error;
      }
      if (!failed) button.textContent = `${short ? "" : "Loading "}${++done} of ${paths.length}`;
    }
  };
  button.disabled = true;
  try {
    await Promise.all(Array.from({ length: 6 }, worker));
    saveBlob(makeZip(loaded), `${name}.zip`);
    button.textContent = button.dataset.label;
  } catch {
    /* never save a zip with files missing */
    button.textContent = short ? "Try again" : "Failed, try again";
  }
  button.disabled = false;
}

/* ---------- project page ---------- */

const fileSize = bytes => bytes < 1024 ? `${bytes} B` : bytes < 1048576 ? `${Math.round(bytes / 1024)} KB` : `${(bytes / 1048576).toFixed(1)} MB`;

/* Turns web addresses in plain text into links. */
function linkify(text) {
  text = text.replace(/\[[^\]]*\]\((https?:\/\/[^\s)]+)\)/g, "$1");
  return text.split(/(https?:\/\/[^\s)\]]+)/).map((part, i) => {
    if (i % 2 === 0) return part;
    let label = part;
    try {
      const url = new URL(part);
      if (part.length > 60) label = url.hostname.replace(/^www\./, "") + "/…";
    } catch { return part; }
    return el("a", { href: part, rel: "noopener nofollow" }, label);
  });
}

function sidebar(detail, version, project) {
  const side = el("aside", { class: "side", "aria-label": "Details" });
  const issue = (subject, question) => `${data.github}/issues/new?title=${encodeURIComponent(`${subject}: ${version.title}`)}`
    + `&body=${encodeURIComponent(`Folder: ${version.dir}\n\n${question}\n`)}`;
  let section, list;
  for (const [heading, key, value] of version.meta) {
    if (!list || heading !== section) {
      section = heading;
      list = el("dl");
      side.append(el("h2", {}, heading || "Details"), list);
    }
    const isAuthor = /(author|^edited by)$/i.test(key);
    const isPublisher = /^publisher$/i.test(key);
    list.append(el("dt", {}, key || "Note"), el("dd", {}, ...(isAuthor
      ? [el("a", { href: listHash({ author: shortName(value), type: project.type === "Pack" ? "Pack" : "" }), title: "Show everything by this author", class: value === UNKNOWN ? "unknown" : undefined }, shortName(value))]
      : linkify(isPublisher ? shortName(value) : value))));
    /* project.authors has the aliases from every project of this author */
    const aliases = isAuthor ? aliasesOf(project.authors.find(author => shortName(author) === shortName(value)) || value) : isPublisher ? aliasesOf(value) : [];
    if (aliases.length) list.append(el("dt", {}, aliases.length === 1 ? "Alias" : "Aliases"), el("dd", {}, aliases.join(", ")));
    if (isAuthor && value === UNKNOWN) {
      list.append(el("dd", {}, "Do you know who made this? ", el("a", { href: issue("Author", "Who made this, and where can that be seen?") }, "Tell me on GitHub")));
    }
  }
  if (project.sites.length) {
    side.append(el("h2", {}, "Found on"), ...project.sites.map(site => el("p", {},
      el("a", { href: listHash({ site, type: project.type === "Pack" ? "Pack" : "" }) }, `More from ${site}`))));
  }
  side.append(el("h2", {}, "How to use it"));
  if (version.locks.length) side.append(el("p", {}, "SteamID or name: must be changed, see the notice on this page."));
  if (detail.target) {
    side.append(el("p", {}, "Put the files in this folder inside your GarrysMod folder:"), el("p", {}, el("code", {}, detail.target)));
  } else {
    side.append(el("p", {}, "This holds different kinds of files. Look for folder names such as expression2 or advdupe2, and copy those into garrysmod/data."));
  }
  side.append(el("p", {}, el("a", { href: githubUrl("tree", version.dir) }, "Open this folder on GitHub")),
    el("p", {}, el("a", { href: issue("Correction or removal", "What should change?") }, "Request a correction or removal")));
  return side;
}

/* ---------- file list ---------- */

const byName = (a, b) => a.localeCompare(b, "en", { sensitivity: "base", numeric: true });

function fileRow([path, size], name, viewer) {
  const download = el("button", { type: "button", "aria-label": `Download ${name}`, onclick: () => downloadFile(path, download) }, "Download");
  return el("li", {}, el("span", { class: "name" }, name), el("span", { class: "size" }, fileSize(size)),
    isReadable(path, size) ? el("button", { type: "button", "aria-label": `View ${name}`, onclick: () => viewFile(path, viewer) }, "View") : null,
    download);
}

/* The files as nested folders: { folders: Map(name -> folder), files: [[file, name]], all: [file] } */
function fileTree(files, prefix) {
  const folder = () => ({ folders: new Map(), files: [], all: [] });
  const root = folder();
  for (const file of files) {
    const parts = file[0].slice(prefix).split("/");
    const name = parts.pop();
    let at = root;
    at.all.push(file);
    for (const part of parts) {
      if (!at.folders.has(part)) at.folders.set(part, folder());
      at = at.folders.get(part);
      at.all.push(file);
    }
    at.files.push([file, name]);
  }
  return root;
}

/* Rows are only made when a folder is opened, because some packs have thousands of files. */
function treeRows(tree, version, name, viewer, parent = version.dir) {
  const folders = [...tree.folders].sort((a, b) => byName(a[0], b[0])).map(([label, folder]) => {
    /* a folder with nothing but one other folder is shown as one step: a/b */
    while (!folder.files.length && folder.folders.size === 1) {
      const [[next, inner]] = folder.folders;
      label += `/${next}`;
      folder = inner;
    }
    const size = folder.all.reduce((sum, file) => sum + file[1], 0);
    const details = el("details", {}, el("summary", {}, el("span", { class: "name" }, label),
      el("span", { class: "size" }, `${folder.all.length} file${folder.all.length === 1 ? "" : "s"}, ${fileSize(size)}`)));
    const path = `${parent}/${label}`;
    const fill = () => {
      if (details.children.length > 1) return;
      details.append(el("ul", {}, ...treeRows(folder, version, name, viewer, path)));
    };
    details.addEventListener("toggle", fill);
    /* nothing else to choose from, so open it right away */
    if (tree.folders.size === 1 && !tree.files.length) {
      fill();
      details.open = true;
    }
    /* a folder with everything in it already has the button above the list */
    let action = null;
    if (folder.all.length > 1 && folder.all.length < version.files.length) {
      action = tooLarge(folder.all)
        ? el("a", { class: "folder-action", href: githubUrl("tree", path), "aria-label": `Open ${label} on GitHub` }, "On GitHub")
        : el("button", { type: "button", class: "folder-action", title: "Download this folder as .zip", "aria-label": `Download folder ${label} as zip`,
          "data-short": "", onclick: () => downloadAll(version, folder.all, `${name} - ${label.replaceAll("/", " - ")}`, action) }, "Download");
    }
    return el("li", { class: "folder" }, details, action);
  });
  return [...folders, ...tree.files.sort((a, b) => byName(a[1], b[1])).map(([file, label]) => fileRow(file, label, viewer))];
}

const FOUND_FILES = 100;

function fileList(detail, version, viewer) {
  const prefix = version.dir.length + 1;
  const files = version.files;
  const size = files.reduce((sum, file) => sum + file[1], 0);
  const folder = baseName(detail.folder).trim();
  const name = detail.versions.length > 1 ? `${folder} - ${version.label}` : folder;
  let all = null;
  if (tooLarge(files)) {
    all = el("p", {}, "Too large to download at once here. ", el("a", { href: githubUrl("tree", version.dir) }, "Open it on GitHub"));
  } else if (files.length > 1) {
    all = el("button", { type: "button", onclick: () => downloadAll(version, files, name, all) }, "Download all (.zip)");
  }
  const head = el("div", { class: "files-head" },
    el("h2", {}, `Files (${files.length}${files.length ? `, ${fileSize(size)}` : ""})`), all);
  if (!files.length) return el("section", { class: "files" }, head, el("p", {}, "There are no files here, only this description."));

  const tree = el("ul", { class: "file-box" }, ...treeRows(fileTree(files, prefix), version, name, viewer));
  if (files.length <= 10) return el("section", { class: "files" }, head, tree);

  const found = el("ul", { class: "file-box", hidden: "" });
  const status = el("p", { class: "size", role: "status" });
  const search = el("input", { type: "search", placeholder: "Search these files", "aria-label": "Search these files", autocomplete: "off",
    oninput: () => {
      const terms = search.value.toLowerCase().split(/\s+/).filter(Boolean);
      const hits = terms.length ? files.filter(file => {
        const path = file[0].slice(prefix).toLowerCase();
        return terms.every(term => path.includes(term));
      }) : [];
      tree.hidden = terms.length > 0;
      found.hidden = !hits.length;
      found.replaceChildren(...hits.slice(0, FOUND_FILES).map(file => fileRow(file, file[0].slice(prefix), viewer)));
      status.textContent = !terms.length ? "" : hits.length > FOUND_FILES
        ? `${hits.length} files found, showing the first ${FOUND_FILES}` : `${hits.length} file${hits.length === 1 ? "" : "s"} found`;
    } });
  return el("section", { class: "files" }, head, search, status, tree, found);
}

/* ---------- pictures ---------- */

const isPictures = node => node.tagName === "P" && node.querySelector("img") && !node.textContent.trim() &&
  [...node.children].every(child => child.tagName === "IMG" || child.tagName === "BR");

/* Puts pictures that follow each other in one grid, so they do not fill the page one by one. */
function groupPictures(prose) {
  for (const first of [...prose.children]) {
    if (first.parentNode !== prose || !isPictures(first)) continue;
    const run = [first];
    while (run[run.length - 1].nextElementSibling && isPictures(run[run.length - 1].nextElementSibling)) {
      run.push(run[run.length - 1].nextElementSibling);
    }
    const images = run.flatMap(node => [...node.querySelectorAll("img")]);
    if (images.length < 2) continue;
    const grid = el("div", { class: "gallery" });
    first.before(grid);
    grid.append(...images);
    run.forEach(node => node.remove());
  }
}

/* Makes every picture open large when clicked. Pictures inside a link keep their link. */
function makeZoomable(root) {
  for (const image of root.querySelectorAll("img")) {
    if (image.closest("a")) continue;
    const button = el("button", { type: "button", class: "zoom", "aria-label": image.alt ? `Enlarge: ${image.alt}` : "Enlarge picture",
      onclick: () => openPicture(button) });
    image.replaceWith(button);
    button.append(image);
    image.addEventListener("error", () => button.remove());
  }
}

/* The picture from the search results, small beside the title, to recognise what was clicked.
   A click opens the large one further down the page. */
function headPicture(project) {
  if (!project.image) return null;
  const image = el("img", { src: thumbUrl(project), alt: "" });
  const large = () => [...$("project").querySelectorAll(".zoom")]
    .find(zoom => zoom.querySelector("img").src === new URL(rawUrl(project.image), location.href).href);
  const button = el("button", { type: "button", class: "head-picture", "aria-label": "Enlarge picture",
    onclick: () => { if (large()) openPicture(large()); } }, image);
  /* the large one can be missing, for example in another version */
  queueMicrotask(() => { button.disabled = !large(); });
  image.addEventListener("error", () => button.remove());
  return button;
}

let closePicture = () => {};

function openPicture(button) {
  const buttons = [...$("project").querySelectorAll(".zoom")];
  let index = buttons.indexOf(button);
  const large = el("img", { alt: "" });
  const count = el("span", { role: "status" });
  const show = step => {
    index = (index + step + buttons.length) % buttons.length;
    const image = buttons[index].querySelector("img");
    large.src = image.src;
    large.alt = image.alt || `Picture ${index + 1}`;
    count.textContent = `${index + 1} of ${buttons.length}`;
  };
  const many = buttons.length > 1;
  const dialog = el("dialog", { class: "lightbox", "aria-label": "Picture" }, large,
    el("div", { class: "lightbox-bar" },
      many ? el("button", { type: "button", onclick: () => show(-1) }, "Previous") : null,
      many ? count : null,
      many ? el("button", { type: "button", onclick: () => show(1) }, "Next") : null,
      el("button", { type: "button", onclick: () => dialog.close() }, "Close")));
  dialog.addEventListener("keydown", event => {
    if (many && event.key === "ArrowLeft") show(-1);
    if (many && event.key === "ArrowRight") show(1);
  });
  /* a click next to the picture closes it too */
  dialog.addEventListener("click", event => { if (event.target === dialog) dialog.close(); });
  dialog.addEventListener("close", () => {
    dialog.remove();
    buttons[index].focus();
  });
  closePicture = () => dialog.close();
  show(0);
  document.body.append(dialog);
  dialog.showModal();
}

/* What a script does when it is used by someone who is not its author; build.py finds these */
const LOCK_EFFECTS = {
  removes: "otherwise it removes or breaks itself",
  duped: "only needed if you use it in a dupe, otherwise it removes itself there",
  commands: "otherwise it runs console commands on your game",
  sends: "otherwise it sends your name and SteamID to a website of the author, or delete that line",
};

function lockNotice(version) {
  const files = new Map();
  for (const lock of version.locks) files.set(lock[0], [...(files.get(lock[0]) || []), lock]);
  if (!files.size) return null;
  const rows = [...files].map(([path, locks]) => {
    const [, line, by, , effect] = locks[0];
    const lines = [...new Set(locks.map(lock => lock[1]))];
    const values = [...new Set(locks.map(lock => lock[3]))];
    const where = line ? `on line ${lines.join(" and ")}` : "in the chip inside this dupe";
    return el("li", {}, el("strong", {}, baseName(path)), `: change `, ...values.flatMap((value, i) => [i ? " and " : "", el("code", {}, value)]),
      ` ${where} to your own ${by === "name" ? "Steam name" : "SteamID"}, ${LOCK_EFFECTS[effect]}.`);
  });
  const many = rows.length > 3;
  return el("section", { class: "notice", "aria-label": "Before you use it" },
    el("h2", {}, many ? `${rows.length} files here check who uses them` : "Change this before you use it"),
    many ? el("details", {}, el("summary", {}, "Show what to change"), el("ul", {}, ...rows)) : el("ul", {}, ...rows));
}

/* The same script or dupe in a pack */
function savedIn(version) {
  if (!version.packs?.length) return null;
  return el("p", { class: "saved" }, `Also saved in the ${version.packs.length > 1 ? "packs" : "pack"}: `,
    ...version.packs.flatMap(([id, title], i) => [i ? ", " : "", el("a", { href: pageUrl(id) }, title)]));
}

/* The code of a dupe, or the dupe of a code. build.py compares them: "also available as" is only said when the code is the same. */
function alsoAvailable(version) {
  return (version.twins || []).map(([id, type, label, match]) => {
    const isCode = type === "Expression 2";
    const thing = isCode ? "Expression 2 code" : `a dupe${type === "Dupe" ? "" : ` (${type})`}`;
    const [text, difference] = match === "same" ? [`Also available as ${thing}`, ""]
      : match === "none" ? (isCode ? ["The Expression 2 code that goes with this dupe", " (the dupe has no code in it)"]
        : [`The dupe that goes with this code (${type})`, " has no code in it"])
      : [`There is also ${thing}`, match === "other" ? `, but ${isCode ? "it is a different version than the code in this dupe" : "it has a different version of the code"}` : ""];
    return el("p", { class: "twin" },
      el("a", { href: pageUrl(id, "version", label) }, text), difference);
  });
}

/* Ctrl+A in the code selects the code and not the whole page */
function selectCode(event) {
  if (event.key.toLowerCase() !== "a" || !(event.ctrlKey || event.metaKey) || event.shiftKey || event.altKey) return;
  const code = event.currentTarget.querySelector("pre");
  if (!code) return;
  event.preventDefault();
  getSelection().selectAllChildren(code);
}

function drawVersion(detail, project, index) {
  request++;
  const version = detail.versions[index];
  const prose = el("div", { class: "prose" });
  /* escaped by build.py, which only lets its own tags through */
  prose.innerHTML = version.html || "<p>No description was saved for this one.</p>";
  for (const node of prose.querySelectorAll("[data-file]")) {
    if (node.tagName === "IMG") node.src = rawUrl(node.dataset.file);
    else node.href = githubUrl("blob", node.dataset.file);
  }
  for (const link of prose.querySelectorAll('a[href^="#/p/"]')) link.href = pageUrl(link.getAttribute("href").slice(4));
  groupPictures(prose);
  const pictures = version.shown.length ? [] :
    version.files.map(file => file[0]).filter(path => /\.(png|jpe?g|gif|webp)$/i.test(path)).slice(0, 6);
  const viewer = el("section", { class: "viewer", "aria-label": "File contents", onkeydown: selectCode });
  const switcher = detail.versions.length > 1 ? el("div", { class: "versions", role: "group", "aria-label": "Version" },
    ...detail.versions.map((item, i) => el("button", {
      type: "button", "aria-pressed": String(i === index),
      onclick: () => {
        drawVersion(detail, project, i);
        $("project").querySelector('.versions [aria-pressed="true"]').focus();
      },
    }, item.label))) : null;

  $("project").replaceChildren(
    el("div", { class: "project-nav" },
      el("a", { class: "back", href: lastList }, "Back to results"),
      history.state?.random && randomPool().some(p => p.id !== project.id)
        ? el("button", { type: "button", class: "random", onclick: () => openRandom(project.id) }, "Another random") : null),
    el("div", { class: "project-head" }, headPicture(project), el("div", {},
      el("h1", { tabindex: "-1" }, project.name || version.title),
      ...(project.name ? [el("p", { class: "post" }, `From the post: ${version.title}`)] : []),
      el("p", { class: "types" }, ...typeLabels(project),
        project.category ? el("a", { class: "category", href: listHash({ type: project.type, category: project.category }), title: "Show everything in this category" }, project.category) : null))),
    ...(switcher ? [switcher] : []),
    el("div", { class: "layout" },
      el("div", { class: "body" },
        pictures.length ? el("div", { class: "gallery" }, ...pictures.map(path => el("img", { src: rawUrl(path), alt: "", loading: "lazy" }))) : null,
        ...alsoAvailable(version), lockNotice(version), prose, savedIn(version), fileList(detail, version, viewer), viewer),
      sidebar(detail, version, project)));
  makeZoomable($("project").querySelector(".body"));
}

/* The file that was chosen in the search results, above the other files of its pack. */
function showChosenFile(version, path) {
  const file = version.files.find(item => item[0] === `${version.dir}/${path}`);
  const section = $("project").querySelector(".files");
  const viewer = $("project").querySelector(".viewer");
  const box = el("section", { class: "files chosen" }, el("h2", { tabindex: "-1" }, "The file you chose"),
    el("ul", { class: "file-box" }, fileRow(file, path, viewer)));
  section.before(box);
  box.scrollIntoView({ block: "center" });
  box.querySelector("h2").focus({ preventScroll: true });
}

async function showProject(id, chosen, label) {
  const address = location.href;
  const project = data.projects.find(item => item.id === id);
  $("browse").hidden = true;
  $("project").hidden = false;
  window.scrollTo(0, 0);
  const fail = message => $("project").replaceChildren(
    el("a", { class: "back", href: lastList }, "Back to results"), el("p", { role: "alert" }, message));
  if (!project) return fail("This creation is not in the collection. It may have been moved or removed.");
  document.title = `${project.name || project.title} | GModCollection`;
  setCanonical(pageUrl(id));
  visited.add(id);
  /* the page as build.py wrote it stays until everything is loaded */
  if (!written) $("project").replaceChildren(el("p", { role: "status" }, "Loading…"));
  written = false;
  try {
    const response = await fetch(`${ROOT}data/${id}.json`, FRESH);
    if (!response.ok) throw new Error();
    const detail = await response.json();
    if (location.href !== address) return;
    const index = chosen ? detail.versions.findIndex(v => v.files.some(file => file[0] === `${v.dir}/${chosen}`)) : -1;
    const wanted = label ? detail.versions.findIndex(v => v.label === label) : -1;
    drawVersion(detail, project, index >= 0 ? index : wanted >= 0 ? wanted : detail.main);
    if (index >= 0) return showChosenFile(detail.versions[index], chosen);
    $("project").querySelector("h1").focus({ preventScroll: true });
  } catch {
    if (location.href === address) fail("Could not load this creation. Check your connection and reload the page.");
  }
}

/* ---------- addresses: #/?q=mech&type=..., creation/<id>/, creation/<id>/?file=<path in a pack> and creation/<id>/?version=<name> ---------- */

let lastList = `${ROOT}#/`;
/* is the creation that build.py wrote in this page still on it? */
let written = !$("project").hidden;

function listHash(state) {
  const params = new URLSearchParams();
  for (const name of ["q", ...FILTERS, "packs"]) if (state[name]) params.set(name, state[name]);
  const text = params.toString();
  return `${ROOT}#/${text ? `?${text}` : ""}`;
}

function route() {
  closePicture();
  /* the addresses from before creations had their own page */
  const old = location.hash.match(/^#\/p\/([\w-]+)(\?.*)?$/);
  if (old) history.replaceState(history.state, "", pageUrl(old[1]) + (old[2] || ""));
  const id = location.hash.startsWith("#/") ? null : location.href.slice(ROOT.length).match(/^creation\/([\w-]+)/);
  if (id) {
    if (!$("browse").hidden) listScroll = window.scrollY;
    const params = new URLSearchParams(location.search);
    return showProject(id[1], params.get("file"), params.get("version"));
  }
  written = false;
  setCanonical(ROOT);
  request++;
  const params = new URLSearchParams(location.hash.split("?")[1] || "");
  packsOpen = params.get("packs") === "1";
  const state = { q: params.get("q") || "", packs: packsOpen ? "1" : "" };
  for (const name of FILTERS) state[name] = params.get(name) || "";
  const returning = $("browse").hidden && listHash(state) === lastList;
  if (!returning) {
    shown = PAGE;
    shownFiles = FILES_FIRST;
    shownPacks = PACKS_FIRST;
  }
  lastList = listHash(state);
  $("project").hidden = true;
  $("browse").hidden = false;
  document.title = state.q ? `${state.q} | GModCollection` : "GModCollection";
  if ($("q").value.trim() !== state.q) $("q").value = state.q;
  for (const name of ["from", "to", "sort"]) if ($(name).value !== state[name]) $(name).value = state[name];
  updateList(state);
  window.scrollTo(0, returning ? listScroll : 0);
}

/* browsers use this address when someone shares the page */
function setCanonical(address) {
  const link = document.querySelector('link[rel="canonical"]');
  if (link) link.href = address;
}

/* Opens the pages of this site without loading everything again. */
function followLink(event) {
  if (event.defaultPrevented || event.button || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
  const link = event.target.closest("a[href]");
  if (!link || !link.href.startsWith(ROOT) || !/^(#\/.*|creation\/[\w-]+\/(\?[^#]*)?)?$/.test(link.href.slice(ROOT.length))) return;
  event.preventDefault();
  if (link.href !== location.href) history.pushState(null, "", link.href);
  route();
}

function changed() {
  packsOpen = false;
  const state = readState();
  lastList = listHash(state);
  shown = PAGE;
  shownFiles = FILES_FIRST;
  shownPacks = PACKS_FIRST;
  history.replaceState(null, "", lastList);
  updateList(state);
}

async function start() {
  try {
    const response = await fetch(`${ROOT}data/index.json`, FRESH);
    if (!response.ok) throw new Error();
    data = await response.json();
  } catch {
    $("count").textContent = "The collection could not be loaded. Check your connection and reload the page.";
    return;
  }
  /* build.py --serve hands out the local files, so unpublished work shows up too */
  if (location.hostname === "localhost") data.raw = `${ROOT}raw/`;
  prepare();
  $("repo").href = data.github;
  /* the calendars only offer the years of the collection */
  const dates = data.projects.map(project => project.date).filter(Boolean).sort();
  for (const name of ["from", "to"]) {
    $(name).min = dates[0];
    $(name).max = dates[dates.length - 1];
  }
  let timer;
  $("q").addEventListener("input", () => { clearTimeout(timer); timer = setTimeout(() => { if (!$("browse").hidden) changed(); }, 120); });
  $("search").addEventListener("submit", event => { event.preventDefault(); clearTimeout(timer); changed(); });
  for (const name of FILTERS) {
    $(name).addEventListener("change", () => {
      if (name === "type") $("category").value = "";
      if (name === "year") $("from").value = $("to").value = "";
      changed();
    });
  }
  $("clear").addEventListener("click", () => {
    $("q").value = "";
    for (const name of FILTERS) $(name).value = "";
    changed();
    $("q").focus();
  });
  $("random").addEventListener("click", () => openRandom());
  $("more").addEventListener("click", () => {
    const first = shown;
    shown += PAGE;
    drawCards();
    $("results").children[first].querySelector("a").focus({ preventScroll: true });
  });
  document.addEventListener("click", followLink);
  window.addEventListener("popstate", route);
  route();
}

/* links in the page itself are written from its own folder: complete them, because the address changes without a reload */
for (const link of document.querySelectorAll(".top a, footer a")) link.href = link.href;
/* the list of all creations is complete as it is */
if (!location.href.startsWith(`${ROOT}all/`) || location.hash.startsWith("#/")) start();
