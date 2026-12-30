# Expression 2 - P.R.A.C.S.K. V2 Beta

## Details

### Author

- Author: SinkableSea
- YouTube: https://www.youtube.com/@sinkablesea2634

### Publication Info

- Title: P.R.A.C.S.K. V2 Beta
- Date (dd-mm-yyyy): 24-06-2014
- Source: https://web.archive.org/web/20150304074056/http://www.wiremod.com/forum/finished-contraptions/33214-p-r-c-s-k-v2-beta.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Change `UsesArmor` in the code to choose if it needs armor.

Hiya all. So I've been getting a LOT better at E2 coding, and looking back at my old P.R.A.C.S.K. chip, with more experienced eyes, I could see that it was not as efficient as it should be, nor were certain parts of it working. So I decided to re-write it from scratch, and I'm proud to say, this one runs smoother, with less bugs, and is more efficient and easier to edit.

### Features

- A new input where you press a key (RControl by default) and it will toggle it. No wiring! Just press the button after it spawns!
- A new system that will let certain actions affect the camo in a certain way. For instance, Sprinting while standing up with the camo on will disable the camo until you slow down, and crouching and sitting still will even amp up the camo's effectiveness.
- Cut the amount of code needed for it to work nearly in half compared to the old one.
- Easier to read without all of those variables. (I'm also pretty sure half of them didn't do anything important too.)
- New (almost) universal weapon system that detects if you shoot. No more iron sight weapon bias, although grenades that use clips instead of storage will count as a gun and will need to be put in the exclusion list.
- (Actually working) and more realistic NPC behavior.

### Doohickies

- If you stand still with camo on, you are 75% invisible.
- If you run, you will be 100% visible.
- If you duck, you will be 100% INVISIBLE.
- If you move while ducking (unless holding alt to crawl slower) you will return to 75% invisible.
- If you shoot standing, you are 100% visible, 75% if crouched.
- You flare up if you take damage.
- Toggle in-code whether or not it requires armor. (If you disable it though, you will flare up if you take fall damage.)
