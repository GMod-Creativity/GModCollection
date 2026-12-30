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

> GModCollection Comment: The text below is the explanation of the author from the code.
>
> The gun turns with the tank and only shoots when it can reach the place you look at. Wire `Active` to the active output of your pod controller. You can use it from a seat and from far away at the same time: when someone sits down, they take over the turret.
>
> You can change `Depression`, `Elevation`, `Yaw`, `Rotationspeed` and `OverrideFire` in the code.

Yep. It works now.  
This turret chip is provided courtesy of RedReaper and the server "Fast Red Snail".

To use it as a remote turret chip, wire Aimpos to the aim point of your primary turret chip, and remoteturretfire to the key to fire this turret.

To use as a regular turret chip, wire camcontroller if you have one (you don't need cam!), seat to a seat, and Seatdriverfire to the key to fire the gun.

On both, wire gun to your gun and wire the gun's fire to the chip's fire.

You can ignore "activated" and "self"
