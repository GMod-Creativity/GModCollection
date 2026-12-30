# Expression 2 - [E2] Rubiks Cube

## Details

### Author

- Author: zavaboy
- YouTube: https://www.youtube.com/@zavaboy

### Publication Info

- Title: [E2] Rubiks Cube
- Date (dd-mm-yyyy): 09-02-2011
- Source: https://web.archive.org/web/20110212165043/http://www.wiremod.com:80/forum/finished-contraptions/24776-e2-rubiks-cube.html
- Source: https://web.archive.org/web/20110212165043/http://zavaboy.com/gmod_wire_e2_rubikscube_by_zavaboy.txt
- Source: https://www.youtube.com/watch?v=AjcWpWHUO3w
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The text below is the explanation of the author from the code.
>
> You can also look at a side and press `E` to turn it. Version 1.1 is from the topic and version 1.2 is from the website of the author. The website that solves the cube and the automatic update may not work anymore.

With the default wiremod hologram limits, you should have no issues. Each cube spawned requires 66 holograms. If you plan to spawn multiple cubes, make sure to increase wire_holograms_max accordingly.

### Inputs

- ExecMoves - A string of moves to execute. ie: "U F' R2 B2 L"
- Scramble - A number indicating how many random moves to execute.
- Solve - Non-zero will query solvemycube.com for an answer. (This sometimes takes awhile, so don't get impatient.)
- U/R/F/D/L/B - Use the following values: 1 - 90 degree turn clockwise, 2 - 180 degree turn clockwise, -1 - 90 degree turn counterclockwise (any other non-zero value returns 90 deg. turn CW). ie: R = -1 is equivalent to ExecMoves = "R'"

### Outputs

- CurMove - Returns the current move being executed. ie: "U'"
- Permutation - Returns the current permutation, a string indicating where all the faces are. (Not very useful for most people.)

### Special Features

- Material - Use the material tool to change the material of the cube. Use secondary on the material tool to reset.
- Color - Use the colour tool to change the color of the facelets (or stickers) to a color of your choice. Use secondary on the colour tool to reset. The color you will change is based on the side you set. If the side you set has red in the center, all other red stickers will turn to your chosen color disregarding placement.
- Update - Simply duplicating a Rubiks Cube will automatically save a copy of the latest version in your e2shared.

### Video

[YouTube - Gmod E2 Rubik's Cube](https://www.youtube.com/watch?v=AjcWpWHUO3w)

![image1](./image1.jpg)
