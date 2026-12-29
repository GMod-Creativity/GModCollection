# Expression 2 - Color Images Downloader

## Details

### Author

- Author: VVoMan_PL

### Publication Info

- Title: Color Images Downloader
- Date (dd-mm-yyyy): 14-02-2010
- Source: https://web.archive.org/web/20100714104643/http://www.wiremod.com/forum/finished-contraptions/18159-color-images-downloader.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Shows a picture from the internet on a digital screen of 128x128. It takes about 15 seconds.

E2 could not download pictures by itself, so it uses a PHP script on your own PC that turns the picture into a file that the E2 can read.

### Instructions

1. Run a web server with PHP on your PC and put `index.php` in the folder `colorimages`
2. Put `htaccess.txt` in the same folder and rename it to `.htaccess`
3. Change `<YOUR USERNAME>` in `index.php`, so the folder is right
4. Put `refresh-color-image.lua` in `lua/autorun/client/`
5. Type `wire_expression2_concmd 1` in the console
6. Wire `Screen` to the wirelink of a digital screen and say `-load <link of the picture>`

It works with jpg, png and gif.
