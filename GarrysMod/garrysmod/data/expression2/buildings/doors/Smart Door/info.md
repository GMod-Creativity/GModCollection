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

> GModCollection Comment: Wire `OpenDoor` to your door, and `Open` to a button if you want one.

I consider myself an amateur E2 coder, and still constantly learn things about it, so if you have any ideas/suggestions/bug reports, make sure you tell me!

I got sick of seeing Smart Door chips that used stupidly large amounts of ops (I saw one that was using 580 ops!), so I decided to make my own, with a much larger feature set.

### Commands

Parameters with `[brackets]` around them are optional.  
Parameters with `<less than and greater than symbols>` around them are required.

- `!add [DoorID] <Player>` - Adds a player to the whitelist of the specified Smart Door ID, or if no ID is specified, to all of them
- `!delete [DoorID] <Player>` (Aliases: `!remove`, `!rem`, `!rm`, `!del`) - Removes a player from the whitelist of the specified Smart Door ID, or if no ID is specified, from all of them
- `!toggle [DoorID]` (Alias: `!t`) - Toggles open/close for the Smart Door with the specified ID, or all of them if the ID is not specified
- `!open [DoorID]` (Alias: `!o`) - Opens the Smart Door with the specified ID, or all of them if the ID is not specified
- `!close [DoorID]` (Alias: `!c`) - Closes the Smart Door with the specified ID, or all of them if the ID is not specified
- `!range <DoorID> <1 or 2>` (Alias: `!corner`) - Sets the first or second bounding corner for the trigger range of the Smart Door with the specified ID to your current aim position
- `!update [DoorID]` (Alias: `!u`) - Updates the trigger range for the Smart Door with the specified ID, or all of them if the ID is not specified - needs to be used whenever you move the E2 chip around
- `!holos [DoorID]` (Alias: `!h`) - Displays the trigger range corners as holograms for the Smart Door with the specified ID, or all of them if the ID is not specified

Enjoy!
