# Expression 2 - A simple E2 follower

## Details

### Author

- Author: N00bDud3
- Aliases: fireeater67

### Publication Info

- Title: A simple E2 follower
- Date (dd-mm-yyyy): 14-07-2009
- Source: https://web.archive.org/web/20150830050350/http://www.wiremod.com/forum/finished-contraptions/12113-simple-e2-follower.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The pictures of the author are lost.

**v6 is out!!**

This is a follower I originally built following the instructions found here: [E2 guide](https://web.archive.org/web/2012/http://www.wiremod.com/forum/wiremod-tutorials/9766-e2-guide-wip.html), and some instructions from Shoffing's Text Controlled Props. I then added some other functionality, such as a random colored light, and the ability to control it through the chat and even run console commands through chat.

I just spawn the next to smallest PHX plate I can find (the second plate in useful and explosive props), place the E2 on the left, Light on the right, Turret in the middle bottom, and Grabbers on the side of the bottom.

Light code was placed back in, and chinoto has optimized the code into v6!
### Commands
It's controlled through the chat, with these commands:
- `/start` = Starts the follower
- `/stop` = Stops the follower
- `/lighton` = Turns on a light show
- `/lightoff` = Turns off the light show
- `/me` = Targets owner and floats above head
- `/orbit` = Orbits around owner
- `/cross` = Follows crosshairs
- `/crossorbit` = Orbits crosshair position
- `/ent` = Targets the prop/ent you are looking at
- `/h height` = Sets the height of the expression
- `/target playername` = Targets the players name and follows them
- `/grab` = Grabs if targeting a prop/entity
- `/drop` = Releases Grabbers
- `/turret` = Fires turret for a short amount of time
- `/con command` = Runs a Console Command. Requires wire_expression2_concmd cvar to be set to 1
### Wiring
Just wire the light's RGB[VECTOR] input to L1[VECTOR], Turret's Fire to Turret, Grabber's Grab to Grab, and Grabber's Strength to Strength.
