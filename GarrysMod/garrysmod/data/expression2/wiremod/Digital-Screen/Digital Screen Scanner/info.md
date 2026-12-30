# Expression 2 - Digital Screen Scanner (Colour w/ hitNormal)

## Details

### Author

- Author: Dingo2
- Aliases: Dingo

### Publication Info

- Title: Digital Screen Scanner (Colour w/ hitNormal)
- Date (dd-mm-yyyy): 28-01-2010
- Source: https://web.archive.org/web/20111222040918/http://www.wiremod.com:80/forum/finished-contraptions/17668-digital-screen-scanner-colour-w-hitnormal.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
>
> - `digital-scanner-v1.txt` scans up to 500 units away, and the second version up to 1500 units
> - The lights of `digital-scanner-v2.txt` are PHX spheres with the model `models/hunter/misc/sphere025x025.mdl`. Place at least one before you scan, because without a light the picture stays black. It shows players in the color of their team

### Pictures

This is a picture of what the exact code below can make (On the left obviously. It can't make those props)

Below is a picture of the same set of props but with a code rewrite to make it work for a 512x512 screen

### Description

This code will use ranger functions to plot pixels on a digital screen (128x128) depending on the props in front of the E2 chip. So in effect it's a scanner of props that then shows what they look like on a digital screen.

### Set-up

1. Create a digital screen with the Height and Width set to 128.
2. Spawn the E2 chip on your choice of prop, or on the ground OR on the screen. It doesn't matter
3. Get out the "Expression 2 - Wirelink" tool In Wire - Tools and left click on the digital screen with it
4. Get out the Wire tool and wire the Ds [WIRELINK] input on the E2 to the digital screen's link [WIRELINK] output
5. Place whatever you put the E2 chip on such that the E2 chip faces a contraption/prop/whatever
6. Press E or whatever you have the Use key bound to and the scan will commence
7. ENJOY YOUR PICTURE

File: `digital-scanner-v1.txt`

### Other Details

The Light Direction is currently from the E2 chip. I may change this at some point

If you're exceeding the hard quota increase the interval  
You can change the range of the scan where it says so in the code  
Try not to mess with the other lines unless you know what you're doing ^_^

The code uses a ranger trace so it'll show what the prop's hitbox looks like which is not always exactly what you see when you look at the prop, as you can see with the breen globe above.

### PS

I would appreciate any help with optimization. Thanks in advance

**[EDIT]:** Newer, messier, less optimised, slower code. It now has Shadows, light sources and NO alpha blending since I killed it somehow

File: `digital-scanner-v2.txt`

![image1](./image1.jpg)

![image2](./image2.jpg)
