# Expression 2 - Particle Swarm Optimization [E2]

## Details

### Author

- Author: Rad Hazard
- YouTube: https://www.youtube.com/@RSniAtFP

### Publication Info

- Title: Particle Swarm Optimization [E2]
- Date (dd-mm-yyyy): 08-07-2010
- Source: https://web.archive.org/web/20150524004536/http://www.wiremod.com:80/forum/finished-contraptions/21293-particle-swarm-optimization-e2.html
- Source: https://www.youtube.com/watch?v=EMFOYjOxSuI
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: How to use it:
>
> 1. Spawn some props with the same model
> 2. Wire `Swarm` to the wirelink of one of those props. Without it, the chip uses the wooden crate `models/props_junk/wood_crate001a.mdl`
> 3. Wire `Target` to the entity that they have to find
> 4. Wire `Active` to a button

I stopped playin GMod for a while (about six months) because of an unfortunate lack of internet. When I finally came back, I noticed you all have made a massive amount of E2 chips that did cool, albeit mostly useless things. I thought for a long while for something that I could possibly make that could come close to these amazing creations. Well, I was browsing Wikipedia when I discovered an article on [Particle Swarm Optimization](http://en.wikipedia.org/wiki/Particle_swarm_optimization).

I decided that I would make an expression chip that could do that. And so, I did. This chip, when activated, finds up to 20 props with whatever model of the prop that's linked to the Swarm wirelink (it defaults to the wooden box if nothing is linked). These props will fly around semi-randomly. The chip keeps track of how close each swarmer is to the target, and farther ones move toward the ones that are closer.

Requires Prop Core.

### Video

[YouTube - Particle Swarm Optimization in Garry's Mod](https://www.youtube.com/watch?v=EMFOYjOxSuI)

![image1](./image1.jpg)
