# Expression 2 - [E2] Simple Multipurpose Aim E2

## Details

### Author

- Author: RedReaper
- Aliases: Red Reaper, redreaper2020
- YouTube: https://www.youtube.com/@redreaper-xe6so

### Publication Info

- Title: [E2] Simple Multipurpose Aim E2
- Date (dd-mm-yyyy): 09-04-2015
- Source: https://web.archive.org/web/20150419052926/http://www.wiremod.com/forum/finished-contraptions/34281-e2-simple-multipurpose-aim-e2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

A simple chip to aim a turret, from a seat or from far away with the aim of another turret. The gun turns with the tank and only shoots when it can reach the place you look at.

### Instructions

1. Wire `Active` to the active output of your pod controller
2. Wire `Gun` to your gun, and the fire input of the gun to `Fire`
3. From a seat: wire `Seat` to the seat, `SeatDriverFire` to your fire key and `CamController` to a cam controller if you have one
4. From far away: wire `Aimpos` to the aim position of your main turret and `RemoteTurretFire` to your fire key

You can do both. When someone sits down, they take over the turret.

You can change `Depression`, `Elevation`, `Yaw`, `Rotationspeed` and `OverrideFire` in the code.
