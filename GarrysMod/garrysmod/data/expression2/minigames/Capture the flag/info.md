# Expression 2 - Capture the flag!

## Details

### Author

- Author: cheezychicken

### Publication Info

- Title: Capture the flag!
- Date (dd-mm-yyyy): 10-05-2011
- Source: https://web.archive.org/web/20110512023503/http://www.wiremod.com:80/forum/finished-contraptions/25844-capture-flag.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The admin commands are for the owner. The part "Help guide" is from the code of the author. The picture of the author is lost.

Been working on this for a while, and it's finally done!

I give you: Capture the flag for E2!

It includes:

- A CTF game! (duh)
- A non-PvP CTF game! (Tagmode)
- Anticheat (Anti-noclip and anti-vehicle)
- Scoreboard

All commands are written in the E2 help, but they are fairly simple anyway.

I'm still not the greatest at E2, so anyone who can get my code under 1000 ops gets... uuh... a warm sense due to kindness?

Plonk the chip down and hook it up to an EGP and reload it (click the chip again). You now have a fancy scoreboard which can hold up to [INSERT NUMBER] players!

Now, I haven't been able to test too much since I could only seem to get one or two people at a time to play, so apologies for any bugs. Just post 'em here and I'll try and fix them.

### Help guide

A CTF game made by cheezychicken. All commands available are listed here.

**ADMIN COMMANDS: use !ctf admin [COMMAND]**

- `set redbase` Sets the redbase position to your aimpos. Can be set multiple times.
- `set bluebase` As with redbase, but, oddly enough, for the blue base!
- `set maxplayers [NUMBER]` Sets the max players to NUMBER. I haven't tested how far the scoreboard goes up to, so have fun!
- `set tag [ON/1/OFF/0]` Turns tagmode on or off. It's best to have it off if PvP is enabled. Keep it on if PvP is off. Tagmode means all players have to do is touch the flag carrier of the opposing team to return it to the base. All death functions still work, however.
- `set disallownoclip [0/1/2]` At 0 there is no punishment for people going into noclip. At 1 it gives a verbal warning, do with them as you wish! At 2 it autokicks. No second chances!
- `set disallowvehicles [0/1/2]` At 0 there is no punishment for people going into vehicles. At 1 it gives a verbal warning, do with them as you wish! At 2 it autokicks. No second chances!
- `kick [NAME]` Exactly what it says on the tin. Give it a partial name and poof, he's out of there! (There is no Ban functionality yet. If people say it's needed I'll add it)
- `resetscores` Again, just resets the scores to 0. Helpful if you want to start a new game with the same teams

**PLAYER COMMANDS: use !ctf [COMMAND]**

- `join` Joins the game on whichever side has the least players. Or red...
- `leave/exit/quit` Exits the game.
