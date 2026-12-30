# Expression 2 - RenderX Rendering Test: Pong

## Details

### Author

- Author: DAIT

### Publication Info

- Title: RenderX Rendering Test: Pong
- Date (dd-mm-yyyy): 22-12-2010
- Source: https://web.archive.org/web/20101225223248/http://www.wiremod.com/forum/finished-contraptions/24033-renderx-rendering-test-pong.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `EGP` to the wirelink of the screen and `Pod` to the wirelink of a pod controller. You move by looking around. The engine has the commands `/add`, `/clear` and `/undo`. The pictures of the author are lost.
>
> About the files:
>
> - `pong.txt`: the Pong test
> - `renderx.txt`: the raw rendering engine

THIS WILL ONLY WORK WITH wire_egp_max_umsg_per_sec 10000  
(It doesn't actually use that many per second, but it's above the default maximum, so it's not like it'll be run on Multiplayer servers.)

Tried to learn GPU, went way over my head, so instead I learnt EGP and used it to create a 3D rendering system, it's pretty basic right now because I can't figure out how to order the polygons by distance. :s

Included are two codes, the raw rendering engine, and the Pong test, if you want to use it for anything, I highly suggest ignoring the Pong E2 because it uses a lot of code that works around the Pong game.
### The raw engine
Anything outside of the mass comment white space can be deleted, the syntax in creating a 3D face is as following:
```plaintext
Array=array(vec(1,1,1),vec(1,1,-1),vec(1,-1,-1),vec(1,-1,1))
Render[1,string]=glonEncode(Array)
Array=array(vec(-1,1,1),vec(-1,1,-1),vec(-1,-1,-1),vec(-1,-1,1))
Render[2,string]=glonEncode(Array)
Set:pushString(glonEncode(Render))
```

Granted, there's a billion better ways to do it, but this was the easiest thing to implement when I was creating the whole thing.

Any help with optimisation would be greatly appreciated.
