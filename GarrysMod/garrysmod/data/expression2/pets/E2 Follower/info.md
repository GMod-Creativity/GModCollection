# Expression 2 - A simple E2 follower

## Details

### Author

- Author: N00bDud3
- Aliases: fireeater67

### Publication Info

- Title: A simple E2 follower
- Date (dd-mm-yyyy): 14-07-2009
- Source: https://web.archive.org/web/20150830050350/http://www.wiremod.com/forum/finished-contraptions/12113-simple-e2-follower.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

A small plate that follows you and does what you say in the chat. It can also have a light, a turret and grabbers.

### Instructions

1. Place the chip on a small PHX plate, with a light, a wire turret and grabbers on it
2. Wire `RGB` of the light to `L1`
3. Wire `Fire` of the turret to `Turret`
4. Wire `Grab` and `Strength` of the grabbers to `Grab` and `Strength`

### Commands

- `/start` and `/stop`: start or stop following
- `/me` and `/orbit`: float above you or fly around you
- `/cross` and `/crossorbit`: follow where you look, or fly around it
- `/target <name>`: follow a player
- `/ent`: follow the prop you look at
- `/h <number>`: change the height
- `/grab` and `/drop`: hold or drop a prop, after `/ent`
- `/turret`: shoot for a moment
- `/lighton` and `/lightoff`: light show on or off
- `/con <command>`: run a console command. This needs `wire_expression2_concmd 1`
