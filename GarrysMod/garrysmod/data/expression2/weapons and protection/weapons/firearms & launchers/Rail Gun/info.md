# Expression 2 - Rail Gun + Fancy stand

## Details

### Author

- Author: sabreman

### Publication Info

- Title: Rail Gun + Fancy stand
- Date (dd-mm-yyyy): 18-01-2012
- Source: https://web.archive.org/web/20120122024743/http://www.wiremod.com:80/forum/finished-contraptions/28412-rail-gun-fancy-stand.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `Fire` of the gun to a button. `Charged` shows when you can shoot again. On the stand, `Target` is an entity and `Pos` is a position. The pictures of the post are lost.

(Yes, the gun is animated)

### Intro

It's a rail gun. The functionality is simple as shit, the holos and the fancy (not really) mounting system are what took up like 99% of the development time. The railgun is fully functional and works perfectly, the stand still has a few tiny bugs that I just don't care enough to fix.

### Basic Description

Basically I designed this sucker to be as close to an actual lua weapon as possible. The gun has a fire input and charged output (I would have also made it actually go through walls, but the fraction function that you find in lua tracers isn't present with e2 ones). The base is also feature full. The sucker has a Target and pos input allowing you to direct its fire, however, if nothing is wired it will auto focus on your aimpos. The base also has a freeze and unmount input, freeze stops all rotation while triggered and unmount pops the gun out of the stand.

### Features

#### Gun

- Sweet-ass model and effects (I wish I could use particles D:)
- Resembles a lua weapons closely as possible
- Explosive

#### Base

- Once again, sweet-ass model and effects
- Allows for precision aiming of a mounted rail gun (w/ built in inputs for target/pos).

#### Combo (gun mounted on base)

- Decrease the recharge time from 2.8 sec to 1.8

### Technical Details

The gun: This thing is extremely simple, basically you trigger the fire input, it sticks a trail on holo then waits 250 ticks, moves the holo to the end of a trace done from the guns "muzzle" and blows up a phx shell at that pos, then waits 2.8 sec. (1.8 if mounted) before letting you fire again.

The base: Pretty simple too, although getting the positioning/ angling right was a bitch (it's not local to the base e2 either, however, [one of the things that I was too lazy to fix], if you feel like you want to fix that be my guest). Basically it does a search in a sphere for the model and class of the gun e2, upon finding it it waits 250 ticks, (during which it positions and angles the gun with the rotator holo) and then parents. Both the base and gun use a gtable to communicate if the gun is mounted and what color to use.

### Code

Rail-Driver:

File: `rail-gun.txt`

Rail-Driver Base:

File: `rail-gun-mount.txt`

### Last Thoughts

Firstly, what I mean by it's not localized, is that if the base upside down, the rotator will be right side up, making it look kinda weird.  
Secondly, if you find any bugs, unless it's something huge, I don't care. Like I said before I'm done with this contraption so don't plan on getting any help from me.
