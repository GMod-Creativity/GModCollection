# Expression 2 - exoskeleton / mechsuit

## Details

### Author

- Author: STALKER
- Aliases: Danger_Calzone_, CleverCabbage, Stalker260
- Steam Profile: http://steamcommunity.com/profiles/76561197998945516
- YouTube: https://www.youtube.com/@stalker2602
- Pastebin: https://pastebin.com/u/Stalker260

### Publication Info

- Title: GMOD: exoskeleton / mechsuit
- Date (dd-mm-yyyy): 01-01-2014
- Source: https://www.youtube.com/watch?v=HIF55g4cmRw
- Source Accessed (dd-mm-yyyy): 18-08-2026

### GMod Collection Comment

- GModCollection Comment: Change the SteamID on line 19 to your own before you use this chip, otherwise it removes itself.

## Description

![image1](./image1.jpg)

My first (proper) attempt at a mech e2. Features flight, strafing and weaponry-control. The e2 can be used with a body consisting of normal props, but it also features a holographic skeleton which allows for a fully holographic body. The e2 runs at a maximum of approximately 620-ish ops, and is very easy on servers due to the lack of constraints and complicated applyforce / applytorque.

### How it works

#### Feet

The feet are two small invisible props that spawn frozen, and the mech cannot walk while they are frozen. Unfreeze both feet, and the chip if it is frozen too, with the physics gun: grab them and let go.

#### Walking

The body floats above the middle of the two feet. While you hold a movement key, the feet step to a new spot on the ground, and the hologram legs follow them.

- W and S: walk, hold A or D while walking to turn
- Shift with A or D: walk sideways
- Space: fly, use W and S to go forward and back

#### Guns

1. Place a seat first, then the chip close to it. The chip takes the closest seat.
2. Place two Wire turrets near the mech (within 500 units).
3. Stay out of the seat and press Alt (the walk key). Wait for the message `Found: ... [1]`, then press Alt again for `[2]`.
4. Use the wiring tool to connect the `Fire` input of each turret to the `Fire1` output of the chip. The turrets are invisible now, so aim at the guns on the arms.
5. Get in the seat and hold the left mouse button to shoot.

#### Aiming

The aiming part is missing: it is not in the code and not shown in the video. The guns stay fixed on the arms and shoot straight ahead.
