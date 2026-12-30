# Expression 2 - Holo madness

## Details

### Author

- Author: Unsmart

### Publication Info

- Title: Holo madness
- Date (dd-mm-yyyy): 19-09-2009
- Source: https://web.archive.org/web/20160421203114/http://www.wiremod.com:80/forum/finished-contraptions/14417-holo-madness.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupe of the helicopter and the videos are lost, so `holo-spawner.txt` (the holograms of the helicopter) and `rocket.txt` are only useful as an example.
>
> - The Holo Buddy in this file listens to `/suprise`, with one r. Hold `X` instead of `G` to move the mouth
> - `holo-toaster.txt` takes the two closest waffles (`models/waffle.mdl`)
> - `holo-toaster-plates.txt` does the same with small plates

Hello, recently I have been working a lot with the E2 holograms and this is the result:

### Holo helicopter

### Controls

- Pilot: WASD, shift up, alt down, space is airbrake, R toggles engine
- Gunner: space for crosshairs, mouse 1 fire AA guns, mouse 2 fire rockets, mouse wheel up cycles rockets (visible on front hud panel), F to lock target (smart lock settings), R to lock rockets

It is 31 props and 32 constraints, ~26 holograms, 1 turret, 4 rocket mounts. Rockets are part of dup. The heli was duped and spawned max. 4 times, so the dup. damage should be 0.

The heli must be spawned at [0,0,0] angle for the holograms to work correctly (could be fixed later with E:toWorld(A))

This heli is incredibly easy to control, the rockets are fast and powerful, auto destructing after use, or switching off if entity is null, they are wireless, triggered by signals and target is fed to it by global variables.

CREDITS TO Generic Default for the heli CHASY

### Holo Buddy

This is exactly like Maso's Bubble buddy, but remade into holograms. It has 4 expressions, another one for talking:

- Speaking in chat: opens/closes mouth for every word (string explode)
- Mic: opens mouth every 500 milliseconds (runOnKey("G"))

### Commands (expressions)

- `/evil`
- `/evil++` - I love this expression in text: >
- `/surprise` - default expression for speaking
- `/smile` - default

### Holo toaster

Yes, I noticed you guys got a thing about toasters, so I made one for you! It is a double waffle toaster made out of holograms. It grabs nearest 2 waffles, and starts to cook them, when they are cooked, it will spit them out (can be changed to frozen only). The hologram changes color 5 times during cooking, and of course, the final waffle has the final color.

And yes, important part, the E2 codes:

Bubble buddy (make sure to spawn it on ground and that its flat)

File: `holo-buddy.txt`

Toaster:

File: `holo-toaster.txt`

no holomodelAny toaster:

File: `holo-toaster-plates.txt`

all contraptions done by Unsmart

extensions used:

E:tele(V)//from prop core, only renamed  
E:freeze(N)//prop core E:propFreeze(N)  
Snuffys key extension (bubble buddy mic detection)  
holomodelAny(N,S) for helicopter and toaster, however toaster can be easily remade back to def. holo models.

Credits:  
Emperus- for being the model in my holo buddy video and others too.  
Raj - holo buddy video

Please update your helicopter with the following patch:

File: `holo-spawner.txt`

Rocket code here, please note that when placing rockets, they must be named correctly:  
from right to left: R2 R1 || L1 L2

File: `rocket.txt`
