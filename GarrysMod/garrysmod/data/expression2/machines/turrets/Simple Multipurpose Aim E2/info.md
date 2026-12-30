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

This is a **simple**, **uncomplicated** aim E2 for either directly or remotely controlled turrets. Intended for newbie use, remote turret use, or for the basis for modification later on. I tried to make it as simple and uncomplicated as possible.

### Features

- Simple holo crosshair
- Remote operation for auxiliary turrets
- No offset on aim
- Rotates with the hull (WOT/WT style aim)
- Easy setup
- Limited aim angles & speed
- Intelligent firing system

### Instructions

Instructions are included on the E2, or you can read this:

To set it up, wire Active to your pod's active or comparable. Wire gun to your gun, and wire the gun's fire to your chip's fire.

Now, if you want to use it as a regular turret chip, wire camcontroller if you have one (you don't need cam, it is purely optional), seat to your seat entity (usually off pod controller), and Seatdriverfire to the key to fire the gun (usually Mouse1 on pod controller).

However, if you want to use it as a remote turret chip, wire Aimpos to the aim point of your primary turret chip, and remoteturretfire to the key to fire this turret.

If you want it to be a remote turret when there's nobody in the seat, but when someone sits down they take over control, do both above steps. It will default to remote operation, but when someone sits down, switch to their controls.

The variables in it are simple enough to use. Depression, elevation, and yaw control the limits of the gun angles relative to the E2. Rotationspeed is self-explanatory. Overridefire is a nice variable for remote turrets; if on, this will only output fire if you are both pushing the button wired to fire AND your aim is within the limited angles of your traverse.
