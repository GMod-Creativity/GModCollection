# Starfall - [Starfall] GmodVision [AI]

## Details

### Author

- Author: Xviper_12

### Publication Info

- Title: [Starfall] GmodVision [AI]
- Date (dd-mm-yyyy): 24-08-2012
- Source: https://web.archive.org/web/20121114164107/http://www.wiremod.com/forum/finished-contraptions/30434-starfall-gmodvision-ai.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The video of the author is private now.

**GModVision** - This project of mine started off as just a play around with Starfall and the trace library, (**thanks to cenius for the "camera" example**) but it soon started to take shape into computer vision, albeit not as advanced as some of you may think.

Essentially, this chip will ray trace a scene in XY resolution, it will use cosine shading (Dotproduct of the SunDir and Trace hitnormal). It combines this with the trace fraction to the target, to eliminate any blind spots where things might not be picked up due to colour being the same.

The chip then uses the concept of background subtraction, it fully renders the scene on chip initialise, then stores this permanently in the background data store array. This will be used extensively in detecting if anything has changed from the still, by calculating a colour value based upon the shading mentioned above, it uses this value and compares it against the stored value for that cell in the still frame. If they differ, then it colours the cells in orange, and outputs the ray hit position for other ents to pickup and use.

Below is a video briefly demonstrating its speed and efficiency as well as the ability to add and remove digital screens for DISPLAY ONLY, on the fly.

By all means this is NOT perfect, nor am I at University studying computer vision, this was simply my attempt at making a non-cheating AI in garrysmod, using no self-aware functions.

If any more explaining of the code is required feel free to let me know. The turret used in the video will NOT be provided, as it is NOT mine. If you are competent with E2 you would be able to take the Ray Hit Pos as a world vector and use it to make whatever you want.

If it's possible I may try to make the chip recognize objects as a cluster, and do predictions upon them. But I doubt the power is there, not to mention the knowledge.

I haven't noticed a Starfall section, so if this is in the wrong section, I apologize, I know Starfall is only in Beta and that not many people know of it, hopefully this can add to its reputation by showing its amazing power.
