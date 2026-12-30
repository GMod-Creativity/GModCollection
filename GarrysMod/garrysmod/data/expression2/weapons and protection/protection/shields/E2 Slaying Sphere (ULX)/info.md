# Expression 2 - E2 Slaying Sphere (ULX)

## Details

### Author

- Author: Aaron113

### Publication Info

- Title: E2 Slaying Sphere (ULX)
- Date (dd-mm-yyyy): 04-07-2010
- Source: https://web.archive.org/web/20100709174710/http://www.wiremod.com/forum/finished-contraptions/21187-e2-slaying-sphere-ulx.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: All commands:
>
> - `!help`: show all commands
> - `!add <name>` and `!remove <name>`: add or remove a player who may come in
> - `!immune`: show these players
> - `!hide` and `!show`: hide or show the chip
> - `!reset`: restart the ball, `!resetall` also clears the list
> - `!destruct`: remove the ball

I made this sphere a while back and use it quite a lot. It seems to be quite popular on my server and wanted to release it before someone stole it. It is basically just a holo sphere that slays people near or inside it. So you can keep people away from your contraptions while building.

### Requirements

- ULX
- Wiremod
- The ability to slay in ULX

### Features

- The ability to cloak and uncloak the E2.
- The ability to add and remove people from immunity.
- Global variables so you don't have to add people every time you spawn it. (Unless map change/restart)
- Checks if your team is higher or lower than the target's team. For most servers you can't slay people above your rank.
- The E2 checks if you're in the server, if not it auto removes itself.
- Runs on less than 100 ops. (May try to optimize it more)
- Ability to reset the sphere.
- Ability to reset the sphere and all global variables.
- PROTECTS FROM CAMERA SPIES
- Only says it was made by me on first spawn.
- If you have the command, it unragdolls the person before they enter the sphere. I found out that ragdolling yourself is a way to avoid a slay.

Type `!help` to see a basic list of commands printed in chat.

**ATTENTION**  
This holo sphere is designed with a scale of 100, default size for servers is 50. Distance may be off.

### Changelog v1.1

```plaintext
[7/6/2010]
Fixed:	Remove command
Added:	Configuration
Added:	More credit
Fixed:	Spelled visible, visable
Fixed:	A mistake that causes the E2 to not be able to find the players distance correctly.
Added:	Allows people who are Immune to spawn cameras.
Fixed:	Spelled Immune, Imune.
Removed:	Some unneeded stuff.
	Optimized some of the commands
```
