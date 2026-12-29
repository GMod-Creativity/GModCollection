# Expression 2 - [E2] Botwars!

## Details

### Author

- Author: Donkie
- Aliases: Donkasaurus
- Steam Profile: https://steamcommunity.com/profiles/76561197993138946
- YouTube: https://www.youtube.com/@dannnneman

### Publication Info

- Title: [E2] Botwars!
- Date (dd-mm-yyyy): 04-06-2011
- Source: https://web.archive.org/web/20110607183213/http://www.wiremod.com:80/forum/finished-contraptions/26109-e2-botwars.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Two tanks fight each other, and you write the program that controls yours. You can't steer during the fight. This is version 0.9, a beta.

### Instructions

1. Put your program in `garrysmod/data/e2files/botwars`. `shoot.txt` is an example from the author, and the chip loads that name first. Change `Script = "shoot"` in the code to use another one.
2. Spawn the chips of both players
3. Wire `WLIn` of each chip to the wirelink of the other chip, and reset both

### Language

- `f_forward` and `f_backward`: drive
- `f_baseleft`, `f_baseright`, `f_towerleft` and `f_towerright`: turn the body or the tower
- `f_shoot`: shoot, once every 5 seconds
- `f_sleep <milliseconds>` and `f_print <text>`
- `EnemyDir` and `EnemyDirTower`: direction to the enemy
- `SelfHP` and `EnemyHP`: health in percent

A hit in the back does more damage than a hit in the front.
