# Expression 2 - E2 Buddy!

## Details

### Author

- Author: Serberus7
- Aliases: Serberus

### Publication Info

- Title: E2 Buddy!
- Date (dd-mm-yyyy): 10-06-2011
- Source: https://web.archive.org/web/20110809083447/http://www.wiremod.com:80/forum/finished-contraptions/26161-e2-buddy.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The dupe that shows the wiring is lost, and so are the pictures. The names in the code show how the chips most likely go together. This is not tested in the game:
>
> - `ChatArray` of part 2 goes to `ChatArray` of parts 1, 3 and 5
> - `PlayerArray` and `PC` of part 1 go to part 4
> - `Quiz` of part 4 goes to part 2
> - `Mode` of part 3 goes to part 5
> - `E` of part 5 is the gun: wire it to the entity of the turret, and also `Turret` of part 3. `Fire` of part 5 fires the turret
> - `Attacker` and `Victim` of part 3 come from the damage detector, and `Latch` goes to the weld latch
>
> More commands: `!gun on` and `!gun off`, `!quiz on` and `!quiz off`, `!chat on` and `!chat off`. The quiz has 35 questions.

Ok so I have not played Gmod in a LONG time.  
So I have decided to finally release E2BUDDY!

Now since I have not played in so long I am unsure if this is still compatible with the current wiremod revision.  
I also have forgotten how to wire it up. It contains around 5 chips that all wire to each other.  
I do believe that I did make it a bit self explanatory though.  
If you would like to know the setup I know that the advance dupe I included may help, I do not have garrys mod installed otherwise I would include instructions for set up myself.

**FOR E2BUDDY'S CHAT FUNCTIONS TO WORK PROPERLY TYPE `wire_expression2_concmd 1` IN YOUR CONSOLE.**

Ok so e2buddy is a e2 friend that will follow you everywhere.  
He will work with you, Kill with you, PARTAY with you, talk with you, etc...

He will tell you all of his chat commands if you type !help

### He has a gun mode

He will aim where you aim, sit on your shoulder, and fire upon pressing the use key.  
This can be disabled/enabled through a chat command.

### He has a chat recognition chip

You say key words/phrases such as "NO U" and he will reply "NO U 2 U 2"  
This can be disabled/enabled through a chat command.

### He has a quiz mode

He runs a quiz game, asking questions.  
The person to get the answer right first receives points.  
This can be disabled/enabled through a chat command.

### He has three main default states

- Normal = Blue
- Little Helper = Green
- Defensive = Yellow
- Offensive = Red

While he is blue he will hover around you, if you target something he instantly becomes interested and targets it as well (little helper)  
While he is yellow he will become defensive, this means someone is targeting you. If they attempt to harm you (and they are not in noclip) he will ram them with all his might to defend your well being  
While he is red, he is very angry, this means you have died, he will then attempt to ram your attacker until he is dead.  
**These default states will require a damage detector and a weld latch to the world to work!**

### He can play music

Upon a chat command he will play music, it will be randomly selected from many different games.  
use !music

### He has a built in calculator

Use chat commands such as  
(ALL OUTPUT 2)

```plaintext
!calc add 1 1
!calc mult 1 2
!calc sqrt 4
!calc div 2 1
!calc sub 3 1
```

He has various trig functions as well  
These do not output 2, X represents an input number

```plaintext
!calc trig tan X
!calc trig sin X
!calc trig cos X
!calc trig arcsin X
!calc trig arccos X
!calc trig arctan X
```

### He has a GPS

just type !gps and he will tell you where you are standing

### He has a built in super grav gun

Right click any object (best to not use the grav gun for this)  
Then left click and watch it fly.  
If you use the grav gun itself, then the actual grav gun may interfere with the SUPAR GRAV GUN XD

Those are all the features I can remember, I'm sure there are more..  
I apologize for the lack of pictures, as I said I do not have garry's mod installed

The set up for the chips is in the Advance Dupe BUT THE CHIPS MAY BE OUT OF DATE IN THE ADV DUPE, so please update the chips after you have pasted it.

Credits 100% to me, this was a project I created myself a long time ago.  
Ask e2buddy who created him, he knows XD
