# Expression 2 - Chat Multi Function Image Loader

## Details

### Author

- Author: ben1066

### Publication Info

- Title: Chat Multi Function Image Loader
- Date (dd-mm-yyyy): 24-06-2010
- Source: https://web.archive.org/web/20100630183647/http://www.wiremod.com/forum/finished-contraptions/20979-chat-multi-function-image-loader.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Shows pictures from the internet on a digital screen.

### Commands

- `!get <url>`: load a picture
- `!place <location> <zoom>`: load a map from Google Maps
- `!search <query> <number>`: search for a picture with Yahoo
- `!print`: show the picture on the screen

Put the PHP file on your own web server and change `PHPUrl` in the E2 code. Wire `Scr` to the wirelink of the screen. The search needs an app ID of Yahoo. The services of Google and Yahoo have changed since then, so they may not work anymore.

Released under the [GNU GPL 3 license](http://www.gnu.org/licenses/gpl-3.0.txt).

![image1](./image1.jpg)
