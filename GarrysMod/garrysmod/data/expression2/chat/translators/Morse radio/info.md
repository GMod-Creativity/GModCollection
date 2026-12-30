# Expression 2 - [E2] Morse radio.

## Details

### Author

- Author: akrasuski1
- Steam Profile: https://steamcommunity.com/profiles/76561197992553403

### Publication Info

- Title: [E2] Morse radio.
- Date (dd-mm-yyyy): 15-07-2012
- Source: https://web.archive.org/web/20130211101707/http://www.wiremod.com:80/forum/finished-contraptions/30156-e2-morse-radio.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Put `morse.txt` and `morsedecode.txt` in the folder `expression2/include`, because the other chips use them.
>
> - `morse-radio.txt`: the newest version. `!radio <text>` sends a text, `!receive` listens to other radios and `!off` stops
> - `morse-radio-v1.txt`: the first version, which can only send. The author wrote it for an older `morse.txt`
> - `morsedecode.txt`: the decoder, made by maciejk1

This E2 makes Morse signal from given text. You can also type `!radio text` in chat to change text after spawning E2.

If you wonder why I made it in two separate files: maybe in future I'll want to make another Morse-related device (or just change the way it shows signal (light?)), then I wouldn't have to copy all characters and their codes to the new E2 - just one include line.

Feel free to say what I should add or change.
