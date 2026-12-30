# Expression 2 - setAng and setPos Turret.

## Details

### Author

- Author: x410x
- Aliases: Codec
- YouTube: https://www.youtube.com/@joshricker410

### Publication Info

- Title: setAng and setPos Turret.
- Date (dd-mm-yyyy): 08-03-2010
- Source: https://web.archive.org/web/20100706072441/http://www.wiremod.com/forum/finished-contraptions/18616-setang-setpos-turret.html
- Source: https://www.youtube.com/watch?v=6zEQHmKA7Tg
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It needs PropCore. The part "How To" is from the code of the author.

This is my first post of some E2 I've made, so please let me know if I've done something silly. I've commented most of the code to try and help others out who are starting with E2, even if it does use propcore.

What it does is kill wooden HL2 crates but at an incredible speed, about 15-20 crates a second. The video cuts off some of the ending but I think you will get the idea =). And sorry for the music, I didn't realize Fraps was recording it until it was up on YouTube lol.

### How To

Make the E2, then add a wire turret on the front. Can't find out what way is front? The red arrow on top points forward.

Then add a Ranger on the front as well, just make sure to set the range very high and have it output the entity it's hitting.

Take out your wire tool and wire "RangerEntity" to the ranger's "Entity" output.

Then just wire the turret to "Fire" on the E2.

Other inputs, giving mode a 1 tells the turret to fire if the ranger is hitting the target or not.  
And giving FireOff a 1 will keep the turret from firing or aiming. Giving TurnOff a 1 shuts down the E2 completely.

### Video

[YouTube - E2 setAng Turret.avi](https://www.youtube.com/watch?v=6zEQHmKA7Tg)

![image1](./image1.jpg)
