# Expression 2 - Simple 2-Way Teleport

## Details

### Author

- Author: DarthRiko

### Publication Info

- Title: Simple 2-Way Teleport
- Date (dd-mm-yyyy): 20-05-2010
- Source: https://web.archive.org/web/20141010235339/http://www.wiremod.com:80/forum/finished-contraptions/20163-simple-2-way-teleport.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

One of my friends requested I make a 2-way teleport for him. It took me all of 15 minutes to make this. It's two seats welded to hover drives that when you press a button or something, the player "teleports" to the other seat. Really all it does is switch the two seats, but it gets the job done. Note: I keep forgetting if it's called a hover drive or a jump drive, so keep that in mind when reading this. It's a fairly simple script, but if you need something like this, here it is.

You need to spawn 2 gps's and two hover drives. Wire the two Vec1/Vec2 inputs of the E2 to the two gps' vector outputs Wire the two hover drives' jump target vector inputs to the E2's two JTarg outputs. Wire the Jump inputs of the two hoverdrives to the E2's Jump output Weld or parent some seats to the hover drives. Wire the E2's Go to any thing that turns on and off, like a button. (I use an Or gate wired to two adv pod controllers linked to the seats) It's really simple, I don't expect much applause, but it might help a couple people.
