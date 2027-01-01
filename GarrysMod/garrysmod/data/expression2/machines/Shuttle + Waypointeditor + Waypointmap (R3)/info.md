# Expression 2 - [E2]Shuttle + Waypointeditor + Waypointmap (R3)

## Details

### Author

- Author: uke94

### Publication Info

- Title: [E2]Shuttle + Waypointeditor + Waypointmap (R3)
- Date (dd-mm-yyyy): 09-08-2011
- Source: https://web.archive.org/web/20130315104954/http://www.wiremod.com/forum/finished-contraptions/27052-e2-shuttle-waypointeditor-waypointmap-r3.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

Hello everyone,  
I will offer you my latest project: Download from garrysmod.org  
includes:  
-the E2 chips  
-5 waypointfiles(also the from the video)  
Because a picture says more than 1000 words i have 6040 for you(+ the pictires below)^^ The Shuttle:  
Follows the waypoints and stops at stations with waiting players or is a passenger presses the left mouse button.  
All seats which are welded to the shuttle will be checked for passengers and if they are pressing the left mousebutton.  
Only the passengers are able to see a holocolumn(cylinder) which shows the next station and if you will hold there(RED/GREEN coloured). The Editor:  
With this chip you can create/edit/remove waypoints.  
It saves the waypoints for a map in a .txt file to make it available on every server and every map(if created).  
If you save your map and you have a shuttle flying or a waypointmap it will send a signal to reset the chips(scope 0).  
Controls like in the Video but i have a lot more information about the chatcommands:  
To make the E2 know if you want to use a cmd type in front of the cmd: "! "; "/ "; ". " or " "(space) As in the chip but less colourful:'! new' OR '! n' to create a new waypoint'! selsect \<id>' OR '! sel \<id>' to select waypoint \<id>'! +' OR '! -' to selct the next(+) or the previous(-) waypoint'! newhold' OR '! nh' to create a new station'! edit' OR '! e' to toggle the edit mode'! delete' OR '! del' to delete the waypoints position'! station' OR '! st' to toggle if a waypoint is a station or not'! setpos' OR '! pos' to set the position of your selected waypoint'! save' OR '! s' to save the waypoints  
and '! help' or '! h' for the help ^^  
you can replace the "!" with the symbols above or leave it out  
i marked the cmds i use most(the rest i do with the moude and keys)  
The editor needs propcore enabled  
else mape an input: T:entity  
and comment the propspawn thing(#)  
or delte it (i tried #ifdef but doesnt for really) (fixed i got it to work with #ifdef...) The Waypointmap (aka roadmap):  
It shows you the waypoints connected to a roadmap, the stations(green dots), your current position(orange dot) and the position of your shuttle and its angle.  
You should connect the roadmap to an EGP emitter.  
I inproved the Map:  
Shows mapname and has a backgroud to see if youre looking into to the gmod sun and for better contrast  
To make your own things work with the Waypoints you need this code:

\####UPDATE: 1#### Download from garrysmod.org  
Changelog:  
-fixed all bugs i know  
Shuttle:  
-added indicator which shows if you will stop (and shows you where the front of the shuttle is)  
-you will hear a sound if a passenger presses mouse1 (so that you will stop at the next station)  
-the shuttle gives you feedback if you add or remove a seat(s) or add something else  
-now it drives and stops properly (tested on unsmarts, my and gmc server)  
Map:  
-turns the map properly  
-scales the background properly  
-shows how much passengers/seats are on(/at/in?) the shuttle (right above the shuttles symbol)  
-shows the number of waypoints and the owner  
Editor:  
-now you can create waypoints between existing:  
"! new +" creates after the selected waypoint  
"! new -" creates before the selected waypoint  
"! new \<number>" creates a selected waypoint at number "! new 14" will move the previous 14th waypoint to the 15th and createsa the new 14th at your mouseposition  
-updated helptext  
Feedback(hint):  
Indicator:  
Map title and Passenger/Seats:  
\####UPDATE: 2#### Download from garrysmod.org  
Changelog:  
Shuttle:  
-improved it a bit  
-i saw that it doens only let unnecessary stations out but the waypoint before too (fixed)  
Editor:  
-affiliated Divrans idea and improved the waypointeditor(Post #13 by Divran thank you very much for that)  
-disabled the holoshading to see them in dark tunnels + new sizes  
-added hovertext\* numbers to waypointholos  
-feedback if you use "! st" / "! station"  
\*it would also work if you dont have hovertext. it would not draw the text but the e2 would not crash Want hovertext? This file goes into 'wire/lua/entities/gmod_wire_expression2/core/custom/'  
Changes:  
Some notes:  
The waypointeditor will toggle a waypoint to a station with "! st" again to turn it back to a normal waypoint.  
It would take not much time to make a waypointmap.  
Dont forget to save!  
The shuttle will not cross stations if it would not stop at them.  
The E2s should work with every WireSVN server. (if not tell me please)
