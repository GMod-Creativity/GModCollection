# Expression 2 - [E2] Smart Door

## Details

### Author

- Author: Gawdl3y
- Aliases: Avalon Centrifuge
- Github: https://github.com/Gawdl3y

### Publication Info

- Title: [E2] Smart Door
- Date (dd-mm-yyyy): 08-04-2012
- Source: https://web.archive.org/web/20150815013608/http://www.wiremod.com/forum/finished-contraptions/29290-e2-smart-door.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Opens a door for you and the players on your list, and uses few ops. Every door has its own `DoorID`, so you can control more doors.

Wire `OpenDoor` to your door, and `Open` to a button if you want one.

### Commands

You can leave out the number of the door to use a command for all doors, but not with `!range`.

- `!range <door> <1 or 2>`: set the two corners of the area in front of the door to where you look
- `!add <door> <name>` and `!delete <door> <name>`: add or remove a player
- `!open <door>`, `!close <door>` and `!toggle <door>`: open or close the door
- `!holos <door>`: show the corners
- `!update <door>`: use this after you move the chip
