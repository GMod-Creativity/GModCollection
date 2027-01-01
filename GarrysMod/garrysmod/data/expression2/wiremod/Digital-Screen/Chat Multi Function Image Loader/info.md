# Expression 2 - Chat Multi Function Image Loader

## Details

### Author

- Author: ben1066
- Aliases: dlb1, dlb1[ADARI]

### Publication Info

- Title: Chat Multi Function Image Loader
- Date (dd-mm-yyyy): 24-06-2010
- Source: https://web.archive.org/web/20100630183647/http://www.wiremod.com/forum/finished-contraptions/20979-chat-multi-function-image-loader.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Put the PHP file on your own web server and change `PHPUrl` in the E2 code. Wire `Scr` to the wirelink of the screen. When it says that the picture is loaded, say `!print` to show it. The services of Google and Yahoo have changed since then, so they may not work anymore.

So I here present my Multi Function Chat Image Loader.

This comes in two parts, the e2 and the php. This is because to decode the image into the rgb value it would be rather difficult in e2 while in php it is really easy with two nested loops and the built in functions. It is also because of the way this project started, when the HTTP functions didn't exist.

- `image-loader.txt`: the e2
- `imagegen.php`: the php

I am releasing this under the GNU GPL 3 License as stated in the e2 and php code. The full license can be found [here](http://www.gnu.org/licenses/gpl-3.0.txt).

By default the screen runs at a resolution of 256*256 and prints at 20 pixels per tick. This can be changed by editing the Res variable and the for loop in the e2.

This e2 REQUIRES cooldudetb's http functions, without them it's useless!

To use the !search function you need a yahoo appid which you can get from Yahoo! Developer Network Home, otherwise that function will not work. Google Maps doesn't require a key.

### It can take three chat inputs

- `!get [url]` just fetches the url, nothing special.
- `!place [location] [zoom]` uses the google maps api to get the image.
- `!search [query] [result # (0+)]` uses the yahoo images api to get the image.

### Credits

I'd like to say thanks to the following people:

- VVoMan_PL - Original Idea
- zoombaah - Helping way back with offset colours and recently with fixing tick issues
- fizyk - PHP help
- Doridian - PHP help
- Wiremod Team - Without you I couldn't have made this
- cooldudetb - HTTP functions made this a lot faster
- Unsmart - Without his server I doubt I would have made this
- And anyone who helped me test it!

Questions, suggestions and comments below, thank you!

![image1](./image1.jpg)
