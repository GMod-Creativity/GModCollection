# Expression 2 - [E2] DahShield V1

## Details

### Author

- Author: DahSkraay

### Publication Info

- Title: [E2] DahShield V1
- Date (dd-mm-yyyy): 04-01-2014
- Source: https://web.archive.org/web/20140118113316/http://www.wiremod.com:80/forum/finished-contraptions/32559-e2-dahshield-v1.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: One more command is in the code: `!owner` gives the shield back to you after `!give`. Point a debugger at the shield to see more information.
>
> The LemonGate version is not in the post, and the screenshots of the post are lost.

Hi everyone.

I finally decided to post my first E2 on the forums.  
I've been debating on posting something or not, lacking inspiration or not being able to complete something entirely, or not being happy with it, I'm sure you know how it is.

But today I present to you: **DahShield**  
It is a E2 Shield that can protect you from ACF Weapons due to its mass of 50000.  
It follows you around, staying in front of your aiming direction.  
It also comes with a few other features.

### Chat commands

- !on - Turns the shield on, stays in front of you at all times.
- !off - Turns the shield off, hovers over your head until you need it.
- !semi-on - Turns the shield on only if you are moving or pressing the sprint key.
- !give - Give the shield to the Player you are looking at (You can directly be looking at the player with the shield Off or On).
- !col R G B - Sets the shield's color to the RGB values of your choice (By default the shield spawns with a random color each time).
- !randomize - Keeps randomizing the shield's color every tick (Trippy).
- !crash - 'Crashes' the shield, it basically makes it entirely stop working, no other command except !debug will work after that.
- !debug - 'Debugs' the shield, makes it work again after a crash.
- !commands - Gives you available commands in hints.
- !howto - Gives you more detailed information about the shield in chat.

### Features

- You can toggle cloaking to hide your player model, weapon, and Shield by pressing your Use key. (Note that you're not entirely invisible!)

- You can link a wire turret to the shield by linking the 'fire' input to the E2, and the Turret:entity from the system to the turret itself (create entity).

Once that is done, you should have the turret floating above your head, it will aim where you are looking at when the shield system is online. To shoot with it, press your Reload key, your shield will then come above your head while shooting. (If the turret doesn't aim properly, it means you have to unfreeze it)

- The shield also has a targeting system, aim at a player or NPC while the shield is in front of you and press Mouse2 (Right click on the mouse) to target that entity. A hologram will then appear above him/it. From there the turret will always aim at him/it and you can press Reload to shoot! Note that you can deselect your target by pressing 'Mouse2' anywhere else while looking at the shield. Also note that you can change target by simply clicking on another one, even if you already have a target selected.

- Do not worry about you getting attacked by ACF weapons destroying your props, this Shield has a Mass of 50000 which makes it very very resistant to ACF weapons, it is almost impossible to break.

### Additional Information

If you have any questions or requests make sure to let me know by replying to this post, and I would very much appreciate if you could give me your feedback.

Note that I'm French, and therefore if I'm making some mistakes in English that's probably why. (I think I've done a decent job though)

I am very open to suggestions, I'm very much aware that the code isn't really optimized to the max, but I did my best to make it as bearable as I could. I will keep improving on it and upgrading the versions as they go depending on the feedback, with a changelog on this forum post.

Like I've said before, this is my first release on here, so don't be mean :c.

I am going to try and make a version of DahShield in LemonGate, not sure if I will be able to, but I see no reason why.  
I'm fairly new to LemonGate but it really appeals me, so I will give it a shot!

### And finally, THE CODE!

### EXPRESSION 2

File: `dahshield.txt`

### LEMONGATE

COMING SOON!

### And.. The Changelog!

```plaintext
~V1.0.1d~
	-Made the turret be a tiny more accurate.
	-Made the turret become invisible when cloacking as well.
	-Made the targetting system not work when a turret isn't linked. (The red hologram will not work unless you link a turret basically)
~V1.0.1c~
	-Changed SideVel to work with local velocity (velL()) and not
	 world velocity (vel()). (Thanks to Divran once again).
~V1.0.1b~
	-Moved the functions inside the if(first()|duped()){} after Divran's advice.
	-Fixed a bug where the turret would still aim at the last target when untargetting.
	-Minor changes in the persist.
~V1.0.1~
	-Made the shield's owner's weapon become invisible when cloacked.
	-Minor fixes.
~V1.0~
	Release!
```

Hoping you'll enjoy it !  
~Skraay

PS: Any ideas on an E2 I should make and release? (Running out of ideas, you know that feeling when you have the right tools but not the imagination, that's my issue here )
