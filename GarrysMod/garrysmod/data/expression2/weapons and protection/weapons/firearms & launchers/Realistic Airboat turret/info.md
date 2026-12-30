# Expression 2 - "Realistic" Airboat turret modification.

## Details

### Author

- Author: Blob 92

### Publication Info

- Title: "Realistic" Airboat turret modification.
- Date (dd-mm-yyyy): 20-07-2010
- Source: https://web.archive.org/web/20100721181147/http://www.wiremod.com/forum/finished-contraptions/21524-realistic-airboat-turret-modification.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Say `!kill` to remove it. The pictures of the author are lost.

### General Information

Lately I've been wondering about making the original turrets for the HL2 vehicles and so far I've made just the airboat (Not sure how I will do the Chargeup on the Jeep's Tesla-Cannon). The actual visuals of the turrets themselves are not accurate but the principles of them are, e.g. The Airboat turret will stop firing after it's used its ammo and plays a nice sound when it's firing/stopped firing.

### Instructions for use

1. Spawn the Airboat.
2. Spawn a Turret **with the HL2 SMG model**. Set the Turret settings to whatever you like.
3. Make sure the Turret is parallel with the airboat and facing the same direction as the airboat (To get the holograms right).
4. Spawn the Expression 2 Chip ON THE AIRBOAT.
5. Wire "Fire" from the Turret to "Fire" from the Expression 2.
6. Unfreeze everything and enjoy.

### Description

This chip will modify the looks of the HL2 SMG turret to give it an extended clip and a "silencer" (which doesn't suppress the sound at all).

As you fire the "silencer" will get "hotter" showing you a colour change and stop firing all together when its ammo runs out.

It creates an ammo display on your screen and a holographic crosshair for where you are looking.

There is no need for an advanced pod controller as it uses `entity():isWeldedTo():driver():keyAttack1()`.
