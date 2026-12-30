# Expression 2 - Kino Spheres - Remote exploration probes

## Details

### Author

- Author: cooldudetb

### Publication Info

- Title: Kino Spheres - Remote exploration probes
- Date (dd-mm-yyyy): 25-10-2009
- Source: https://web.archive.org/web/20100501141357/http://www.wiremod.com:80/forum/finished-contraptions/15448-kino-spheres-remote-exploration-probes.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupe and the E2 extension from the post are lost, only the code was saved. You can use the kino without that extension if you delete the line with `createWire()`.
>
> - Wire the keys, `EyePos` and `Active` to an advanced pod controller. `LMB` and `RMB` are the left and right mouse button, and `Next` and `Back` are the mouse wheel
> - Wire `CamPos` and `CamAng` to a cam controller
> - While you control a kino, you can also turn it by moving the mouse

Kino spheres are small remote controlled exploration probes from the TV show "Stargate Universe" built to be sent through a Stargate to explore planets and return various readings.  
My Gmod equivalent of these small probes has many more features than the ones from the show, including the ability to cloak, dial Stargates and make random zombie noises.

Incredibly useful in many situations, A Kino is simply a PHX 025x025x025 sphere. These are then brought to life by the controller chair.

Kinos have 3 modes: Cloak, Dial Gate, Taunt  
Cloak will toggle the current Kino's Cloaking. Dial gate will dial the gate the Kino is looking at to a predefined address. Taunt will make random zombie noises.

The Controller can control as many Kinos as it wants, switching between them with the mouse wheel. Too many kinos will cause the E2 to go over its tick quota, however.

Kinos have special modes called formations. The current 3 are Follow, DirectReturn and Return. Follow will cause all the kinos to form a line, following the currently controlled kino. DirectReturn will cause all Kinos to fly directly back to the controller. Return will cause the currently controlled kino to retrace its path back to the controller.

Kinos can change colour.

The Kino Controller E2 has exactly 300 lines of code, and in single player can control about 5 kinos before exceeding its tick quota.

### Controls

WASD Space Alt > Move  
Shift > Increase movement speed  
LMB > Activate mode  
RMB > Change mode  
Mouse Wheel > change Kino  
F > Reset Kino  
R > Change view

### Chat Commands

!colour R G B  
!formation follow/directreturn/return

**You need JeremyDeath's E2 extension for this to work! Or comment out/delete the line with createWire() on it.**
