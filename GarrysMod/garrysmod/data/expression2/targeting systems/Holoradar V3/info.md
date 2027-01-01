# Expression 2 - Holoradar V3

## Details

### Author

- Author: chinoto
- Steam Profile: https://steamcommunity.com/profiles/76561197994454070

### Publication Info

- Title: Holoradar V3
- Date (dd-mm-yyyy): 15-01-2009
- Source: https://web.archive.org/web/20100701210418/http://www.wiremod.com:80/forum/finished-contraptions/7838-holoradar-v3.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

I have included a duplication if you want to skip everything else... My first http://www.wiremod.com/forum/contrap...holoradar.html included way too many extra expressions and required hologrid. My second http://www.wiremod.com/forum/contrap...-radar-3d.html had to be used with a hologrid too, caused confusion with so many unused inputs, and moving the radar's center didn't work (didn't bother testing before posting). My newest holoradar does not require a hologrid because it uses directional functions and dot product to align itself with the world, it also makes use of wirelink to make wiring quick and simple, while also getting information about the holoemitter so that when in any orientation it will still work perfectly. To make it work spawn a target finder, the expression, and a holoemitter. Wire E2:TE[ENTITY] to TargetFinder:1_entity[ENTITY]. Wire TargetFinder:NextTarget to E2:Next. Click the Holoemitter with the E2 Wirelink gun found in Wire - Tools. Wire E2:Holo[WIRELINK] to Holoemitter:link[WIRELINK]. Read the comments in the expression, they may help. If you need to use XYZ then use the expression below to turn it into a vector. (I think the vector gates have gone mainstream svn) Put this in the center of a room or map and then connect it to TV of a Holoradar expression to make a holomap. To those that want colorcoded radars, change CT to 2 on all but one of the expression, then wire CV[VECTOR] of all with CT=2 to CV1[VECTOR] of the one with CT=0, everything else is wired as normal. The pictures below use the same method. You can also change CT to 1, connect CE to a target finder locked onto yourself, wire everything else as normal, and have a radar that follows you, though it will require tweaking for practical use since pos() targets your feet. Representations of my targets. Green=Player,Red=NPC,White=Prop,Yellow=Vehicle. The actual targets. Me hiding under the holoemitter Proving that they can be at any orientation or place and still work together. (The white one is the center for the rest) Thanks to funefarm for helping me make the rocket pictures. A holomap of gm_construct using 2 Surroundings expressions. (One for main area, the other for the room that leads to color and dark rooms)
