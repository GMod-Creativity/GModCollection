# Expression 2 - [E2] The Holo Mini Ship!

## Details

### Author

- Author: MetamistxD
- Aliases: Metamist

### Publication Info

- Title: [E2] The Holo Mini Ship!
- Date (dd-mm-yyyy): 27-09-2010
- Source: https://web.archive.org/web/20101019031058/http://www.wiremod.com:80/forum/finished-contraptions/22840-e2-holo-mini-ship.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: There are two versions: `mini-ship.txt` hovers above the ground and `mini-ship-3d.txt` (3D Movement) can fly everywhere.
>
> - Mouse: turn
> - `W`, `A`, `S`, `D`: move, with `Shift` faster
> - `Space`: go up (only in the 3D version)
>
> The pictures of the author are lost, and the dupe was not saved.

This is my MiniShip made on SAS Server.

I'm still learning e2 and I finally got the rangers working.

EDIT: I now changed the engine material so it doesn't require SBEP to see, it now uses "models/alyx/emptool_glow"

### Instructions

1. Spawn the E2 on the ground (flat)
2. Spawn a vehicle
3. Spawn an ADV. Pod Controller (APC) and link it to the vehicle by right-clicking
4. Spawn a Cam Controller and link that as well
5. Spawn an Entity Marker and link that to the vehicle

Now for the Wiring:

6. Wire Pod [WIRELINK] to the APC
7. Wire Activate from the cam controller to Active on the APC
8. Wire Angle [ANGLE] and Position [VECTOR] from the Cam Controller to the E2
9. Wire Seat [ENTITY] from the e2 to the Entity Marker
10. Reupload the e2 to make the cam controller work
11. Have fun!

### Requirements

- Wire
- Gmod
- A brain
