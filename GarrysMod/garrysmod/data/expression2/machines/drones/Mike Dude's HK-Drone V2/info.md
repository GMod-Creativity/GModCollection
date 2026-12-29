# Expression 2 - Mike Dude's HK-Drone V2

## Details

### Author

- Author: Mike Dude
- Aliases: Blaylock1988
- Steam Profile: https://steamcommunity.com/profiles/76561197972933601
- YouTube: https://www.youtube.com/user/Blaylock1988
- Github: https://github.com/Blaylock1988

### Publisher

- Publisher: Catcher
- Aliases: Lua, WNxCatcher, Catchertehsaver
- YouTube: [https://www.youtube.com/@catcher.](https://www.youtube.com/@catcher.)
- Moddb: https://www.moddb.com/members/catchertehsaver

### Publication Info

- Title: Mike Dude's HK-Drone Version 2 RELEASE
- Date (dd-mm-yyyy): 13-03-2010
- Source: https://web.archive.org/web/20150525102617/http://www.wiremod.com:80/forum/finished-contraptions/18738-mike-dudes-hk-drone-version-2-release.html
- Source: https://web.archive.org/web/20150525102611/http://www.wiremod.com:80/forum/finished-contraptions/14208-mike-dudes-hk-drone-v1.html
- Source: https://www.youtube.com/watch?v=w78zQ1uqMkY
- Source: https://www.moddb.com/games/garrys-mod-10/downloads/my-adv-dupes
- Source Accessed (dd-mm-yyyy): 06-09-2025

## Description

> [!Note]
> This expression 2 is extracted from an advanced duplicator dupe.  
> Check the "adv_duplicator" folder if you want the whole contraption.

### HK-Drone Version 2 RELEASED!

<!-- Dupe Attached Below! -->

I made a new thread for the V2, for all of you that are tired of seeing the V1 thread come back again and again. Now the old thread can rest in peace.

This is the HK-Drone V2 Release. I did not intend to release this one yet, so I have not added some of the commands to it that I want. Also, the Expression 2 is EXTREMELY messy and has not been optimized or cleaned up at all. Please do not flame about how horribly coded it is.

[YouTube - Mike Dude's HK-Drone V2](https://www.youtube.com/watch?v=w78zQ1uqMkY)

![image1](./image1.jpg)

This version is controlled completely by chat commands. Listed below is a few of the commands:

### COMMANDS

```plaintext
/on
/off
/help
/follow <Player Name>
/stay
/aim
/target <Player Name>
/passive
/fire
/holdfire
```

You can find out the rest of the commands by checking it out.

### CREDITS

```plaintext
• Gunnanmon for his lead collision code
• Jadestorm215{JBC} for the anti flip idea
• Peewee 1112 for testing, moral support
• HaloGuy for help with the sounds
• Sieze for being target practice
• Jayg20769 for help with the turrets and competition
• Dmitriy for help debugging missiles
• Riosnyper for whatever it was he did
• Grunt (Frozen), Dav1d, and Disco Biscuit for help
• Viktor for teaching me the 'for loop' for the missiles
• Disco's Public Build server and the guys there
• WireMod forums and the people that helped here
• credit to the others that helped but I forgot their names
```

### NOTES

If the turrets spaz for you, then use your E2 stool and update the expression. You don't need the E2 code prior, just right click on the expression on the bottom and click upload and it should fix it.

Like I mentioned, I did not originally intend for this to be released in its current state, but I did it by popular demand.  
In the future I would like to remake it using quaternions and applyTorque. The turrets get stuck sometimes and get less accurate when the drone is moving a lot. The drone cannot make large changes in elevation while moving forward because it will fall over. It will pick itself back up when flipped over, but it is not the most stabile.

The missiles are an older, less effective code. I remade the missiles using quaternions and applyTorque, but I did not include that in this version (I like to keep the very best for myself :P). The missiles do not have an ops safety, if you spam too many missiles, the expression will go over the quota and die, this version has a limit of about 20 missiles at a time.

And please keep in mind that I wrote all of this code (missiles too) back in November.
