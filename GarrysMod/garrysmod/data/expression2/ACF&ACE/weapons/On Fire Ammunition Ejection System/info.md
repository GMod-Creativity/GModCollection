# Expression 2 - [E2][ACF] On Fire Ammunition Ejection System

## Details

### Author

- Author: Sashi Degodeshi
- Aliases: SashiHL2
- Steam Profile: https://steamcommunity.com/profiles/76561197973172825

### Publication Info

- Title: [E2][ACF] On Fire Ammunition Ejection System
- Date (dd-mm-yyyy): 14-01-2014
- Source: https://web.archive.org/web/20150303203523/http://www.wiremod.com/forum/finished-contraptions/32603-e2-acf-fire-ammunition-ejection-system.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: How to use it:
>
> 1. Hold the ammo crate in place with only a wire weld latch
> 2. Place two wire forcers so they push the crate away, both at the same distance from the middle
> 3. Wire `Fire` to the On Fire output of the ammo crate
> 4. Wire `Weld` to the wirelink of the weld latch, and `Forcer1` and `Forcer2` to the wirelinks of the forcers
>
> It takes about one and a half seconds before the crate flies away. `Ejected` is 1 when it is gone, you can wire that to a sound.

Hello forum!

I play ACF a lot and I had an idea one day trying to build a mech (still can't build a mech, gets all jiggily and hates its existence :/ ). My idea was that if you held your ammunition on your arm or back (or in a tank or what have you) that if it caught fire it would be neat to see it fly in the air and explode safely so you can keep on fighting. My code runs at 2% at ~92ops and 400-600us. As you can see it's full of redundancy, mainly because my experience with E2 remembering values through condition changes is bad, but makes up for it by killing the E2 after the objective is completed.

I hope you enjoy it! Please, if you have any ideas or ways to improve my code, let me know!

File: `acf-ammunition-ejection.txt`

Action shots! (Script errors are Dismemberment Mod :/ and the bad coder is just a random guy who joined my server.)

![image1](./image1.jpg)

![image2](./image2.jpg)

![image3](./image3.jpg)

![image4](./image4.jpg)
