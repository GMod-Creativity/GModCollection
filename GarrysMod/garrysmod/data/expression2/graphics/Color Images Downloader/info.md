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

> GModCollection Comment: How to set it up:
>
> 1. Run a web server with PHP on your PC and put `index.php` in the folder `colorimages`
> 2. Put `htaccess.txt` in the same folder and rename it to `.htaccess`
> 3. Change `<YOUR USERNAME>` in `index.php`, so the folder is right
> 4. Put `refresh-color-image.lua` in `lua/autorun/client/`
> 5. Type `wire_expression2_concmd 1` in the console
> 6. Wire `Screen` to the wirelink of a digital screen and say `-load <url to image>`
>
> It works with jpg, png and gif. The pictures of the author are lost.

Hello!

I always wanted to retrieve data from internet using E2. That seemed impossible for me for quite a long time, but recently I found a way how to do that. It's quite complicated, but it works. It goes like this:

**E2** --(console command)--> **LUA script** --(http.Get())--> **PHP script** --(e2file, chat)--> **E2**

Chat is only to tell the E2 when to start uploading the file.

To try it, I made a simple script that retrieved some weather data from internet (temperature, pressure, wind), and displayed on digital screen. That worked.

So, after trying this way, I started making the images downloader.  
I made 2 versions of it - 24bit grayscale one, and 10bit color one.

Here I will only present the 10bit color one.
### How it works
1. E2 executes console command "refresh_color_image" when someone wants to load the image (by typing `-load <url to image>` in chat).
2. LUA script executes the PHP script by http.Get() function.
3. PHP script downloads the image, converts it to 128x128 and saves the data file in data/e2files directory.
4. When PHP script is done, LUA tells E2 to start uploading saved file by writing in chat "[color_image_done]".
5. E2 uploads the file and displays the image on a digital screen.

Resolution could be higher if e2files' max size was higher. Well, I could split it to more files, but then I would have to wait 10 seconds between each uploading, so it would take ages to load the image. With one file it's fast (takes about 15 seconds).
### Codes you will need
Please note, that PHP script needs the .htaccess file with RewriteRule to work properly.
- **E2**
- **PHP**
- **.htaccess**
- **LUA** (goes to **lua/autorun/client/**, I don't really know LUA, stickied this script from some tutorials and wiki)
