# Expression 2 - Laser Tag

## Details

### Author

- Author: adeeda

### Publication Info

- Title: Laser Tag
- Date (dd-mm-yyyy): 08-02-2010
- Source: https://web.archive.org/web/20100423112430/http://www.wiremod.com:80/forum/finished-contraptions/18010-laser-tag.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The example arena and the pictures of the post are lost, only the code was saved.
>
> You can change these at the start of the code:
>
> - `Max`: number of players, up to 12
> - `TOut`: how many seconds a gun stops working after a hit
> - `Slay`, `PSay` or `Say`: what happens when someone has no health left. The first two need ULX
> - `CustomCommand` and `CustomMessage`: your own command

Hello there, fellow wiremodders. I've been holding on to this for a while now, trying to motivate myself to take a video and some pictures. I present....

### Laser Tag

I've created a full laser tag system with holograms, that works off of a single chip. It takes the form of a button, that players on the server can "press."

### How to Play

Upon pressing the "button," each participant receives a simple green hologram for a gun, with a red laser and a red bar representing their health. Using a pistol-ish weapon is preferable, because you can see the health bar normally. Press your Use key to shoot your laser. There are nifty pew pew sounds, as well as activation/deactivation sounds. When you get hit, your gun is deactivated and turns black for a few seconds. What happens when you run out of health depends on the options, but you will lose your laser gun and must obtain it again.

### Create your own map

The "button" (It's really just an E2) is all that's needed to play. This makes it ideal for use in various, player-made laser tag courses. Simply create a bunch of props to hide behind, and you've got an instant laser tag game! I've added other options that are, well, optional. My example, the advanced dupe attached, has both of them. Two Door outputs for controlling a two-doored entryway (They output 1 for when they are active. D1 is the outer door, D2 the inner door), and Text/Background outputs for a text screen. There are also options at the beginning of the code, for maximum number of players (technical limit is 12), deactivation time when hit, and what to do when someone runs out of health (ULX slay or psay, or just say, or a custom command).

I strongly recommend creating your own, cooler arenas, because mine really does suck gameplay-wise. Post them here for extra credit.

My attached example laser tag arena requires PHX, and the Unofficial Wire Addon for its no-collide doors.
