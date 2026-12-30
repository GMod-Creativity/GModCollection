# Expression 2 - RK4 Solar System

## Details

### Author

- Author: Fizyk

### Publication Info

- Title: RK4 Solar System
- Date (dd-mm-yyyy): 16-05-2010
- Source: https://web.archive.org/web/20150327025443/http://www.wiremod.com:80/forum/finished-contraptions/20063-rk4-solar-system.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The pictures of the author are lost.

Remember my 2 contraptions - [holographic Solar System](https://web.archive.org/web/2012/http://www.wiremod.com/forum/finished-contraptions/11957-e2-holographic-solar-system-wip-7.html) (which I posted in ahref's thread) and [RK4 gravity simulator](https://web.archive.org/web/2012/http://www.wiremod.com/forum/finished-contraptions/17766-runge-kutta-4-e2-gravity-simulator.html)? Well, I connected the two and hereby present the RK4-simulated holographic Solar System.

I entered data for only 5 planets + Sun, because 6 bodies are near the limit of E2 performance. You can change the speed of the simulation by adjusting the SLOW constant - SLOW = 1 means one year passes in 4 seconds, I set SLOW to 4 here, which means that one year passes in 16 seconds.

### Your own bodies
You can also add your own bodies in a way similar to the one I described in the RK4 thread, except the vectors for initial position and velocity mean something different now:
1. Initial "position" = (initial velocity, distance from Sun at perihelion, 0)
2. Initial "velocity" = (inclination, longitude of ascending node, argument of perihelion)

(This makes it easier for me to enter the real parameters in the E2.)

### What is the difference between this E2 and the previous one?
The previous one was just moving the planets along predefined orbits. This one puts planets initially at some positions with some velocities, and then simulates Newtonian gravity - each planet (or Sun) affects every other body! Difference is probably impossible to notice, but it shows that physics works.

You can mess with masses of the planets, their positions and velocities and see how all this affects the structure of the Solar System.

Have fun!
