# Expression 2 - GMod E2 Simon Game

## Details

### Author

- Author: SuperMarioKarter
- Aliases: Smk
- YouTube: https://www.youtube.com/@Smk478

### Publication Info

- Title: GMod E2 Simon Game
- Date (dd-mm-yyyy): 27-11-2016
- Source: https://www.youtube.com/watch?v=XUwUWPZA7Ek
- Source Accessed (dd-mm-yyyy): 30-12-2026

## Description

> GModCollection Comment: The code comes from the video. You have to build the board with the squares, buttons and screen yourself.

The game Simon: the squares light up one by one, and you repeat them in the same order. Every round adds one more color. If you press the wrong one, your score goes back to 0 and you have to start again. The top score stays.

### How to wire it

- `Start` and `Reset`: a button for each
- `Green`, `Red`, `Blue` and `Yellow`: a button for each color. Do not make them toggle buttons
- `GC`, `RC`, `BC` and `YC`: the colors of the green, red, blue and yellow square, for example to a Wire Colorer pointed at each square
- `Fire`: to the fire input of the colorers. It turns on and off all the time, so the colors keep updating
- `Score` and `Top`: to a screen that shows the score and the top score

### How to play

1. Press the `Start` button
2. Watch which squares light up
3. When they are done, press the buttons in the same order
4. After a good round, the next one starts by itself

`Reset` stops the game and sets the score to 0. Change `TimeScale` in the code to make the game faster or slower. It is 0.5, and a lower number is faster.

### Video

[YouTube - GMod E2 Simon Game](https://www.youtube.com/watch?v=XUwUWPZA7Ek)

![image1](./image1.jpg)
