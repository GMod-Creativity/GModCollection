# Expression 2 - [E2] AA Turret release + Target spawning E2

## Details

### Author

- Author: Zero

### Publication Info

- Title: [E2] AA Turret release + Target spawning E2
- Date (dd-mm-yyyy): 23-06-2012
- Source: https://web.archive.org/web/20150303203227/http://www.wiremod.com:80/forum/finished-contraptions/29975-e2-aa-turret-release-target-spawning-e2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It needs Gcombat. About the files:
>
> - `aa-turret.txt`: the turret
> - `random-targets.txt`: the E2 that spawns targets
> - `instructions.txt`: the same instructions as here

Hey guys, ever since I've played Gmod I have built about 1000 turrets in every shape and style. They have generally all been pretty bad, and I have never had the patience to code a really accurate (lead) one. So I coded this. It's very simple and easy to setup. It calculates lead, bullet drop and has targeting functions. I am really happy with the result, it is great fun. It uses around 15 holograms for aesthetics.

- You need Counter Strike Source for the aesthetics
- You need HoloModelAny for the aesthetics too (comes with UWSVN) - type `wire_holograms_modelany 1` in console to enable it

### Instructions (same as in the E2)

1. Spawn the E2
2. Spawn a Gcombat 25mm Cannon (Gcombat Extended / GCX Cannons / 25mm Cannon) on top of the white dot. Use the popcan model
3. Set the turret and gun's physical properties to disable gravity. If you want to, nocollide all the turret and gun
4. Wire the "Fire" input of the gun to the "Fire" output of the turret
5. The turret is ready to use!
6. You must have your crowbar out to use the turret
7. Right click to fire the turret
8. Aim at a prop and press E to lock on to that target
9. Push the R key to toggle between flying or hovering mode

Only recently did I download ACF and realise how outdated Gcombat is, but I didn't want to use ACF with this. So no complaints on that part.

Credit to Bull for helping me with a part of the bullet drop calculations.

### Target spawning

To test my turret I was continuously spawning props, disabling their gravity, throwing them around and then shooting at them. This became tedious, so I made an E2 to spawn targets for me.

Simply spawn the E2, then push E on it to turn it on.

- Feel free to change the 2 variables in the code (Max_distance and Max_Targets), pretty self explanatory.
- Also feel free to add any models you want to at the top of the E2 (Models array)

Thanks guys, hope you have fun with these.

Please comment any bugs or problems you encounter. Positive feedback is appreciated =]
