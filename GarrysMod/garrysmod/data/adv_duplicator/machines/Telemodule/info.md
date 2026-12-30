# Advanced Duplicator - The Telemodule

## Details

### Author

- Author: SuperLlama
- Aliases: Super Llama, SuperLlama53
- YouTube: https://www.youtube.com/@SuperLlama53

### Publication Info

- Title: The Telemodule
- Date (dd-mm-yyyy): 20-04-2009
- Source: https://web.archive.org/web/20110523160046/http://www.wiremod.com/forum/finished-contraptions/9831-telemodule.html
- Source: https://www.youtube.com/watch?v=IGVK7cJHX10
- Source: https://garrysmods.org/download/5549/adv-dupe-pack-1zip
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It is for the first Advanced Duplicator.

Thought I'd post a contraption that I made a while back and have loved ever since.

**THE TELEMODULE.**

Here is the info I posted on garrysmod.org:

This compact machine solves all of your teleportation needs, and is immensely useful on huge, intricate maps like wireconstruct, especially on servers without noclip.

It is chat-activated, and only works for the spawner (so other people will have to ask you to send them places :P)

It has an auto-grabber on the top, which you can attach a chair to to teleport players. Say "drop cargo" in the chat to release it and put something else on the grabber. For something to register, it must touch the ranger and the grabber at the same time. As soon as it does, it becomes attached and cannot be removed without your order.

Anything in the grabber will teleport with the machine. You can teleport multiple objects by spawning a tarp and welding everything to it, and grabbing the tarp.

### COMMANDS

All commands are case-insensitive.  
Some commands allow punctuation, and a few have different ways to say each command.

### MARKING LOCATIONS

- this is \<location>
- here is \<location>
- I am at \<location>

Use one of these commands to tell the module to remember an area. For example, if you stand at the spawn area, and say "this is the spawn area." it will mark the location as "the spawn area."

### TELEPORTING

- teleport to \<location>

Use this command to teleport the module and anything it's holding to a previously saved location, player, or coordinates.  
Examples:

- "teleport to the spawn area." teleports the module to previously saved location "the spawn area". This is the same as "TELEPORT TO ThE SpAwN ArEa!".
- "teleport here" teleport to your location - gives you 2 seconds to step out of the way.
- "teleport to Mr Noob" - teleports to the location of player "Mr Noob". Gives him 3 seconds to step out of the way.
- "teleport back" - teleports back to where it was. This doesn't work when you first spawn it, since it didn't record that as a teleport.
- "teleport to 35, 48, 27" - teleports to the coordinates (35, 48, 27). Note that you cannot teleport to the origin (0, 0, 0) because it thinks it is a null vector.
- "teleport there" - not to be confused with 'teleport here', this command teleports to the last mentioned location ("where is \<location>", "how do I get to \<location>", or "this is \<location>" can be referenced). For example, "where is the spawn area?" "teleport there", or "how do I get to Mr Noob?" "teleport there".

### CARGO HANDLING

Any of the following chat strings will cause it to release the grabbing mechanism:

- release grab
- release grabber
- release cargo
- drop cargo

Once dropped, a new prop can be placed on the grabber. Sometimes you have to touch it to the grabber, move it away, and touch it to the beam again, to reset it. Sometimes the beam will stay red, like if you attach a prop and then undo it. The grabber still thinks it's holding something, so tell it to drop the cargo before adding something else.

### ERASING LOCATIONS

Sometimes you might accidentally tell it a location that you didn't want to.  
If this happens, simply say "forget about \<location>", and it will erase it.

```plaintext
Super Llama: this is so much fun!

saved location 'so much fun'.

Super Llama: uhh

Super Llama: forget about so much fun

nullified location 'so much fun'.

Super Llama: lolol
```

### GETTING COORDINATES

To find the coordinates of anything, type "where is \<location>?". The ? is optional.  
Example:  
"where is the spawn area"  
"-240.35, 1053.73, -350.87"  
"where is Mr Noob?"  
"-65.2, 5874.25, 0"

### FINDING THINGS

The telemodule has the ability to point a laser at the location of something, as well as print the bearing and elevation of the point. To do this, type "how do I get to \<location>?". Again, the ? is optional.  
Example:  
"How do I get to the spawn area?"  
"bearing: 5.43"  
"elevation: 21.14"

"How do I get to \<my name>?" will cause it to point a laser at your face.

"How do I get to Mr Noob"  
"bearing: 1.97"  
"elevation: 8.02"

Have fun with my module, I use it plenty and I hope it is of use to you.

### Video

[YouTube - Garry's Mod: The Telemodule](https://www.youtube.com/watch?v=IGVK7cJHX10)

![image1](./image1.jpg)
