# Expression 2 - E2 Minigames

## Details

### Author

- Author: Muffin Burglar

### Publication Info

- Title: E2 Minigames
- Date (dd-mm-yyyy): 11-01-2011
- Source: https://web.archive.org/web/20110114225805/http://www.wiremod.com:80/forum/finished-contraptions/24316-e2-minigames.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The videos of the author are lost.

Since I haven't released anything in a while, I figured that I'd release some of my fun mini-games. These codes are not supposed to be amazing in any way, but they have been tested with 10+ people and actually have been surprisingly entertaining.

### Tag

Yep, good ol' tag. I've looked around for a bit, and to my surprise, I haven't seen this idea been actually made, so I went ahead and made it myself. The owner starts out as tagger, and to tag someone, you have to be within 200 units of them and pressing E while looking at them. When someone's tagged, there's a seven second delay until he/she can tag again. Also, it includes an AFK detector, so after a certain amount of time, a new tagger is randomly chosen.

### Box Game

In this game, a holographic box will be spawned within a random radius (which you can alter), with a low alpha, making it hard to see. The game is to compete with other players to locate this box. When a player finds a box, the box will turn completely opaque, everyone will be notified who found it, and a new one will be spawned. Typing `!scores` will print all of the players who are competing and their scores to your chat.

### Line Game

The line game is a sort of maze where your goal is to get the fastest time possible. You create a hologram track, and you have to run through the track in the least time. After the chip is spawned, pressing E somewhere next to it will create a hologram line. From there, pushing E again will create a line from the previous line to your aim position, and so on. When you're ready to try it, step on the E2, and the first line will turn green, follow it, and the second line will turn green, etc, until you finish, where you'll be notified of your time.

Alternatively, you can type `-random` in chat with two parameters. The first is the amount of lines you'd like it to spawn, and the second is the radius in which to spawn the lines.

### Flip it

The final game in this pack is flip it, where a grid of hologram circles spawns and your goal is to turn all of the circles green. Pushing E on any of these circles will "toggle" the color of the hologram and all 8 holograms around it from red to green and vice-versa. The board starts out green, and you can modify it to your liking.

When you're ready to play, type `start` in chat to play, or you can type `start player`, where player would be replaced with the name of someone that would play. If you choose the second option, and the player is taking too long, type `end` to return it to you. It should work in any orientation, but it occasionally bugs for some reason, so it works best when spawned at 0,0,0 or 90,0,0.

Also, at line 9, it should say "Cnt = 4". You can change this to whatever you like (if Cnt equals 5, it'd be a 5x5 grid, 6 would be a 6x6, etc.). Finally, typing `rand` in chat will randomize the colors of the circles (I'm not actually sure if it's possible to have an impossible arrangement of colors, I haven't seen one that's impossible yet, using rand, but I don't know).

Well that's really it for now, I'm currently working on another one that tops the rest (imo), but I've run into a problem that I'm having trouble fixing.

P.S. If you have another idea that you would like me to try to make, feel free to suggest it.
