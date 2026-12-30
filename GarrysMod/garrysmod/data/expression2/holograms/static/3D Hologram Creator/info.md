# Expression 2 - BETA - 3D hologram creation program - Omi

## Details

### Author

- Author: OmicroN
- Steam Profile: https://steamcommunity.com/profiles/76561197978386457
- YouTube: https://www.youtube.com/@omicronium
- Github: https://github.com/OmicroNiuM

### Publication Info

- Title: BETA - 3D hologram creation program - Omi
- Date (dd-mm-yyyy): 08-11-2009
- Source: https://web.archive.org/web/20100630075153/http://www.wiremod.com:80/forum/finished-contraptions/15834-beta-3d-hologram-creation-program-omi.html
- Source: https://www.youtube.com/watch?v=H9epOgcIM0o
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: How to use it:
>
> - `Mouse 1`: grab and move a hologram
> - `Mouse 2`: move it along one axis
> - Hold `E` and move the mouse: turn it
> - `!new`: make a new hologram. `!undo`: go back a step. `!clear`: remove everything
> - `!save <name>` and `!load <name>`: keep what you make
> - Look at a hologram to see its number. `!commands` and `!listmodels` show the lists in the game

I've been spending a bit of time in thinking of things to add to my little program here. What this basically does is allow me to aim at and choose holograms. I can use Mouse1 to grab and move each hologram. I also can hold mouse2 and move them on separate axes designated by typing "!x", "!y", "!z".

I also coded the Use key to be used as a way of setting angles. You can look at an object and hold Use, move your mouse and the hologram will spin locally to the way you turned. You can use !snap ang 45 for a 45 degree angle snap, or !snap ang 22.5 for a 22.5 degree snap.

Commands that can be used in chat are...

```plaintext
!s up/down/right/left
!undo
!clear
!new
!model
!ang P,Y,R
!setang P,Y,R
!scale x,y,z
!scale x/y/z
!scale */aim
!nudge x,y,z
!color x,y,z
!color x/y/z
!alpha
!mat
!mat all
!clone
!center all
!center x/y/z/aim
!scaleall
!x/!y/!z
? Scale/Pos/Angle/Model/Material/Alpha
!snap
!snap slide/ang
!parent owner/e2/aim/holo # #/holo all #
!unparent
!save
!load
!listmodels
!commands
```

Here's the chip itself. It is a little sloppy looking because of the way I went about implementing things, but I'll clean it up when I've finished adding things.

**NOTE - CHANGE `O = findPlayerByName("omi")` to include your name**  
This feature was added so that I could allow other users to make something with my chip, if you do not want that feature, change it to `O = owner()`

File: `3d-hologram-creator.txt`

### Video

[YouTube - 3D hologram Creation Program](https://www.youtube.com/watch?v=H9epOgcIM0o)

![image1](./image1.jpg)
