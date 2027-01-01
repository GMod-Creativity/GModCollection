1st of all Thankyou for Downloading the Advanced TARDIS Controller v1.0! I hope you enjoy using it as much as I have enjoyed creating it :)
PLEASE NOTE: You need the Doctor Who pack 3 (SVN), PHX (probably the SVN) and Wiremod (Probably the SVN) for this to work.

The instructions below may get VERY tedious. This is because I am sick of noobs who don't know how to wire, besmirching the good name of decent addons by posting comments like 'BrOkEn' or 'DOESN'T WORK, CREATOR IS NOOB DERP DA DERP!!!!11!!one!!eleven1!'

QUICK REFERENCE TROUBLESHOOT: If any part of the addon becomes out of Sync, I.E the TV display, HUD, or mode are different to one another, just press 0 on your numpad to reset to 0 - this should fix the issue. I have no reason to believe that it ever would if people just leave it all alone, I have beaten this addon to a pulp chopping and changing components, and have never had the issue, but just in case, here is a potential solution.

INSTALLATION INSTRUCTIONS: 

1) Put the folder 'Advanced TARDIS Contoller' in your garrysmod>garrysmod>data>adv_duplicator directory.
2) Put the file 'input_manual_coordinates' in your garrysmod>garrysmod>data>Expression2 directory.
3) Put the file 'multiple_texts_on_wired_text_screen' in your garrysmod>garrysmod>data>Expression2 directory.
4) Keep this Readme somewhere safe, as it DOES have an answer for pretty much ANY ISSUE YOU COME ACROSS WITH THIS ADDON!!!

IN GAME SETUP:

1) Spawn an Advanced TARDIS Controller v1 by going into your menu, and in the 'tools' tab on the right, selecting Advanced Duplicator (normally the top tool in the consruction section) and placing it where you want on the map.

2) Go to the Wire Tab on the right of your menu and select Chip - Expression 2, (normally the second tool in the Wire - Control section) - From the new menu on the right you need to select input_manual_coordinates. (occasionally a bug with the menu in garrys mod requires that you now click on the Expression 2 option again before exiting the menu is possible)

3) Look in the bottom left hand corner of the Advanced TARDIS Controller you spawned. Down and to the right of the keypad, there should be a Chip marked 'Controller'with 3 Hazard wires branching out of it, to the 3 gates above. You need to now Shoot this with the E2 toolgun, loaded with the input_manual_coordinates gate, to update it. This will allow you to use Mode one, as the chip now belongs to you.

4) Go into your menu and select the 'Entities' Tab on the left. Under the 'Doctor Who' section, spawn a TARDIS.

5) Go into your menu, and select the Wire tool from the Wire tab on the right, (it should be near the bottom of the list, the 4th one down under the Wire - Tools section) And follow the instructions below:

6) left click the TARDIS when you see 'Dematerilize'. Now left click the Numpad on the Advanced TARDIS Controller and right click until you see 'enter' then left click on the numpad again to confirm the attachment. (Note, Enter is a personal preference of mine, feel free to wire it up to any of the outputs it just changhes what button you push on your keyboards numpad to activate the TARDIS engine. BUT DO NOT USE 0, + or - AS THESE ARE ALREADY IN USE BY THE ADVANCED TARDIS CONTROLLER!)

7) Right click on the TARDIS until you see 'X' - then left click on the TARDIS once, and then left click on Choice Gate X on the Advanced TARDIS Controller. Choice Gate X one of the three white gates on the device; the one on the far left, it should have 4 blue beams going into it. No confirmation is needed here, only left click once!

8) Right click on the TARDIS until you see 'Y' - then left click on the TARDIS once, and then left click on Choice Gate Y on the Advanced TARDIS Controller. Choice Gate Y one of the three white gates on the device; the one on in the middle, it should have 4 red beams going into it. No confirmation is needed here, only left click once!

9) Right click on the TARDIS until you see 'Z' - then left click on the TARDIS once, and then left click on Choice Gate Z on the Advanced TARDIS Controller. Choice Gate Z one of the three white gates on the device; the one on the far right, it should have 4 white misty beams going into it. No confirmation is needed here, only left click once!

10) (OPTIONAL BUT RECOMMENDED - THIS ALLOWS YOU TO USE MODE 2) Go into your Props tab on the left, and spawn a Sonic Screwdriver (sonic_screwdriver.mdl) found in your Doctor Who Section. (The prop is normally the 6th one alond in the top row of props in this section)

11) (OPTIONAL BUT RECOMMENDED -THIS ALLOWS YOU TO USE MODE 3) Go into your Props tab on the left, and spawn a 2x2 plate (plate2x2.mdl) found in your [PHX] General Construction Props section. (The prop is normally the 4th one along in the 7th row down in this section)

12) (OPTIONAL BUT RECOMMENDED -THIS ALLOWS YOU TO USE MODE 4) Go into your Wire tab on the right, and find the 'Target Finder' tool (near the top of the list, 3rd one down under the (Wire - Beacon section) - In the Target Finder menu to the right, make sure the ONLY Box checked is 'Target players' (normally the top box), set 'Maximum number of Targets to track' to 1 and 'Max number of bogeys (closest)' to 1. Set the Minimum range to 1, and the Maximum range to 999999 - this should cover the entirety of most maps, but some of you may prefer to restrict it's range, that's fine :) Now make sure that Your player Name (or the name of the player you want to track) is in the 'Name Filter' Box and that all other boxes are blank, reclick Target Finder in the list of tools (to fix a bug with the garrys mod menu), and follow the instructions below:

13) Towards the bottom of the Advanced TARDIS controller, you should see 3 blue and greyish devices wired up to the hula girls with rope. Update the one on the far right with your new Target Finder settings.

That's All for Setup! You are now ready to go off on an adventure in your New(ish) type 40 TARDIS! :D

DIRECTIONS FOR USE: NOTE (some of the Above information may be repeated in here, for clarification purposes)

CONTROLS: Use the '+' key on your keyboards numpad to cycle up through modes 1-4 (this cycle repeats e.g: 1,2,3,4,1,2,3,4 e.t.c.)
          Use the '-' key on your keyboards numpad to cycle down through modes 1-4 (this cycle repeats e.g: 1,4,3,2,1,4,3,2 e.t.c.)
          Use the '0' key on your keyboards numpad to reset the mode cycle to 0, Thus activating Mode 0! You an leave mode 0 by pressing '+' on your           numpad to reach mode 1, or '-' to reach mode 4, and cycle through modes 1-4 again.
          Use the 'Enter' key on your keyboards numpad to activate the TARDIS engines and teleport to the destination coordinates! (NOTE: Some of you           may have wired 'Dematerilize' on the TARDIS to a Key other than 'Enter' - In this case whatever key your wired it to will activate the TARDIS           engines)

MODES OF CONTROL:

1) Manual Coordinates Mode. At any point in gmod, open your chat box (default y) and type !set x,y,z - replacing x with your chosen x coordinate, y with your chosen y coordinate, and z with your chosen z coordinate. This will then set the manual coordinates to these coordinates, and store them until !set is used again. Minus numbers can be used by adding a dash (-) in front of the number, so example: "!set 23,1925,-144" - Hit enter and the coordinates will be set to X = 23, Y = 1925 and Z = -144 (It's good to note at this time that -144 is the Z coordinate you want if you intend to land on the grass floor of gm_construct) At all times in Mode 1, the X,Y,Z coordinates are displayed on the HUD, but you can also type "!get" into the chatbox to recieve a message telling you the currently stored coordiantes. Credit to Divran here for creating the E2 gate making this input system possible. PLEASE NOTE: "!set x,y,z" and "!get" are case sensitive, no capitals please, and no spaces before or after the commas setting each coordinate.

2) Sonic Screwdriver Mode: Simply Spawn a Sonic Screwdriver (sonic_screwdriver.mdl) prop from your Doctor Who model pack (no there is no entity you are missing out on, seriously, just a simple prop!), stick it somewhere on the map and away you go! the TARDIS will teleport 100 units to the X of the Sonic Screwdriver, to avoid collision, this way you can step out and pick it up straight away, no moving the TARDIS which is on top of the Sonic Screwdriver!

3) Home Mode: Simply Spawn a 2x2 plate (plate2x2.mdl - it's a flatish white plate made up of squares) from your PHX Pack (PHX General Construction Props menu) and place it somewhere on the map. This mode works great for bases/a quick return mode, It is designed in mind that you don't move the plate (although this won't affect opertation if you do) and this way always have a quick return home, as the TARDIS will teleport right ontop of the pad!

4) Player Mode: This is the mode that requires MINIMAL wire knowledge to use, please don't whine and say you don't know how to wire, because quite frankly you're not trying. It is this simple. Go to your Wire menu and select 'Target Finder' found in the Beacon Category. In the setting make sure the ONLY box ticked is the box 'Target Players' box (often the paint Target box is ticked by default, check it) and In Name Filter type the name of the player you wish to be able to teleport to (this can include yourself and is useful for bringing your trusty Spaceship to you!) - Once this is done, and you have set the desired/appropriate range (distance), set Max Targets to 1, and Max Bogeys to 0, you are then ready to let her rip! The TARDIS will teleport 100 units to the X of the chosen player to avoid collision.

5) MODE 0: DEFAULT MODE. This mode is accessible when using the reset command (pressing 0 on your keypad) This resets the Mode counter to 0 (otherwise it will cycle up/down through modes 1-4 so 1,2,3,4,1,2,3,4 e.t.c.) Mode 0 is the TARDISes emergency mode, it sets the target coordinates to 0,0,0. Please note that these Coordinates are often Highly unstable, and should only be used in emergencies such as a quick escape when you are trapped on a Sontaran ship! Cycling up and down will bring you back into the modes 1-4 loop, It is reccomended you use modes 1-4.


IMPORTANT DISCLAIMERS AND TIPS FOR USE:

1) THIS IS UNTESTED IN MULTIPLAYER MODE! The reason I say this is because the TARDIS works for you. You setthe command, you spawn the sonic screwdriver and the home plate, you set your name to the player target in single player. In multiplayer, this won't break as such, but is open to interference from other players. This will be explained below.

2) To use Mode 1, you have to update the E2 Gate in the bottom left of the device yourself (the code will be provided), as each gate only works with it's owner, to prevent sabotage by somebody else setting your manual coordinates.

3) Mode 2 Uses a Target finder - If you spawn more than one Sonic Screwdriver prop (sonic_screwdriver.mdl) It will simply lock on to the closest one to the Target finder itself. Again, if you have other players on a server spawning the prop, you may end up teleporting to one of these instead. I am looking into a theoretical fix for this already.

4) Yes, It's annoying that the player target mode requires you to update the Target Finder, but at the moment I am getting v 1.0 out. I am hoping to fix the issues I'm listing here 1 by one and release a few more versions. Once it is issue free, I a planning to release 2.0 which will incorporate the whole functionality into a more realistic gameplay mode using buttons, not the numpad, mounted on the TARDIS console, so players can get a more role-playing feel to using the TARDIS. This version will have a special surprise for you all, but this probably won't happen for a few months yet!

5) Yes, Mode 0 is intended, I did at one point have it just using modes 1-4, but I like the idea of having Mode 0, with coordinates 0,0,0 - adds to the TARDIS' (de)functional reputation :) Feel free to modify it if you wish to avoid using mode 0 when resetting, that's up to you however, I think it works flawlessly like this and adds that classic TARDIS charm!

6) The HUD may occasionally screw up the order in which it displays the X,Y,Z coordinates for each mode, so it might end up displaying downwards in the order of Y,Z,X or something retarded, and sometimes it may stick the TARDIS mode display lower down in the list too. This is annoying, and for anyone reading this: the fix is NOT to just change the X and Y configuration in the HUD indicator settings, as this moves the entire wire HUD to the new location, not just the one you intend to move, you don't even have to update a node, it just does...

7) You need The following for this to work: Wiremod (it probably needs to be the SVN) PHX Storms (again, SVN preferred) and the Doctor Who pack (probably pack 3, or the SVN)

8) I just had a thought, This will be an Adv. Dupe, I don't know if it will save the E2 gates. If not I have included the E2 files, and these need to go into garrysmod>garrysmod>data>Expression 2 (I think, I'm at work at the moment and can't check the filepath) - I will release detailed instructions in the proper readme that will be included in the pack.

9) Controls are: Change mode up 1: "+" on your keypad. Change mode down 1: "-" on your keypad. Reset Mode count (accessing mode 0): "0" on your keypad.

10) To Wire up the TARDIS - You will see 3 choice gates. They are labelled as such in game with easy to follow instructions, but still for the wire apprentices: Spawn the TARDIS found in entities, and get the Wire tool out. Right click on the TARDIS to cycle through the options. Find "X" and Wire it to Choice gate X, no need to confirm attachment to output so be careful here. then wire Find "Y" on the TARDIS and wire that to Choice gate Y. Then Find Z on the TARDIS and wire it to Choice Gate P. (naah just kidding, Choice gate Z :P) Then for Dematerialize, Wire that from the TARDIS to the Numpad in the bottom left of the Advanced TARDIS controller. You will need to confirm what to assign it too. I don't reccomend +, - or 0 as these are used by other processes and as a result will conflict. I myself wire it to Enter. Whatever button you choose to wire it too, press that, and the TARDIS will teleport, TARDIS style to the coordinates currently set in whatever mode you are in! It's that easy, and All wire components are named with a brief description of what it does for ease of use, some with instructions.

11) Please Don't reupload it (when I get round to uploading it) Feel free to modify it to suit your needs, but for now at least, I'd rather that if you did this, you keep it to your server/game, as I don't want 7 different versions appearing on garrysmod.org saying things like "This one takes out mode 0 incase you don't want it" and "this one spawns a chicken npc when you teleport in mode 2" and stuff like that.

12) Having said that - Be creative! this Adv. Dupe also doubles up as a great method for learning some of Wire, as it uses a few of the simpler gates, and explains why. Feel free to add in modes, one way around updating the player target finder is to have one mode per player, so mode 4 is you, mode 5 is your friend, mode 6 is some mingebag e.t.c.! You still have to update them at the start, but it makes it easier. Likewise, add in modes to teleport to different models, or if you don't want the Sonic Screwdriver mode, change it to a model/other target you do want! But remember - please don't reupload your changes, as I plan to work out the issues listed and release more versions.

13) some of you may not like how much functionality this has. I know I faced difficulty in deciding the modes, "Is it too powerful to find ANY player, ANYWHERE?" "Could the doctor teleport to his Sonic Screwdriver?" The answer to that is yes, he could, but again, changing the model mode 2 targets (or adding in more modes) could become too powerful, and add in functionality the TARDIS never had. Please, I want YOUR feedback on this, either in the Doctor Who thread, or PM me on Facepunch (Username GLaDOS MkII). Let me know if you find any errors, bugs, you have a suggestion to add something too it, or would rather see part of it go. Your feedback is important to me, this is my 1st project and I hope to be able to contribute alot more to the Doctor Who pack. 

