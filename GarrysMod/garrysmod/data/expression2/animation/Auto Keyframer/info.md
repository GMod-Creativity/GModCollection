# Expression 2 - (E2) Auto Keyframer

## Details

### Author

- Author: Spoom
- Aliases: SpoomWolf, Spoon God
- Steam Profile: https://steamcommunity.com/profiles/76561197997700900
- YouTube: https://www.youtube.com/@IRASpoon

### Publication Info

- Title: (E2) Auto Keyframer
- Date (dd-mm-yyyy): 03-02-2012
- Source: https://web.archive.org/web/20120220145127/http://www.wiremod.com:80/forum/finished-contraptions/28627-e2-auto-keyframer.html
- Source: https://www.youtube.com/watch?v=G3L0ZGazN-M
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Choose with `Mouse 2`, but not while you hold the toolgun. The first ragdoll becomes the actor, the next ragdolls become the poses, and props become the positions. They all have to be yours. Press `R` to move the actor to the next keyframe. The speed goes from 1 to 10 and you can change it at the start of the code.

**Watch, and be amazed!** (Please?)

So after watching countless numbers of gmod videos lacking animation that wasn't full of jump cuts, physics workarounds or massive jump cuts between poses, I decided to make an E2 to make things easier.

So!  
You choose a ragdoll as an actor, and can make other ragdolls into poses you want the actor to do, in sequence. You can also set props for positioning and play and test the animation sequence in real time, at any time.

It interpolates between positions and poses (like keyframes) at an adjustable speed.

There are many chat commands, and it is possible to use chat commands on only one actor at a time when you have multiple chips spawned.

When the E2 starts, it will print some info to your chat, along with a number in blue between double ::'s. This number is unique to the E2, and you use it to specify that single E2 for your chat commands.  
Let's say you spawn it, and the number is :: 42 ::  
To give the E2 a chat command, you say:  
!42 \<command> \<parameters>  
...Without the \<> of course. Simple enough? It will also listen to !all so you can play or reset all the actors at once and test your scene in full.

Actual Chat Commands:

- **Command \<required parameters> [optional parameters]** - Description.
- **Lock** - Locks/Unlocks (You cannot select new keyframes while locked).
- **Unlock** - Unlocks (does not toggle) an actor.
- **Pause** - Pauses/Resumes. No force is applied to paused actors (Anti-lag).
- **Unpause** - Unpauses (does not toggle) an actor.
- **Reset** - Moves an actor back to keyframe 1.
- **Key \<keyframe>** - Highlights a keyframe, and makes the others transparent.
- **Highlight \<keyframe>** - Same as above.
- **Hide [keyframe]** - Hides the guides for the specified keyframe, else all keyframes.
- **Show** - Reveals all hidden keyframes, also undoes highlighting.
- **Unhide** - Same as above.
- **Play [speed]** - Moves the actor to frame 1 and plays through to the end.
- **Speed \<speed>** - Changes the speed of the animation - percent per tick.
- **Set \<keyframe>** - Moves the actor to the specified keyframe.
- **Rem \<keyframe>** - Removes the position and ragdoll from the specified keyframe.
- **Rem Key \<keyframe>** - Removes the ragdoll only from the specified keyframe.
- **Rem Pos \<keyframe>** - Removes the position only from the specified keyframe.
- **Remove ...** - Same as above.
- **Del ...** - Same as above.
- **Delete ...** - Slightly different from above, oh, wait, IT'S THE SAME!

### Video

[YouTube - Garry's Mod Keyframing E2](https://www.youtube.com/watch?v=G3L0ZGazN-M)

![image1](./image1.jpg)
