# Project - Wired Worms

## Details

### Author

- Author: Bull
- Steam Profile: https://steamcommunity.com/profiles/76561197970199310
- YouTube: https://www.youtube.com/@l3uII

### Edited

- Edited by: team2fed
- Edit released: 06-09-2026
- Steam Profile: https://steamcommunity.com/profiles/76561199387328180

### Publication Info

- Title: Wired Worms [Released]
- Date (dd-mm-yyyy): 04-11-2009
- Source: https://web.archive.org/web/20150508102527/http://www.wiremod.com/forum/finished-contraptions/15710-wired-worms-released.html
- Source Accessed (dd-mm-yyyy): 01-11-2026

### GMod Collection Comment

- GModCollection Comment:
  1. Needs Wiremod and Advanced Duplicator 2
  2. Make the data file first with the dupe "create data" or with wormsdatacreator.txt. The wormsdata.txt of the original version does not work with this one
  3. readme.txt explains how to install and play it

## Description

Wired Worms V1.2 by Bull, fixed by team2fed.

### What changed

- the old global variable functions (`gSetStr`, `gGetStr`) are replaced with `gTable`
- the worm data is saved with `vonEncode` instead of `glonEncode`, so the data file has to be made again
- the client chip keeps trying to load the data file until it is there
- choosing a weapon with the numpad or keyboard is rewritten
- the launch force of a weapon now comes from the weapon data, and is reset between rounds
- a new round always starts by itself after the last one
- the inputs to respawn the pickups (`BarrelReset` and `HealthReset`) are removed from the master chip
- the dupes are saved again with Advanced Duplicator 2, the three maps are the same as in the original
- the exploding barrel, landmine, jump pad and teleporter chips are also added as separate files
