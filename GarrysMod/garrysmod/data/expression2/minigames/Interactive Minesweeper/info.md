# Expression 2 - Interactive Minesweeper [E2]

## Details

### Author

- Author: Tennis Tetris 321

### Publication Info

- Title: Interactive Minesweeper [E2]
- Date (dd-mm-yyyy): 10-10-2011
- Source: https://web.archive.org/web/20111011100953/http://www.wiremod.com:80/forum/finished-contraptions/27607-interactive-minesweeper-e2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The owner can choose in the code what happens when someone steps on a mine. The pictures of the author are lost.

### Description
An interactive Minesweeper board. Stepping on squares projected on an EGP3 screen will reveal squares.

When you step on a square which isn't a mine, the EGP screen will reveal a number on the screen. **Think carefully, the number represents the number of mines around the square you are stepping on.**

EXAMPLE: 3

There are three mines around the square you are stepping on.
```plaintext
? ? ?
? 3 ?
? ? ?
```

Three of the question marks are "X"s, while the rest reveal the number of mines around them.

Now, time for the bad bit - depending on the settings of the Expression 2 chip, the owner of the chip might...
- Slay you when stepping on the mine
- Use explosives to kill you
- Kick you from the game
- Teleport you back to a position

..... etc.
### Set-up procedures
1. Spawn an EGP screen (an EGP screen the size of a 4x4 PHX board [models/hunter/plates/plate4x4.mdl] is recommended)
2. Spawn an Entity Marker
3. Spawn the Expression 2 chip
4. Link the Entity Marker to the EGP screen (Right click on the Entity Marker and Right Click on the EGP screen)
5. Link the Expression 2 to the EGP screen (Get the Wire Advanced tool, use your Mouse Wheel to select the "XWL [WIRELINK]" input, left click, point your character towards the EGP screen, left click twice.)
6. Link the Expression 2 to the Entity Marker (Get the Wire Advanced tool, use your Mouse Wheel to select the "E [ENTITY]" input, left click, point your character towards the Entity Marker, left click twice)

When you set up the Expression 2, the Expression 2 will automatically reload when you link or un-link inputs, determined by the inputClk() function.
### Changing the "map" of the Minesweeper grid
What if you want to reset the "map" because other people solved it? Or if you find that the map isn't challenging?

Get your Expression 2 STool out, aim at the Expression 2 chip, right click, close the popup, left click. Easy.
### Important note before complaining that "it does not work"
The default Expression 2 code needs PropCore to be enabled.
