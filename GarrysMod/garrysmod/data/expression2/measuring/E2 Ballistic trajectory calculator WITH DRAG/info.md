# Expression 2 - E2 Ballistic trajectory calculator WITH DRAG

## Details

### Author

- Author: Tolyzor
- Steam Profile: https://steamcommunity.com/profiles/76561197980070446
- YouTube: https://www.youtube.com/user/Heatseeker1
- Github: https://github.com/Tolyzor

### Publication Info

- Title: E2 Ballistic trajectory calculator WITH DRAG
- Date (dd-mm-yyyy): 15-12-2009
- Source: https://web.archive.org/web/20151209211206/http://www.wiremod.com:80/forum/finished-contraptions/16700-e2-ballistic-trajectory-calculator-drag.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

> GModCollection Comment: The other chips of this post are in other entries of the collection.

I am working on version 2, which supersedes this, see here.  
If you are just looking for a no-drag trajectory calculator, see Ballistic Trajectory Expression.  
This expression is pretty simple to use; input the prop starting position, starting velocity(launch velocity or whatever), and entity(at the exact angle it will be at when fired/dropped etc) and then press compute. It will output arrays of the flight path position and velocity, indexed by each physics tick. The uses for this are massive if you have a little imagination.  
A note on supported props: Currently only supports certain props (mainly phx stuff) the text screen will tell you if its supported or not. If the prop is unsupported it will give you a theoretical maximum drag flight path, in reality the prop may have less drag and it's flight path will be closer to a parabola(theoretical 0 drag).  
Rotation of the prop while in flight or between computing and launch is not currently supported, but I can add it if requested. (it would have to be rotation as a function of time, velocity, acceleration or position though)  
What it will do: Calculate trajectories of any supported prop with any mass at any orientation with any gravity value with any air density value with any initial velocity and with any initial position.
