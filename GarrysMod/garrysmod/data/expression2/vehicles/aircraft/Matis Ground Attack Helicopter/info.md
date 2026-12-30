# Expression 2 - The Matis Ground Attack Helicopter (with battle video)

## Details

### Author

- Author: Paper Clip
- Aliases: glmcd, glmcdona21, glmcdona
- Steam Profile: https://steamcommunity.com/profiles/76561197990877852
- YouTube: https://www.youtube.com/@glmcdona21

### Publication Info

- Title: The Matis Ground Attack Helicopter (with battle video)
- Date (dd-mm-yyyy): 17-08-2010
- Source: https://web.archive.org/web/20150309153519/http://www.wiremod.com:80/forum/finished-contraptions/22067-matis-ground-attack-helicopter-battle-video.html
- Source: https://www.youtube.com/watch?v=pH08VVd7BEE
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The advanced dupe was not saved, only the code. You have to build and wire your own helicopter.

This heli is a battle-beast. It includes the following features:

- Mouse controlled high-power minigun mounted underneath the nose.
- Dual dumb-fire missile launchers.
- Zoom capabilities on the minigun.
- Automatic landing gear.
- Artificial horizon.
- Holo hud.
- Point defense. The minigun will try to shoot down incoming missiles automatically sometimes.

The helicopter design is not based on a real helicopter, but vaguely resembles the apache with its side missile pods. The combat system used in the video is GDX and the flight system for the helicopter is built using e2.

### Controls

- `Shift`: Zooms in on the minigun target
- `Mouse`: Aims the minigun
- `Mouse1`: Fire minigun
- `Mouse2`: Fires the dumbfire missiles
- `W`, `A`, `S`, `D`: Controls the pitch and yaw of the helicopter
- `Space`: Fly up
- `Left Arrow`, `Right Arrow`: Roll left and right. For this to work you need to go into your gmod control mapping and make sure these are bound to Turn Left and Turn Right.

### Code

There is tons of e2 code mixed all over this machine. I haven't really prepared the code for release, so I am sure a lot of it is a complete mess.

- `helicopter.txt`: The helicopter flight, rotor control system, landing gear, most of the hud
- `artificial-horizon.txt`: The artificial horizon
- `missiles.txt`: The dumbfire missiles
- `minigun.txt`: The minigun
- `landing-gear.txt`: The code for just the landing gear control (it makes the landing gear invisible when close to the ground)

### Artificial Horizon v2

`artificial-horizon-2.txt`

This version is easy and simple to use.

1. Just paste the e2 where you want the artificial horizon to be (ie. on your helicopter/airplane dashboard).
2. Wire AngleProp to a prop which is properly oriented with the world (ie its pitch and roll correspond to your heli/plane pitch and roll). If the artificial horizon is acting funny, like showing a roll when there is no roll, just wire this up to a different prop instead.
3. Update the e2. Ie. paste the e2 chip on the newly wired e2 chip again. This is required because it only loads the AngleProp when the code initializes.
4. You can change the size of the artificial horizon by changing the line of code `Scale = 0.5`
5. You can change the rate at which pitch is displayed by changing the constant `10` in the code `-vec(Prop:angles():pitch()/60*Scale*10,0,0)`

### Battle Video

Thanks to the following players:

- shadowsicon - Ground Defense Turret & MiniTank
- Remma - VTOL Plane
- Brahe - Javelin Missile

and the Nodex US server.

### Video

[YouTube - Garrys Mod: Matis Ground Attack Helicopter Battle Video](https://www.youtube.com/watch?v=pH08VVd7BEE)

![image1](./image1.jpg)
