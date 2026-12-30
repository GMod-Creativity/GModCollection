# Expression 2 - Oh No... Not Another Image to Digital Screen Contraption...

## Details

### Author

- Author: Masogir
- Steam Profile: https://steamcommunity.com/profiles/76561197964150729
- YouTube: https://www.youtube.com/@Maso5

### Publication Info

- Title: Oh No... Not Another Image to Digital Screen Contraption...
- Date (dd-mm-yyyy): 03-12-2010
- Source: https://web.archive.org/web/20150506145835/http://www.wiremod.com:80/forum/finished-contraptions/23797-oh-no-not-another-image-digital-screen-contraption.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The web server of Paper Clip is most likely gone, so you need your own. Put `maso.php` on a web server with PHP and change `PHPFile` in the code to its link. Only do this on a server for yourself, because the script opens every link that it gets.
>
> 1. Wire `DS` to the wirelink of a digital screen
> 2. Say `>` with the link of the picture in the chat, for example `>http://example.com/picture.png`. The link has to start with `http://`, `https://` does not work

I needed some motivation to learn PHP so I made this. Simply type an image (jpg/png/gif) path in chat and the image magically appears on a digital screen. I didn't plan on releasing this but people with access to web servers kept asking for it so... whatever...

### UPDATE

Paper Clip has generously decided to host the PHP script so that anybody can use it. The PHP script I posted is no longer required however; I will leave the code on the post for anybody who would rather use their web server. Thanks again Paper Clip!

### Things to note

Nothing will appear on the digital screen until the expression2 processes at least 25% of the image.  
When loading BIG images, slight lag spikes will occur at 25%, 50%, 75%, and 100%.  
The server in which you are using this contraption on needs the official wiremod HTTP functions or this will not work.  
This only supports jpeg/jpg, png, and gif image types (interesting results with animated gif's...).

### Optional

Make sure that your web server supports PHP or this will not work.  
Make sure to edit line 15 in the expression to your new PHP link or this will not work.

### Expression2 Code

File: `imagewriter.txt`

**PHP Code (Now Optional):**

File: `maso.php`

### Special Thanks

- 0ut$ider - Thanks buddy, I know PHP now.
- Drunkie - Gave me access to his personal web server and provided meaningful suggestions on the E2.
- Paper Clip - Hosting the PHP file on his web server
