# Expression 2 - Planetary Motion

## Details

### Author

- Author: CRYS1SX18

### Publication Info

- Title: Planetary Motion
- Date (dd-mm-yyyy): 04-10-2012
- Source: https://web.archive.org/web/20150304074921/http://www.wiremod.com:80/forum/finished-contraptions/30617-planetary-motion.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
> - `planetary-motion.txt`: the simulation
> - `center-of-mass.txt`: the center of mass finder

Hello, I've made a gravity simulator with holos, it already has an example solar system in it but feel free to add or remove planets. To add a planet, sun, blackhole, or whatever use the function:
```plaintext
addBody(Mass,Density,Initial Velocity,initial position,color)
```
(Density has nothing to do with the physics of it, it's only used in calculating radius. E.g. if you want a high mass without the ridiculous size that comes with it, just increase the density.)

(not really pro but thinks he is) tip: If you don't want the entire system to drift away make sure it has a net initial momentum of 0.

And here's a random center of mass finder to sweeten the deal :S
