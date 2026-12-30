# Expression 2 - What's this? Another raytracer? Pft...

## Details

### Author

- Author: moffboffjoe

### Publication Info

- Title: What's this? Another raytracer? Pft...
- Date (dd-mm-yyyy): 14-12-2010
- Source: https://web.archive.org/web/20110808014644/http://www.wiremod.com/forum/finished-contraptions/23949-whats-another-raytracer-pft.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `DS` to the wirelink of the digital screen and `Start` to a button. The pictures of the author are lost.

### Introduction
Yeah so right now I'm on my 5 day weekend from not waking up in the morning (usually because I'm on Gmod late at night :P) and not being bothered to take a bus to school so I'm pretty bored.

Anyhow I decided to make my first thread :P. I've made a multitude of scanners and raytracers before but this one is probably my best. It supports:
- Coloured objects
- Coloured lights
- Multiple lights
- Intensity + size control in lights
- Reflections (sometimes buggy)
- 'Randomness' in reflections
- View 'plane' size + distance control
- A lot of reflections
- Object and global ambient lighting
- Diffusion lighting

Methinks that's it.
### Lights
Weight alters the max length of the light, so 200 is a good starting value.  
Alpha alters the brightness of the light, so 50 is a good starting value.  
Use the model: "models/hunter/misc/sphere025x025.mdl" listed under "[PHX] Miscellaneous Props"  
Changing its RGB value will result in its light's colour changing in the render.
### Mirrors
Use any prop with the material: debug/env_cubemap_model found near the bottom of the materials list in the material tool.
### Props
Use any prop and set its RGB value to whatever you like and it will result in being a similar colour in the render.
### E2
Looking from the subject to be rendered, the e2's arrow needs to be facing left.

Wirelink the input to a digital screen and the input Start to a numpad input or button (Not toggled)

The variables:
- Res defines the resolution of the X & Y of the screen.
- PlaneDistance sets how close the viewing plane is, and S is how big/small it is
- Ambient sets the ambient colour of objects
- RandRef sets how much randomness there is in the reflections
- MaxReps limits how many reflections can be done per pixel

(The code may be hard to read but this was not made to be released)
