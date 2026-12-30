# Expression 2 - A* pathfinding with the Cronoid pathfinder Mk 3

## Details

### Author

- Author: Lyinginbedmon
- YouTube: https://www.youtube.com/@Lyinginbedmon

### Publication Info

- Title: A* pathfinding with the Cronoid pathfinder Mk 3
- Date (dd-mm-yyyy): 25-08-2010
- Source: https://web.archive.org/web/20101021082212/http://www.wiremod.com:80/forum/finished-contraptions/22231-pathfinding-cronoid-pathfinder-mk-3-a.html
- Source: https://www.youtube.com/watch?v=v5u4m-Z3kt0
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire the start and the goal to `GPS1` and `GPS2`. The route comes out of `Path`, and `Comp` tells when it is done.
>
> Shortcut developer: hold the gravity gun and press `E` to put the marker where you aim. `Mouse 1` moves it away from you and `Mouse 2` moves it closer.
>
> - `/reg`: record the position
> - `/store`: save the shortcuts to the file
> - `/clear`: erase the shortcuts
> - `/restore`: load the saved shortcuts again

This is a pathfinder.

It finds paths.

It's intended to be part of the Cronus drone to allow it to navigate anywhere it needs to go (Yes, yes, leave the Cronus hate at the door please), but because it outputs the path in an array of vectors it can be easily adapted to almost any system, so I now release it to the public here with as few kinks as I could manage.

One of the persistent weaknesses of almost any autonomous creation in gmod to date has been a lack of complex navigation, so I figure this will open some avenues of experimentation for both the Wiremod and Facepunch community.

The pathfinder: `cronoid-pathfinder.txt`

**Important:** This chip restarts its pathfinding procedures when the GPS inputs change at all, so you shouldn't use it to track moving targets or direct moving vehicles wholesale.

To do this, you need to input a static pair of vectors, and then when you either reach your destination or Comp = 1 for a moving target input a new static vector of your target's position.

**WARNING!**  
By default, this chip has zero water detection and it will steer straight into an ocean if necessary. This is possible to add however rather easily and I'll post a corrected code if there's enough of a demand for it.  
The gridsize is also based on the scale of a crouching player (more or less) but a custom scale is easily entered by altering the Deg and Hull variables in the if(first()) bracket, though an input could be added to do so from an external if needed.

The chip also accepts pre-mapped shortcuts, which are pairs of vectors recorded on a map using the following developer code.

The shortcut developer: `shortcut-developer.txt`

The pathfinder automatically uploads the data from the developer, based on the name of the map it's on, every time the chip resets (Note: Not when the pathfinder process restarts, refresh the E2 to refresh the shortcut data). Some map aspects are mapped automatically, the developer alerts you to these aspects.

### Video

[YouTube - Cronoid pathfinder mk 3 (release)](https://www.youtube.com/watch?v=v5u4m-Z3kt0)

![image1](./image1.jpg)
