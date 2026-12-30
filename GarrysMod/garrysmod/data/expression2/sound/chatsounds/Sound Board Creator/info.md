# Expression 2 - [E2 Release] Sound Board Creator

## Details

### Author

- Author: Jasongamer1

### Publication Info

- Title: [E2 Release] Sound Board Creator
- Date (dd-mm-yyyy): 26-05-2010
- Source: https://web.archive.org/web/20100629143630/http://www.wiremod.com:80/forum/finished-contraptions/20293-e2-release-sound-board-creator.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: **Commands**
>
> - `/new <name>`: make a new file
> - `/load <name>` and `/save`: load or save a file
> - `/list`: show your files
> - `/add <word> <path>`: add a sound
> - `/del <word>`: remove a sound
> - `/path <word>`: show the path of a sound
> - `/soundlist`: show all words
> - `/help`: show all commands
>
> The e2files of the author were not saved.

I have been working on this particular e2 for a few weeks now, and now I'd like to present an e2 that will create chat-based sound boards, whereupon you may edit, add, load, save, and play with sounds played upon particular 'sound commands'.

This e2 uses a system of string commands, external e2 files, and one sound table. Sound commands are what you would say in chat to trigger the playing of a sound.

### Functions

- creates, loads, lists text files.
- uses encoded data from those text files to create a table of sound commands, and sound paths.
- allows the owner to edit the table directly through chat
- parents holograms upon each player (except the owner) to play the sound based upon the sound command that player gives
- plays the owner's sound commands off him/herself and his mouth may move to some.
- places any text files in the `garrysmod\data\e2files` folder.
- allows pitch modulation through chat. Example: `bonk%50` would play that sound half as fast. The default would be 100, and will be 100 if no pitch is specified.
- allows multiple sound paths for one sound command, and one sound command would play any random sound path from that particular sound command.

Remember you can type `/help` to display the instructions for the e2.
