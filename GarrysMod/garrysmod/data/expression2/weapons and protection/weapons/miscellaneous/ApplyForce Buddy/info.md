# Expression 2 - xTarifx's ApplyForce Buddy

## Details

### Author

- Author: xTarifx
- Steam Profile: https://steamcommunity.com/profiles/76561198004019259

### Publication Info

- Title: xTarifx's ApplyForce Buddy
- Date (dd-mm-yyyy): 08-01-2010
- Source: https://web.archive.org/web/20100714100707/http://www.wiremod.com/forum/finished-contraptions/17189-xtarifxs-applyforce-buddy.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Oh Hai.

Yeh, well I am still pretty new to the whole E2 and started learning applyForce yesterday. From a lot of help from Whosdr I finally managed to get a complete version a couple of minutes ago.

### Commands

```plaintext
-follow             - Make it hover above you
-float              - Make it stay at its current position
-height NUMBER      - Sets height. Can only be used with -float
-cursor             - Make it follow your cursor
-target NAME        - Make it hover over (name)
-kill NAME          - Make it kill (name) and come back
-mass MASS          - Sets the mass, duh...
-trail on           - Sets a trail of the color of the entity
-trail off          - Well yeh...
-shield RANGE       - Sets a range for the entity to kill those that approach in it
-shield in sphere   - Forms a fixed sphere that if someone enters, byebye
-shield off         - Kind of obvious
-color XXX XXX XXX  - Sets the color of the entity
-materialdebug      - Sets the usual debug white material
-material PATH      - Sets the material to the path chosen
-reset              - Resets the color and material to normal
-help               - Bring these commands up again
```

### Simple Instructions

Spawn it, unfreeze it and make sure it doesn't kill you on the way above your head. Then type `-help` for a list of available commands (basically the ones above).

Helpful criticism would be good. I know the code is a bit messy and hard to read.

EDIT: Just tested this out, and adding onto line 23 `entity():isWeldedTo()` and then removing the `@model` it is actually still very stable. So slap that on a prop and it will work well. YOU WILL PREFER IT AS AN E2 ON ITS OWN THOUGH.

EDIT2: Changed code to make it faster at detecting and movement and also the `-trail on` turns the color of the E2 that you set it to.

### Credits

Thanks a lot to:

- Whosdr for giving me huge help on nearly everything.
- Sitting bear for helping with the -float option.
- Bakura for helping me with the stabilization of it
- Bob (Energy) for helping me test it and telling me why my holosphere would not work. Was kind of obvious, should have seen it xD

![image1](./image1.jpg)

![image2](./image2.jpg)

![image3](./image3.jpg)
