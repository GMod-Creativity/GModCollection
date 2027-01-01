# Expression 2 - AntiNoclipWorld - Prevent players from noclipping off map!

## Details

### Author

- Author: NikoKun

### Publication Info

- Title: AntiNoclipWorld - Prevent players from noclipping off map!
- Date (dd-mm-yyyy): 06-01-2010
- Source: https://web.archive.org/web/20100714094929/http://www.wiremod.com/forum/finished-contraptions/17144-antinoclipworld-prevent-players-noclipping-off-map.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

This is an Expression 2 for admins, which should keep players from noclipping off map. It's actually a rather simple bit of code, and it doesn't always work perfectly, but I've found it to be a very useful tool. Maybe some people remember the old ULX plugin Uclip? If you don't, it was a tool many servers used to use to prevent players from noclipping out of world, or noclipping through walls and such. Course, it was a little more advanced than that, as it also worked with prop protection. Unfortunately that plugin stopped working a while back, due to one of Garry's updates. Anyway, I figured I could recreate that plugin in E2. At first it simply sent people back to spawn, if it detected them off map, but that was way too annoying. So a clever friend (MMavipc) reworked it, to teleport players to the spot where they first clipped out of world. This change makes it seem as if the player is simply being "pushed" back, when they try to noclip off map. I touched up the code a bit more, and tried to limit the find functions to prevent lag.. So now I think it's worth sharing here. IMPORTANT NOTE: This expression REQUIRES Unsmart's custom function e:tele(v) AND that you are an Admin on the server. Otherwise it wont work. The E2 wont restrict admins (you) from noclipping, so if you want that for some reason, just remove the "& !P:isAdmin()" part, at around line 15. Here's the E2 code:

As always, give credit when due.. And suggestions/improvements are very welcome! Enjoy! Also, here's that custom function in an easy addon format, if you don't know where to get it.
