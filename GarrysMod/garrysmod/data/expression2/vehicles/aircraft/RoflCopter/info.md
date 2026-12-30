# Expression 2 - RoflCopter [Release]

## Details

### Author

- Author: Evac

### Publication Info

- Title: RoflCopter [Release]
- Date (dd-mm-yyyy): 24-07-2010
- Source: https://web.archive.org/web/20110215100530/http://www.wiremod.com:80/forum/finished-contraptions/21607-roflcopter-release.html
- Source: https://www.youtube.com/watch?v=9QlTzkGifFw
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupe was not saved, only the code. The chip looks for the parts of the dupe itself, so it is hard to use without it. The guns need GCombat.
>
> **Controls**
>
> - `F`: engine on or off
> - `Mouse 1`: fire
> - `Mouse 2`: switch between driving and flying
> - Driving: `W`, `A`, `S` and `D`
> - Flying: `R` and `Alt` for more or less throttle, `W` and `S` for the nose, `A` and `D` to roll, `Space` and `Shift` to turn

### Notes

1. Controls also print in chat on spawn (F to start plane)
2. If it doesn't startup, try to reset your binds and try again.
3. Read the readme.
4. It's breakable. VERY breakable.
5. Weight tool is an absolute requirement, it will not work without.

### Functioning

For people who are curious about how it works, here you go:

It doesn't use entity markers, on spawn the E2 loops through each entity connected to it, and accordingly sets the specific entity variables depending on model and orientation in relation to the base prop.

Each 300ms (0.3 second) the E2 checks if any entity has been detached from its specific "main" prop (Cough & "Container"-tub thing). Aerodynamics are accordingly adjusted depending on what entities have been detached.

Specifications:

```plaintext
Main Rotor: 50% Lift
Wings: 25% lift each (Plus banking due to unbalanced lift), 50% Roll (Stabilization & controlling)
Tail: Pitch 100% (Stabilization and controlling), Yaw 100% (Controlling)
Front propeller: 100% forward thrust.
Wheels: ~50-100kg pure weight, losing wing and wheel on one side cancels out the effect (Lift <-> Weight).
```

E2 is located at the right side rear end of the bathtub-like prop.

No fin tool is used, I find it easier and better to simulate it myself (Fin doesn't take account for velocity).

### Credits

- Me <- *Build & Functioning*
- Kickapoo <- Being my lovely friend <3
- Livey <- It's his birthday! <3
- Kee-Wee <- Another lovely friend <3

Here's an over-dramatic video of it (By SlimSwitch):

### Video

[YouTube - Nodex - Rofl Fight HD (fix)](https://www.youtube.com/watch?v=9QlTzkGifFw)

![image1](./image1.jpg)
