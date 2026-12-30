# Expression 2 - Giant Bullet™

## Details

### Author

- Author: sabreman

### Publication Info

- Title: Giant Bullet™
- Date (dd-mm-yyyy): 23-06-2013
- Source: https://web.archive.org/web/20150508094434/http://www.wiremod.com:80/forum/finished-contraptions/31911-giant-bullet.html
- Source: https://www.youtube.com/watch?v=-yFNkF2ubxY
- Source: https://pastebin.com/u9Wg4Pt5
- Source: https://pastebin.com/2LvkTd8q
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
>
> - `giant-bullet.txt`: the normal one
> - `giant-bullet-one-time.txt`: works one time
> - `giant-bullet-one-time-physical.txt`: works one time, and only by physical damage
>
> The inputs are `Fire`, `Reload` and `AllowUse` (then `E` also fires it).

So I made this today, it's a giant bullet.

It can be fired with either physical damage to the primer (have to hit semi close to the center like a real gun), wire inputs, or (if enabled with a wire input) hitting E on it (reloading can only be done with wire or using).

It is affected by gravity, and on impact detonates 4 more shells in a star pattern around it (relative to its impact angle).

It has a nice amount of recoil (so be careful when making a gun with it).

I have an infinite use version, a single use version, and a single use version that can only be triggered by physical damage.

Oh and did I mention this is all one e2 chip?

**DISCLAIMER:** To use this properly you NEED propcore enabled, and sprops for the material (although it can be changed to the phx chrome material instead if you want and isn't that critical).

### Updates

Edit: A tiny update. I reduced the hitbox of the bullet to be realistic (was way too big before) and I added a new variable called grace time into each E2. Basically during this period (in seconds) the collision tests won't run and the bullet will be gravity free. This should make it easy to build guns with it/mount it on shit.

Edit2: Another update, now you won't be able to glitch it out by continuously firing.

### Video

[YouTube - GMod GiantBullet test](https://www.youtube.com/watch?v=-yFNkF2ubxY)

![image1](./image1.jpg)

![image2](./image2.jpg)
