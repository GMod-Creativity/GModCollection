# Expression 2 - Personal Floating Gun

## Details

### Author

- Author: Paper Clip
- Aliases: glmcd, glmcdona21, glmcdona
- Steam Profile: https://steamcommunity.com/profiles/76561197990877852
- YouTube: https://www.youtube.com/@glmcdona21

### Publication Info

- Title: Personal Floating Gun
- Date (dd-mm-yyyy): 03-02-2009
- Source: https://web.archive.org/web/20100706075106/http://www.wiremod.com/forum/finished-contraptions/8204-personal-floating-gun.html
- Source: https://www.youtube.com/watch?v=dxkJapRtN0s
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupe is lost. The author's text is about `big-gun.txt`. The second version, `big-gun-2.txt`, flies with its own force, so it does not need vector thrusters or a gravity controller.

### Inspiration from Neonvyper

Thanks to Neonvyper and his [personal healing and assistance drone](https://web.archive.org/web/2012/http://www.wiremod.com/forum/contraptions-saves/7377-p-h-d-personal-healing-assistance-drone.html) for the inspiration for this project.

### Description

This is a big gun that floats right in front of you and aims where you aim. It is built using E2, vector thrusters, and a gravity controller. It has two stargate staff weapons mounted to the front. To fire, just crouch.

### Required Addons

- LS3
- Stargate
- Gravity Controller
- Phoenix Storms

### Expression Code

I know this could be made simpler, but I think I did a good job performance wise. Here is a quick summary of what the variables are:

**Inputs**

- Enable: The enable button on the front.
- EntId: The entity output from the ranger, used to load the entity id of the person who pressed the button.
- Plus: Plus numpad, makes it orbit you at a further distance.
- Minus: Minus numpad, makes it orbit you at a closer distance.

**Outputs**

- Fire1,Fire2: The fire signal to the stargate staff weapons
- MulL,MulT,MulR,MulB: Multiplier for vector thrusters on the left, top, right and bottom.
- L,T,R,B: Vector direction for vector thrusters on the left, top, right and bottom.
- H_en: Enable for health radiator.
- H_rad: Radius for health radiator.
- H_mag: Magnitude for health radiator.

**Persists**

- HovDist: The distance from you at which to hover.
- OwnerLoaded: Whether the entity of the person who pressed the button is loaded yet.
- This: The expression entity.
- Owner: The owner person entity.
- LstBear,LstElev,LstRoll,LstPos: The last value. This is used to calculate the delta used in dampening the thrust outputs.

### Video

[YouTube - Garrys Mod - Personal Floating Gun](https://www.youtube.com/watch?v=dxkJapRtN0s)
