# Expression 2 - EGP Pong

## Details

### Author

- Author: IronManhood
- Steam Profile: https://steamcommunity.com/profiles/76561198055869357
- YouTube: https://www.youtube.com/channel/UCfynRS2GwIwrOjcoj5_j3Eg
- Github: https://github.com/IronManhood

### Publication Info

- Title: EGP Pong
- Date (dd-mm-yyyy): 17-05-2014
- Source: https://web.archive.org/web/20150501034201/http://www.wiremod.com/forum/finished-contraptions/33056-egp-pong.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The video of the author is private now, and the dupes are lost.

**EGP Pong V1.3**

### Ingredients

1. One EGP screen.
2. One pod controller and seat for computer play.
3. Two pod controllers and seats for 2 player mode.

### Setup

1. First you need to spawn all of the ingredients.
2. Next, link the pod controllers to the seats.
3. Wire the `EGP:wirelink` input to the EGP.
4. Now, the `Pod:wirelink` input controls the left side paddle and is the player paddle during computer play. The `Pod2:wirelink` input controls the right side paddle.
5. Ok, wire both pod inputs to the pod controllers.
6. Finally, update the expression and hop in the seats.

### Controls

"W", "S", "A", "D" and "Left Mouse Button" control the menu.

"W" and "S" control the paddles during gameplay.

### Updates

**EDIT:** I optimized screen switching by using egpSaveFrame/egpLoadFrame, suggested by Divran.

**EDIT:** More optimizations and I added a pause screen. I also added a game over screen and changed the look of the game.
