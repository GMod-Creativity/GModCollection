# Expression 2 - The PropCore turret

## Details

### Author

- Author: Treelor

### Publication Info

- Title: The PropCore turret
- Date (dd-mm-yyyy): 07-03-2010
- Source: https://web.archive.org/web/20100701163124/http://www.wiremod.com:80/forum/finished-contraptions/18600-propcore-turret.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

So, one day I decided that applyForce and applyAngForce was simply not enough for a low-lag solution to weapon turrets. I set out on a quest to find newer, better ways.  
In the course of 15 seconds, I found propcore, looked at the comref, found setAng and setPos, and decided that was enough. Don't have any pics - its just a 1x1 plate with a 0.25^3 cube hovering above it in my version anyway. I'm posting this just so that others may be able to learn from it, not as the next greatest thing (and, thankfully, because this isn't Facepunch, I won't be demonized for posting something that I didn't spend my entire life creating).

Incredibly short, averages 80 ops... and extremely accurate. Simply takes a vector to point at, a baseplate entity, and an entity to represent the turret itself. Parent weapons on to that, and wire their fire input to the FireOut on the chip. Automatically turns the turret off if its target vector is below its baseplate, so as not to kill itself.
