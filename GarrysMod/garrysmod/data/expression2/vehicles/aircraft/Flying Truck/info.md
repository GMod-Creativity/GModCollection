# Expression 2 - Flying Truck

## Details

### Author

- Author: Bernie

### Publication Info

- Title: Flying Truck
- Source: https://web.archive.org/web/20110128203718/http://www.wiremod.com:80/forum/finished-contraptions/24550-flying-truck.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

A truck that flies like a wobbly helicopter, with thrusters. The dupe is lost, but the author explained how to build it.

### How to build it

1. Use `cargocontainer01b.mdl` as the container, with a weight of 5000. Put the chip on it.
2. Attach a cabin to the front with an axis, with a weight of about 1000
3. Place three thrusters that push down, one at the front and two at the back. Wire them to `ThrF`, `ThrL` and `ThrR`.
4. Place a thruster that pushes sideways and works in both directions. Wire it to `ThrY`.
5. Place a thruster that pushes back and down for extra speed. Wire it to `ThrB`.
6. Place two hydraulics between the cabin and the container. Wire them to `Hyd`.
7. Wire the number keys `2`, `4`, `6`, `8`, `+` and `-` to the inputs

If the truck flies too high or too low when it starts, change `Elev = 10000` in the code.

### Controls

- `8` and `2`: forward and back
- `4` and `6`: turn
- `+` and `-`: up and down
