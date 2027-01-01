# Expression 2 - E2: Radar 3D

## Details

### Author

- Author: chinoto
- Steam Profile: https://steamcommunity.com/profiles/76561197994454070

### Publication Info

- Title: E2: Radar 3D
- Date (dd-mm-yyyy): 17-11-2008
- Source: https://web.archive.org/web/20151127104430/http://www.wiremod.com:80/forum/finished-contraptions/7146-e2-radar-3d.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

This is an upgrade to my previous http://www.wiremod.com/forum/contrap...holoradar.html (made with E1). To make it work just connect E2.TE to TargetFinder.Entity, connect TargetFinder.Nexttarget to E2.Next (makes the radar able to display several targets at once, but target finder max bogeys must be set to 30 or else it will only display the two closest targets), connect Holoemitter: X Y Z to E2: XO YO ZO. If you want a detailed radar (different colors for different entities) then spawn one of the radar expression and wire it as before, then spawn another with CT=2 (inside the expression) and connect E2B.CV to E2A.Center then wire the rest up as normal (seperate target finder and holoemitter of course).  
I will put up a picture and possibly a video sometime.

If you don't want to use a hologrid then replace the last 4 lines of code with this:

DV=(TV1-CV1)\*0.02  
XO=DV:dot(entity():right())  
YO=DV:dot(entity():forward())  
ZO=DV:dot(entity():up())  
To Azrael: I clicked on submit post before I was done, then edited my post to say it was incomplete, but I wasn't very descriptive.
