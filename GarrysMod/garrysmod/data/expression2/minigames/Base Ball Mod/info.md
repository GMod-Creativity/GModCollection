# Expression 2 - [E2] Base Ball Mod V1.0

## Details

### Author

- Author: tehlawler

### Publication Info

- Title: [E2] Base Ball Mod V1.0
- Date (dd-mm-yyyy): 26-04-2014
- Source: https://web.archive.org/web/20150429063119/http://www.wiremod.com/forum/finished-contraptions/32986-e2-base-ball-mod-v1-0-a.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Hello all.

Here is a small baseball E2 that I wrote today. It allows you to set bases, then throw/catch/bat an interactive baseball. The E2 keeps track of batting players and if they are tagged by an outfielder. If you get to a base before the opponent gets to you with the baseball in hand, then you will be safe. The E2 also outputs a score table that can be wired to a display screen to see how many runs a player has made.

### General Requirements

1. Wiremod installed
2. Ability to wire the bases to the E2 chip
3. Concmd enabled in console (`wire_expression2_concmd 1`)

### Commands / How to play

To be a catcher / outfielder / pitcher simply just have your grav gun out. The E2 will detect this and you will automatically pick up the ball when you are near it. Press mouse 1 to throw / pitch the ball. You can throw the ball to a baseman and he will instantly catch it.

To be a batter simply have your crowbar out. When the ball comes near you, swing your "bat". The ball will go flying in whatever direction you are looking at. Now run to a base! If an outfielder gets to you with the ball in hand before you get to a base, you will be out. You may steal bases, but be careful because once you step off the base, you will be able to be tagged out.

**Some useful commands**

The owner can type these in chat.

- `!newgame` = Start a new game, scores and ball will be reset to the E2.
- `!reset ball` = Set the ball back to the E2 chip.

### The codes

- `base-ball.txt`: the main driver E2
- `base.txt`: paste one of these per base and be sure to wire each one to the main E2
- `score-board.txt`: code for outputting to a wire screen for the score board

### Credits

Works best with this dupe, courtesy of KombatWaffle: [GMOD BASEBALL FIELD by kombatwaffle](https://steamcommunity.com/sharedfiles/filedetails/?id=138259448)

That's it! Enjoy.

**EDIT**: Moved functions into first() function
