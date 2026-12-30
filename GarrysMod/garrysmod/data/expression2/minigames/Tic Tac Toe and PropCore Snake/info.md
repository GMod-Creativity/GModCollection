# Expression 2 - [EGP]Tic Tac Toe (10x13) & [PropCore] Snake

## Details

### Author

- Author: Jack37
- Steam Profile: https://steamcommunity.com/profiles/76561198010514822
- Github: https://github.com/Jack37

### Publication Info

- Title: [EGP]Tic Tac Toe (10x13) & [PropCore] Snake
- Date (dd-mm-yyyy): 31-12-2010
- Source: https://web.archive.org/web/20110820100658/http://www.wiremod.com:80/forum/finished-contraptions/24149-egp-tic-tac-toe-10x13-propcore-snake.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The pictures and the videos of the author are lost.

I am releasing my 2 games that I started making a few days ago. Any comments related to these are appreciated.
### 1. TicTacToe / Naughts and Crosses / Connect 4 (5 or how many you set)
File: `tic-tac-toe.txt`

This is an EGP game for 2 players. You can't currently play with PC, but maybe I will add this. Game board is 10x13, this means that the game doesn't end after one win, you can play until you fill the whole board. Game checks for same signs (X or O) in all directions and will automatically cross 4 or 5 (according to settings) and add a point to the player.

You can set your own colors for both players and how many X or O is needed in a row to add a point (default 4)

To start a game:
1. Spawn EGP, wire E2 to it, update E2
2. Press USE key on one side of game board to become a player
3. If both players are ready, you can start

Owner of E2 can anytime write `/reset` to clear the game.

Thanks to [PwD]Bekka that she played with me so I could record video.
### 2. PropCore Snake
File: `propcore-snake.txt`

This is basically the Snake game. All you need is PropCore enabled in E2 and you can play. Game board is created by small PHX cubes, you can set its count by changing variable "Size". Default is 64, that means it creates a board of 8x8. Size will be increased until E2 can create a perfect square game board. So if you put "Size = 86" it will be internally increased to 100 to create a board of 10x10.
