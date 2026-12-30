# Expression 2 - ACF Multi-Turret Controller

## Details

### Author

- Author: Sypress

### Publication Info

- Title: ACF Multi-Turret Controller
- Date (dd-mm-yyyy): 09-03-2013
- Source: https://web.archive.org/web/20150304052538/http://www.wiremod.com/forum/finished-contraptions/31534-acf-multi-turret-controller.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: How to use it:
>
> 1. Weld a turret controller to each turret and wire it to `Axis`, `Ammo` and the `Gun`
> 2. Wire `Turret1` to `Turret4` of the target finder to the wirelinks of the turret controllers
>
> It only shoots at NPCs, up to 24000 units away. The turret controller loads another file, `physfunc`, with `#include`. That file is not in the post, so the turrets most likely do not work without it.

I ended up becoming tired of trying to chase down aircraft with a manually-controlled turret, so I wrote up an E2 to control an army of them instead.

Four turrets can be controlled from a single targeting chip, and each can actively swap between targets as they change distances. Some of the code, such as the target-lead is a little broken or flat out doesn't work but the prior versions could run several turrets on the same output. I switched to wirelinking for ease-of-deployment as it saves running back and forth.

Video will be posted up sometime tomorrow, and all of my screenshots are terrible. :c

### Target-Finder E2

File: `target-finder.txt`

### TurretController E2

File: `turret-controller.txt`

After the video finishes rendering, I'll upload a bit of it to YouTube, but for now, enjoy the inner workings.
