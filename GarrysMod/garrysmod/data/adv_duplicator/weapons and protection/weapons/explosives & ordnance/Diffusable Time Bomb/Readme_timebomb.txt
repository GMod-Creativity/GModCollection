///////////////////////////////////////////////////////////////////////////////////////////
/TTTTTTTTTT IIIIIIIIII MM      MM EEEEEEEEEE    BBBBBBB       OOOO    MM      MM BBBBBBB  /
/    TT         II     MM      MM EEEEEEEEEE    BBBBBBBBB    OOOOOO   MM      MM BBBBBBBBB/
/    TT         II     MMM    MMM EE            BB     BB   OOO  OOO  MMM    MMM BB     BB/
/    TT         II     MMM    MMM EEEEEEEEEE    BBBBBBBB   OOO    OOO MMM    MMM BBBBBBBB /
/    TT         II     MMMM  MMMM EEEEEEEEEE    BBBBBBBB   OOO    OOO MMMM  MMMM BBBBBBBB /
/    TT         II     MMMM  MMMM EE            BB     BB   OOO  OOO  MMMM  MMMM BB     BB/
/    TT         II     MM MMMM MM EEEEEEEEEE    BBBBBBBBB    OOOOOO   MM MMMM MM BBBBBBBBB/
/    TT     IIIIIIIIII MM  MM  MM EEEEEEEEEE    BBBBBBB       OOOO    MM  MM  MM BBBBBBB  /
///////////////////////////////////////////////////////////////////////////////////////////

By Calvin {KB} AKA Nutnoze


Extract to your garrysmod folder


Ok, PLEASE READ THIS OR THE BOMB WILL NOT WORK!!!

Advanced duplicator likes to blow bombs up immediately after you spawn anything with them if they're liked by wire to anything so...



YOU MUST NOCLIP INSIDE OF THE BOMB AND PLACE A WIRE FROM THE DYNAMITE STICK TO THE RED-COLORED GATE. 
There's no way to spawn it wired without it exploding, i'm sorry.





Fast instructions:
Wire the bomb up as instructed above
Hit the red "button"
Hit the "strange" side (Can't miss it)
Use your pistol to shoot the red "wire" to diffuse it






More detailed instructions and comments:

This bomb is built with diffusal in mind, so don't say 
"Well you could just make it without those bottles you can diffuse it with, and it would be more effective"

It's suppossed to be vulnerable, it makes placing it 10 times more fun because you have to try to place it somewhere it won't be found.


Instructions:
Hit the red "button" with a crowbar (any damage inflicting weapon works) to "arm" it. The indicator light should turn red.
(Bottle fragments may rattle around inside, call it a beeping sound, because all bombs have to beep while counting down :3 )
This will activate a 30-second timer. I would sudgest running like hell at this moment, lest the bomb be found or you be exploded.

The matte gray panel to the side of the activator button is the "accessable" panel
"Access" it with any NON-EXPLOSIVE weapon

You will see 3 wires you can "cut" by shooting with a pistol (crowbar tends to make multiple break for no apparent reason.)
Green: Explode
Blue: Explode
Red: Cut the connection to the timer. IT WILL STILL GO OFF IF YOU HIT THE GREEN OR BLUE WIRE.


Final notes:
The way I did many of the "breakable interactions" (IE: You hit an object and it does something) is so:
	Spawn any breakable object
	Put a constant value on it
	Link the value to any gate, I use a 1 value and a not equals gate on the fuses
The red wire actually has a small gate that does all the interactions to blow up the bomb on it.

The bomb will explode if hit with any other explosive (Duh, it blows up the blue and green wires, blowing up the bomb)
The timer WILL STILL KEEP COUNTING when you diffuse it. It just doesn't do anything when it hits 30
If you want to change the detonator time look inside for a constant value chip that has a value of "30" and change that value. (measured in seconds)

