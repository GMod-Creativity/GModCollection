# Expression 2 - ACF CCIP - Trajectory Prediction

## Details

### Author

- Author: Frohman
- Aliases: FrohSim
- YouTube: https://www.youtube.com/@FrohSim

### Publication Info

- Title: ACF CCIP - Trajectory Prediction
- Date (dd-mm-yyyy): 01-12-2012
- Source: https://web.archive.org/web/20130101020400/http://www.wiremod.com/forum/finished-contraptions/30973-acf-ccip-trajectory-prediction.html
- Source: https://www.youtube.com/watch?v=bEsXfuMZAR4
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `Gun` to the gun and `Active` to a button, and set `MuzzleV`, `Caliber` and `Mass`. `Position` gives the place where the shell lands, `FlightTime` how long it takes, and `HitEnt` is 1 when it hits something other than the map.

I've had a bunch of people asking after this code to help with their own attempts, so I figured I'd just drop it here.

A while ago I wanted to see if I could form an easier way to aim lobbed weaponry in ACF like mortars and howitzers with low propellant levels - in reality this kind of thing was more for playing around with iterative solutions as given GMod's scale there isn't much use for slow firing artillery pieces (a simple trace for aiming a tank gun is more than enough for actual combat).

So I ended up with this, a chip which simulates through firings of the weapon using an RK4 integrator (for accuracy at large timescales).  
It takes in the muzzle velocity (in m/s), caliber (in **cm**) and projectile mass (in g) to simulate through the round's trajectory while active (at a rate which is determined by some fairly flakey performance management code) - data which is all visible on the ammo selection screen.

I considered it a success as I learnt a lot from the experience (especially some of the concepts behind iterative solutions and integrators) and to top it off, it's pretty goddamn accurate.

Here's it in action in Garry's Mod 12:

[YouTube - Garry's Mod ACF CCIP](https://www.youtube.com/watch?v=bEsXfuMZAR4)

Now I haven't got into Garry's Mod since GM13's release and I haven't even had a go using this chip in the new version. I'm not concerned in the slightest with fixing any bugs which have cropped up over the update until I start playing Garry's Mod again - so don't expect me to help you out if you run into problems trying to jury rig it to your 200mm mortar toting joke of a tank.  
This is primarily to help out those other talented guys having issues with their own prediction solutions... People who are probably actively working on their own public chips (hint hint).

So anyway, here's the code exactly as it was sitting on my old hard drive with Garry's Mod 12:

File: `acf-ccip.txt`

### Some notes

Caliber is assumed to be in cm.

Don't use this as is for combat, not only was it not designed for that kind of environment (and is likely to be out of whack performance limiting wise since I last tweaked it), this kind of intensive fire control is generally frowned upon in ACF.

Oh, and the amount of effort (and performance) used by something like an iterative solution is waaaaay overkill for practically all ACF battles and you're very likely just to be blown away by someone using a simple straight trace method who has a much smaller performance footprint.

Any-who I hope the guys who asked for this find it useful!
