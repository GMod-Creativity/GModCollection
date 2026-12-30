# Expression 2 - [E2] - Mini Tank Chip V2

## Details

### Author

- Author: DJ Wolf

### Publication Info

- Title: [E2] - Mini Tank Chip V2
- Date (dd-mm-yyyy): 25-06-2013
- Source: https://web.archive.org/web/20150503140040/http://www.wiremod.com:80/forum/finished-contraptions/31914-e2-mini-tank-chip-v2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The pictures and the small pieces of code in between are not here, the full code has them too.
>
> 1. Place the chip on a prop
> 2. Wire `Pod` to the wirelink of an advanced pod controller
> 3. Wire `Camera` to the wirelink of a cam controller if you want to steer it from far away
> 4. Wire `Bomb` to the wirelink of an explosive if you want to blow it up
>
> Controls:
>
> - `W`, `A`, `S` and `D`: drive
> - `Space`: brake
> - `Shift`: go faster, `Alt`: go slower
> - `F`: jump
> - `R`: change the view, mouse wheel: zoom
> - Right mouse button: blow up the bomb
>
> The settings are at the top of the code, such as `Speed`, `BoostMulti`, `TreadColor` and `RunOnWater`. If it drives the wrong way, change `Orient` or `ReverseDir`.

First off I want to thank Badger130 for making his [Universal Tank chip](https://web.archive.org/web/2012/http://www.wiremod.com/forum/finished-contraptions/30349-universal-tank-chip.html) Which helped me wrap my head around moving props correctly, without having them spazz on the way. I have used one or two lines of his code in mine so again, Thanks so much.

Now. Presenting: DJ Wolf's Mini Tank Chip V2

Because V1 got corrupted.

So the other day (Like a month ago) I was searching for a way to make a sturdy, stable car. Knowing how GMod can be such a pain with welds, I decided to make an E2 for it. I had started out with making treads.

Now the wheels move, But I could not find a good way to make the Top and bottom of the treads move. I'm really hoping for some sort of material offset for holograms soon.

Anyway, first I had made the chip for the one phx prop in the above photo. But I soon changed it to fit all props, making the chip automatically orient itself to the longest dimension. You can still have it backwards. Say you want to use one of the couch props, It would automatically orient itself in the wrong direction. So I also added an option to choose the orientation yourself. Again, this works on **ALL** Props, though you may have to fidget with the settings.

Next, I tackled the movement. First was getting it to float. Naturally I used rangers for calculations. I decided to use the 4 wheel locations, instead of the 4 corners of the prop, to make it more realistic. (Like the treads were actually holding it up)

Also, because I didn't want to add too much lag to already laggy server, I added a limit to the wheels rotation. If your ping is > 100, they won't turn. You can still move, but there will be no animations.

Then if we are not on the ground. Or if we somehow flipped, lets flip ourselves over.

Now Camera, Start Up actions, and Sound. Everybody loves sound.

So now I'm done. Then I decide to release it so I changed most things to Presets that you can change.

File: `mini-tank-chip-v2.txt`

That's it. What do you think?

This is my first released E2, please don't yell at me if I did something wrong.
