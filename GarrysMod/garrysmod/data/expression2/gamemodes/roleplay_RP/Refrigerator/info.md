# Expression 2 - [E2] Refrigerator (DarkRP food dispenser)

## Details

### Author

- Author: profile_name

### Publication Info

- Title: [E2] Refrigerator (DarkRP food dispenser)
- Date (dd-mm-yyyy): 01-09-2013
- Source: https://web.archive.org/web/20131126140501/http://www.wiremod.com/forum/finished-contraptions/32184-e2-refrigerator-darkrp-food-dispenser.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It needs the tracing extension and the DarkRP functions for E2. The video of the author is private now.

Finally finished it. So, this is a food dispenser of sorts, that I made on TylerB's "RP" server. It's also my first project involving the lovely tracing system extension for Expression 2.

So, first of all it checks if the player is the appropriate "Cook" job. If not, it self-destructs and sends a message to the owner, otherwise it goes on as normal.

It finds the closest player and stops searching once it has a target, preventing anyone else from using the fridge until that specific player walks away. The selected player is marked by a spinning melon above their head. The fridge opens up and after that, it checks if the player is aiming at any of the holos, using a raytrace and a bunch of tsShapes, and returns a payment request upon pressing E. If the player accepts, the specific food is spawned.

I can't do anything about the entities spawning inside the E2 though. As they're owned by the map, I can't manipulate them. Made to work on Tyler's server so it probably won't work elsewhere.

Thanks for viewing.
