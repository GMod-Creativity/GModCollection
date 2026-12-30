# Advanced Duplicator - Teleporting Chair

## Details

### Author

- Author: Magic21
- Aliases: Magic

### Publication Info

- Title: Teleporting Chair
- Date (dd-mm-yyyy): 25-02-2010
- Source: https://web.archive.org/web/20100714105137/http://www.wiremod.com/forum/finished-contraptions/18386-teleporting-chair.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It is for the first Advanced Duplicator. Right click in the chair to choose new places. It uses a hoverdrive controller, a pod controller and an E2 chip. The pictures of the post are lost.

**Problem:** Playing with friends in a big map, you find yourself a good little corner to hide in far from the eyes of your friends until you're done, but in an unfortunate welding accident you kill yourself! Now where was it you hid? Stop noclipping for 2 days to get back to your spot, use the teleporting chair instead!

**Solution:** (not much to look at)

**Use:** Dupe it at your spawn point, jump in and hit Mouse1. Take it to your hideout, jump in and click Mouse1. Then click Mouse1 again and it'll kick you out, and teleport back to the first location you set. Next time you die, jump in your chair, hit Mouse1 and it'll teleport to your hideout, kick you out and automatically teleport back to its initial location at the spawn.

File: `Teleporting Chair.txt`

**Potential problems:** I've only tested this on my own server as I don't really frequent online wiremod servers much, too distracting. I could potentially see server lag sending you back to location1 with the chair without dumping you out at location2 in time, so if that's the case change line 63 in the E2 from `timer("Jump", 300)` to a higher number.

Let me know if/how this works for you, if you decide to play with it. I've never actually made anything that's potentially useful in this game yet lol.

...and if you're wondering about line 16 in the E2, I tried to make it repaint the chair a random color each time it was duped so my friends and I could tell which chair was who's but it doesn't seem to work on an initial dupe, plus my friends haven't played in a while so I haven't had anyone but myself use it.
