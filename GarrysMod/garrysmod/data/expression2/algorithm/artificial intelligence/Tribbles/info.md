# Expression 2 - [E2] Tribbles V1

## Details

### Author

- Author: postman
- Aliases: [TBU-TEC] THE P
- Steam Profile: https://steamcommunity.com/profiles/76561197997916844
- YouTube: https://www.youtube.com/@blankrofl

### Publication Info

- Title: [E2] Tribbles V1
- Date (dd-mm-yyyy): 23-02-2011
- Source: https://web.archive.org/web/20110226114820/http://www.wiremod.com/forum/finished-contraptions/24997-e2-tribbles-v1.html
- Source Accessed (dd-mm-yyyy): 30-08-2025

## Description

<p float="left">
  <img src="./image1.jpg" width="500"/>
</p>

<!--
![image1](./image1.jpg)
-->

These are tribbles, they are tiny workers that's only goal is to travel to a tree, collect some wood, and deliver it to the mill.

mostly this project has given me something to do, but i like it, and i plan to improve it.

### requirements

```plaintext
• wire extras, and prop core turned on.
• wiremod
• holo model any turned on.
```

note: you need to spawn tribbles for it to work, their model is (the tiny sphere in phx misc.)
"models/hunter/misc/sphere025x025.mdl"

### Features

```plaintext
• tribbles will goto a tree, and take a piece of wood.
• then they roll back to the mill and place it in the mills "stock pile".
• it adjusts how many trees spawn based on the ammount of tribbles.
• other various things
• (they look kinda like round ants from above ^^)
```

**New features from V2(actually v6, but w/e)**  

```plaintext
• There is now 3 materials, wood, metal, and rocks.-
    `Quote: Make them collect metal too`

• Each material has its own set of "gibs" 
  (small thing that goes above their heads when they are done gathering)
  
• they now wait at the resource for 5 seconds(i think), before returning to the mill
  (they also have different tools, im aware a skill saw isnt very good for cutting metal XD)
  
• resources are randomly spawning, and timed
```

#### Things to add for v3 (planned)

Tribbles are controlled and spawned by the mill, you will no longer spawn them(this will use resources)
Other things can be made using the materials
Cleaner code perhaps, maybe not hitting 3500 ops with 10 resources and tribbles

### Notes

Dont spawn more then 20 of them for your own safety.(e2 crash)
the code isnt very well optimized.
(despite the fact it says V4 on the chip, its V1 release, ill be making it better and adding a purpose to it later.)

sorry, i dont have time for new pictures, but most of the new things are in the back end of the e2, rather then shiney things to look at ^^
