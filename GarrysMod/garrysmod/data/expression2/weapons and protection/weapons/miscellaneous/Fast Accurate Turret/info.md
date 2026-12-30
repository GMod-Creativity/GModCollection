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

> GModCollection Comment: For the GPS commands, wire `GPS` to the position of a GPS.

Hi, this is my first contraption I upload here.

I think it's a good turret. It's chat controlled but there are unfortunately some bugs like if you write something in the chat which the turret does not support it flies to vector 0,0,0. If you know how to fix it, please do it and give me the new code.

1. First you have to type in console: `wire_expression2_model models/props_phx/construct/metal_plate1.mdl`
2. Then place a wire turret at the front of the plate.
3. Then place a ranger at the front of the plate with "output position" marked, the others don't matter.
4. Then wire "RX" from the e2 to the ranger output "Pos X"
5. Then wire "RY" from the e2 to the ranger output "Pos Y"
6. Then wire "RZ" from the e2 to the ranger output "Pos Z"
7. Then wire "Fire" of the wire turret to the e2 output "Fire"
8. Then change the weight of the ranger and the wire turret to "0.001"

You're done!

### The chat commands are

- `!turret gps` = turret hovers above the GPS and kills every NPC.
- `!turret me` = turret hovers above your head and kills every NPC.
- `!assist gps` = turret hovers above the gps and aims or fires where you're aiming or firing.
- `!assist me` = turret hovers above your head and aims or fires where you're aiming or firing.
