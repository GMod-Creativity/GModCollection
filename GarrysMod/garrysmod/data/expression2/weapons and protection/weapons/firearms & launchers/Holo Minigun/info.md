# Expression 2 - [Release]Holo minigun

## Details

### Author

- Author: Unsmart

### Publication Info

- Title: [Release]Holo minigun
- Date (dd-mm-yyyy): 31-01-2010
- Source: https://web.archive.org/web/20151116015156/http://www.wiremod.com/forum/finished-contraptions/17807-release-holo-minigun.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Hologram minigun, made out of exactly 50 holograms (can be more, if you raise the number of the gun pipes [6 at the moment]). This minigun CAN kill. It's portable: you can detach it from its stand, and add it to your back, and carry it around, and then set it up again, much like the DoD:S machine gunner, but a bit different.

The barrel spins at 0\* to 30\*/100ms, it has real VELOCITY, meaning that it slows down, rather than stopping instantly. The fire speed is also determined by the spin velocity of the barrels -> clamp(vel/3,1,15) shots per 100ms. It emits a shell when firing, it automatically cleans up the shells after 3 seconds individually per shell, leaving a minimum of 5 shells spawned. It has real like ammo feed on a wheel, so the ammo looks like it's being inserted into the minigun. The minigun is dead accurate in aiming. You can change the spread on the shootTo part, if you want to, but I bet you won't, coz you want to be powning :P

With E:shootTo, it's 100% holograms, NO physic props

### Animations

- Barrel spin (with velocity)
- Ammo insertion to minigun
- Bullet shells flying off (propcore)

### Extensions

- Prop core -> bullet shell cases, not important
- E:shootTo(VNNN) -> McLovins, essential, for making it shoot.

### Usage

**Important!**  
BEFORE you spawn it, set the convar `wire_holograms_burst_amount` to 50!!!

Using the minigun is simple, if you remember these things:

- Don't aim at people you don't want dead or bad consequences could result. (especially with admins)
- Always spin up (right mouse) the minigun before firing.
- Fire speed is greater the bigger the spin velocity of the barrel is.

On/Off: HOLD right mouse and press E (use)

### Portability

Numpad:

- 1: detach minigun from stand
- 2: deploy the stand, minimum of 200 units from where you aim.
- 3: attach the minigun

Chat commands:

- `deat`: Detaches the minigun from stand
- `dep`: Deploys stand
- `att`: Attaches minigun to stand
- `give name`: Gives control over the minigun to name, owner of the E2 only!

### Code

Yeah, decided not to be an ass and give out the code.

- `minigun-shootto.txt`: You need E:shootTo for it to work.
- `minigun-turret.txt`: Here is the non E:shootTo version, uses a turret. Hook an entity marker to a turret, and wire the Fire to Firee on the E2. Then the turret entity to E2 turret input. Make it invisible. Have fun!
