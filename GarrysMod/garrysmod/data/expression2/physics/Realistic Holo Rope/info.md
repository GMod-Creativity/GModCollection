# Expression 2 - [E2] Realistic Holo (Rope) Physics w/ Verlet Integration

## Details

### Author

- Author: SandvichDISH!

### Publication Info

- Title: [E2] Realistic Holo (Rope) Physics w/ Verlet Integration
- Date (dd-mm-yyyy): 06-01-2014
- Source: https://web.archive.org/web/20141011173008/http://www.wiremod.com:80/forum/finished-contraptions/32563-e2-realistic-holo-rope-physics-w-verlet-integration.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
> - `rope-expression2.txt`: the Expression 2 version
> - `rope-expression-advanced.txt`: the Expression Advanced (Lemongate) version
>
> The pictures of the author are lost.

I made this fun 'ol rope that uses Verlet Integration, based on this article: [Advanced Character Physics](https://web.archive.org/web/20080410171619/http://www.teknikus.dk/tj/gdc2001.htm)

It looks pretty realistic and the collisions work pretty nicely. But it does get stuck in things quite often if you thrash it about or throw it at thin surfaces.

This could be used for more than ropes, such as cloth, ragdolls and more. But, I think E2 is too slow to make that happen nicely without upping the ops massively.

The Lemongate version is essentially the same except I was too lazy to set the material and it crashes if you try to make a rope bigger than the max holos spawned per tick. Not gonna fix it because lemongate annoys me.
### Credits
- Me - the code
- Daaniegun - help understanding Verlet Integration and the collisions
- Thomas Jakobsen - original article this was based on.
