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

Finds a route around walls from one point to another. The route comes out as a list of positions, so other creations can use it, such as a drone. It does not see water.

- `cronoid-pathfinder.txt`: wire the start and the goal to `GPS1` and `GPS2`. The route comes out of `Path`, and `Comp` tells when it is done. It starts again when one of the two changes, so don't use it on something that keeps moving.
- `shortcut-developer.txt`: records shortcuts on a map with the gravity gun, which the pathfinder then also uses. Type `/reg` to record one and `/store` to save them.

Video:  
[YouTube - Cronoid pathfinder mk 3 (release)](https://www.youtube.com/watch?v=v5u4m-Z3kt0)

![image1](./image1.jpg)
