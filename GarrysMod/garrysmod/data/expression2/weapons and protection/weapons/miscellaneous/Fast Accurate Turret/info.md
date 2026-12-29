# Expression 2 - my fast accurated turret(assist or npc killer)

## Details

### Author

- Author: MPAP

### Publication Info

- Title: my fast accurated turret(assist or npc killer)
- Date (dd-mm-yyyy): 22-08-2009
- Source: https://web.archive.org/web/20150110033935/http://www.wiremod.com/forum/finished-contraptions/13465-my-fast-accurated-turret-assist-npc-killer.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

A turret that floats above your head or above a GPS and shoots at NPCs, or shoots where you aim. The author warns that it flies away to the middle of the map when you say something else in the chat.

### How to use

1. Type `wire_expression2_model models/props_phx/construct/metal_plate1.mdl` in the console before you place the chip
2. Place a wire turret and a ranger with `Output Position` on the front of the plate
3. Wire `RX`, `RY` and `RZ` to `Pos X`, `Pos Y` and `Pos Z` of the ranger
4. Wire `Fire` of the turret to `Fire` of the chip
5. Change the weight of the ranger and the turret to `0.001`
6. For the GPS commands, wire `GPS` to the position of a GPS

### Chat commands

- `!turret me` and `!turret gps`: float above you or the GPS and shoot every NPC
- `!assist me` and `!assist gps`: float above you or the GPS and shoot where you shoot
