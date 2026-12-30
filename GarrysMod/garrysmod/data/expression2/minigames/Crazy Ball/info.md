# Expression 2 - Crazy Ball Minigame

## Details

### Author

- Author: LemonZestist

### Publication Info

- Title: Crazy Ball Minigame
- Date (dd-mm-yyyy): 04-04-2014
- Source: https://web.archive.org/web/20150429083941/http://www.wiremod.com/forum/finished-contraptions/32914-crazy-ball-minigame.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupe and the pictures of the author are lost, so only the code of the 6 chips is here. You have to build the arena yourself.

**Updated to V2 (and probably final)**

### Players

Supports 2 - 4 players

### Player Controls

Each player controls a pod, either red, yellow, green or blue. These are accessed by entering the respective colored pod. Use the WSAD keys to move and space to shoot the ball. Use ctrl to adjust the camera position. There is also a player HUD which tells you the game mode, current scores, any goal effects and the time.

### Info

The game has 6 different game modes. Balls will spawn from a certain corner and each corner has a bumper which will rebound any balls touching it, balls also get rebounded from the edges.

**Offense**

There are 3 different types of scoring balls:

- Bronze = 1pt
- Silver = 2pts
- Gold = 3pts

Additionally there are 2 types of special balls that will drop in the middle each minute (they follow the same rules as normal balls regarding amount spawned):

- Black = locks out target player for 20 seconds (unable to score)
- White = awards double points for 20 seconds

The aim of the game is to score as many points as you can by shooting at your respective goal.

**Team Offense**

The same as offense but with red/green and yellow/blue paired (obviously requires 4 players). If red shoots into their goal, it will register as both red and green scoring (and vice versa). The winner is the team with the highest points.

**Defense**

Like the opposite of offense, you start on a certain score and the aim is to defend your goal and shoot at other players' goals. Any balls entering your goal will deduct points, if you reach zero you are eliminated. The winner is the last remaining player. The effect of the black and white special balls are reversed.

**Team Defense**

Like defense but with teams.

**Target Rotation**

Only one goal will be open for scoring at a time, this will change every minute. When your goal is open you must prevent other players from shooting in your goal. For fairness only bronze balls will spawn and the amount is fixed, there are also no special balls. The winner at the end is the player with the lowest score (tie results in sudden death).

**Color Marker**

Balls will spawn resembling each player's color, each player starts off with 10. You score by shooting opposing players' colors into your goal which will then change to your color, points will be deducted if another player does the same with your color. There are no special balls.

### Chat Commands

- `!gamestart` = starts the game
- `!gamestop` = ends the current game
- `!numplayers [2,3,4]` = sets the number of players
- `!gamemode [offense,team offense,defense,team defense,rotation,marker]` = sets the game mode
- `!timeset [5,10,15,20]` = sets the time for the game (for offense, team offense and color marker)
- `!startscore [25,50,100,200]` = sets the starting score (for defense and team defense)
- `!rotation [1,2,3,4]` = sets the number of rotations (for target rotation)

### Requirements

This uses PropCore.

MAKE SURE "Preserve frozen state after paste" is checked in your Advanced Duplicator 2 menu, otherwise the bumpers will not work.

The Expression 2 chips must be refreshed before doing anything.

### Notes

There is quite a lot of code, therefore there may be some bugs that I haven't discovered, if so let me know.
