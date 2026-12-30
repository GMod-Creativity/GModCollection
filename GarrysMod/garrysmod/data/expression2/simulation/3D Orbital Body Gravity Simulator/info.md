# Expression 2 - 3D Orbital Body Gravity Simulator

## Details

### Author

- Author: Carbusta

### Publication Info

- Title: 3D Orbital Body Gravity Simulator
- Date (dd-mm-yyyy): 27-07-2012
- Source: https://web.archive.org/web/20130211100102/http://www.wiremod.com:80/forum/finished-contraptions/30251-3d-orbital-body-gravity-simulator.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupes of the author, with the button, screens and chair, were not saved. Only the code of the normal version is here. The pictures are lost.
>
> - `gravity-simulator.txt`: the main E2
> - `spectator-chair.txt`: the E2 on the front, for the spectator chair

This is my first time posting on the Wiremod forums, so I hope this works out. The simulator is pretty simple to control (sort of).
### Features
- Centralization system that will try its best to keep the center of mass at the center and the net momentum at 0.
- Perfectly inelastic collisions that add two or more planets together. The color is determined by the lower index number (1 is dominant.)
- EGP screen showing the different indexes, their colors, whether they were consumed or not, and which one is selected. This supports up to 30 objects. (I crashed GMod with 30 objects using a console command to increase the ops limit.)
- Spectator chair that allows you to look around in the point of view of a planet.
### Chat commands
First off, press the green button on the front of the contraption. It should say "The new user of the Astro-Physics Simulator is (your name)." This will put you in control.
- `~start` - starts the simulation.
- `~stop` - stops and resets the simulation.
- `~pause` - pauses the simulation.
- `~resume` - resumes the simulation.
- `~speed (number)` - sets the speed multiplier, a higher speed is less accurate. Default value is 1.
- `~interval (number)` - sets the E2 interval. A lower interval is faster and keeps the accuracy, but uses more computer power. Default value is 100. I use `~interval` and `~speed` together, setting interval to 10 and speed to 0.1 to keep the speed and be more accurate.
- `~up (number)` - sets the Z displacement so that it is not in the ground. Default value is 0.
- `~count (number)` - sets the amount of objects. It also resets all initial velocities and positions. Default value is 2.
- `~edit (number)` - selects an object to edit. Default index is 1.
- `~random` - sets random values and colors to all existing objects.
- `~scale (number)` - sets the scale of how large the simulation is.
- `~reverse` - reverses the simulation. This does not revert collisions. This can be done while paused or in action, but it can not be done one after the other: `~reverse` and then `~reverse` again will not work. You need to say something else before you say the second `~reverse`.
- `~posx (number)` - sets the initial X position of the selected object.
- `~posy (number)` - sets the initial Y position of the selected object.
- `~posz (number)` - sets the initial Z position of the selected object.
- `~mass (number)` - sets the initial mass of the selected object.
- `~velx (number)` - sets the initial X velocity of the selected object.
- `~vely (number)` - sets the initial Y velocity of the selected object.
- `~velz (number)` - sets the initial Z velocity of the selected object.
- `~color` - sets random colors to all objects.
- `~focus (number)` - sets a specific object to be the center of all of the program. If things look weird, they are supposed to. You have to remember that the object is moving and accelerating towards other objects, and objects that seem very far away will look like they are interacting; when in reality they are just changing position relative to the focused object.

For the realistic scale version only:
- `~orbit (number)` - sets the currently being edited object to orbit around the object with the index of the inputted number. It is almost always a perfect circle. "Almost" because other objects can get in the way. To make a system with a star, planet and moon, you need to set the orbit of the planet before the moon.
### Example
An example of what I often do to play with this is the following:
```plaintext
~count 7
~up 500
~interval 10
~speed 0.1
~scale 0.1
~random
~start
```
### Spectator chair
Get in the chair above all of the screens to begin spectating. This can be used by anyone and does not require the person to be the user of the simulator.
- `~spectate (number)` - selects an object to spectate. Default value is 1.
- Mouse Wheel - zooms in and out.
### Realistic scale
Or you can use this version with a realistic scale. Default speed is 1s/1s, changing interval only changes accuracy, and the default scale is 1m/1gmod unit, smaller scale means more meters per gmod unit. The `~random` function doesn't work well.

NOTE: With the realistic scale, it is possible to recreate the solar system. Though to fit it on gm_flatgrass, Mercury, Venus, Earth, Mars, and all moons will not be visible, but their trails will be.

This is how I learned to use arrays and loops, so have fun! :3

Please leave a reply to let me know what you think.
