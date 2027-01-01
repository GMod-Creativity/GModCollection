# Expression 2 - HMS Grand Central Assault Frigate and Spacebuild Battle Compilation Video

## Details

### Author

- Author: Paper Clip
- Aliases: glmcd, glmcdona21, glmcdona
- Steam Profile: https://steamcommunity.com/profiles/76561197990877852
- YouTube: https://www.youtube.com/@glmcdona21

### Publication Info

- Title: HMS Grand Central Assault Frigate and Spacebuild Battle Compilation Video
- Date (dd-mm-yyyy): 30-01-2011
- Source: https://web.archive.org/web/20140306075018/http://www.wiremod.com:80/forum/finished-contraptions/24618-hms-grand-central-assault-frigate-spacebuild-battle-compilation-video.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

Battle Compilation Video  
Credits  
Junk by Dr Jones  
Double Junk by Dr Jones  
HMS Central by Paper Clip (me)  
HMS Portal by Paper Clip (me)  
Yar-de harr harr by Psi-Xi 7  
Exploration I by Agemennon  
Raptor by Rema  
Ripple I by 100  
Miniprise by Uncivilized Frog  
Diaspora Spacebuild 3 Server  
Diaspora ? View topic - SVN Links, Map Links, and Server Info  
Thryst by Roger Subirana Mata  
Screenshots  
Introducing the HMS Grand Central Assault Frigate:  
And all the spaceships featured in the battle video:  
and a junker fail battleship I just built:  
HMS Grand Central Flight E2  
Controls:  
W,A,S,D: Pitch and Yaw  
R: Hold this to auto-roll the ship to be level with the world.  
Space: Fly forwards.  
Mouse: Look  
Wiring Instructions:  
Step 1: Place an Adv. Cam Controller and Adv. Pod Controller. Link both of these to your seat.  
Step 2: Wire up the e2 inputs as follows:  
- Input SeatLink:wirelink wires from your seat.  
- Input MainLink:wirelink wires from the main prop on your spaceship. Everything should be parented to this prop.  
- Input W, A, S, D, R, Alt, Space wires from an Adv. Pod Controller linked to your seat.  
Step 3: Wire up the Adv. Cam Controller inputs as follows:  
- Output C_Pos, C_Ang, C_En, C_Parent go to cam controller inputs Position, Angle, Active, and Parent respectively.  
Step 4: Update the e2 by placing the e2 on top of the existing e2.  
Step 5: Your ship may not fly right. You will have to fiddle with lines  
- Line 70: This controls how W,A,S,D pitch and yaw your spaceship. You may have to change the numbers 10000000, and change the axis the force is applied. ei from ang(100,100,0) to ang(0,100,100).  
- Line 71 & Line 166: You can change that constant to control the angular friction of the spaceship. Keep the values on these two lines the same.
