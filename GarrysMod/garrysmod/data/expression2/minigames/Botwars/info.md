# Expression 2 - [E2] Botwars!

## Details

### Author

- Author: Donkie
- Aliases: Donkasaurus
- Steam Profile: https://steamcommunity.com/profiles/76561197993138946
- YouTube: https://www.youtube.com/@dannnneman

### Publication Info

- Title: [E2] Botwars!
- Date (dd-mm-yyyy): 04-06-2011
- Source: https://web.archive.org/web/20110607183213/http://www.wiremod.com:80/forum/finished-contraptions/26109-e2-botwars.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: This is version 0.9, a beta. The example bot is in `shoot.txt`, and the chip loads that name first. Put it in `garrysmod/data/e2files/botwars`. The wirelink input of the chip is called `WLIn`. The screenshots of the post are lost.

I browsed FP one day, found the programming forum, and saw this thread: BotBattle Programming Game  
If you cba to read, it's a programming game where you program the AI for a tank bot, and its goal is to shoot down the other tank, it's a 1vs1 battle, and there is no user input throughout the battle.

So anyways, I've made this idea, but in E2. I've made my own coding language, which you could see a bit like assembly, with jumps and that stuff, but with if statements and cool stuff.

An example bot would look like this:

```plaintext
[#
Botwars example, by Donkie
04-06-2011
]#

#Code always starts at Init
:Init
jmp Attack

:Attack
	if EnemyDirTower > 1
		f_towerright
	else
		if EnemyDirTower < -1
			f_towerleft
		else
			f_shoot
		end
	end
	if EnemyDir < -1
		f_baseleft
	else
		if EnemyDir > 1
			f_baseright
		end
	end
	#Holy shit, we're damaged! Start kiting :/
	if SelfHP < 20
		jmp Kite
	end
jmp Attack


#This will face the tank towards the enemy, and will go in reverse away from him, tho, having a big distance is never good, as it decreases accuracy.
:Kite
	if EnemyDirTower > 1
		f_towerright
	else
		if EnemyDirTower < -1
			f_towerleft
		end
	end
	if EnemyDir < -1
		f_baseleft
	else
		if EnemyDir > 1
			f_baseright
		end
	end
	f_backward
jmp Kite
```

EnemyDirTower, EnemyDir, SelfHP is "get" variables, you CAN edit them, but it won't do any effect. The get variables are automatically set by the E2.  
**Shells do more damage when hit at the back of the enemy tank, compared to the front.**

### Variables

```plaintext
EnemyDir - Body bearing towards enemy
EnemyDirTower - Tower bearing towards enemy
SelfHP - Your own HP, in percent
EnemyHP - Enemy's HP, in percent
```

The syntax is very strict, it doesn't accept parentheses anywhere, just use spaces for arguments.  
If you do anything wrong, it should bash you back with some printspam.

### Functions

```plaintext
f_print - Prints the text into chat, ex: f_print woop this text is printed into your chat
Add a $ before a variable to print it, ex: f_print My HP is $SelfHP
f_sleep - Puts the execution into sleep for the first argument's amount of milliseconds, ex: f_sleep 1000, will make it sleep for one second
f_forward - Makes the bot go forward
f_backward - Makes the bot go backwards, this is half the speed of forward
f_baseleft/right - Rotates the body
f_towerleft/right - Rotates the tower
f_shoot - Shoots the cannon, 5 seconds cooldown
```

(f_ is for optimisation, saved about 200 ops lol)

### Operators

```plaintext
==
>
<
>=
<=
!=

=
+=
-=
*=
/=
%=
++
--
```

So yeah, I think you should get hang of the rest using the example.

I have no idea how an actual code language works, so my naming, and way of doing things might be completely wrong/fucked up, if it is, or you know a way to optimise it, (running at about 1k ops using the example), please tell.

### How to setup

At Line 27 in the e2, you'll see "Script = "\<something>"" that's your AIscript name, and it should be a .txt name in your data/e2files/botwars folder.  
Spawn the e2, spawn the other guys e2, wire up the wirelink of both e2's to the other e2, use adv wire tool and as the output have "link (wirelink)" Reset the e2's and you're good to go!

File: `botwars.txt`

**So yeah, share your thoughts, ideas, improvements, and your AI scripts if you want in this thread.**
