# Expression 2 - [E2] Rubiks Cube

## Details

### Author

- Author: zavaboy
- YouTube: https://www.youtube.com/@zavaboy

### Publication Info

- Title: [E2] Rubiks Cube
- Date (dd-mm-yyyy): 09-02-2011
- Source: https://web.archive.org/web/20110212165043/http://www.wiremod.com:80/forum/finished-contraptions/24776-e2-rubiks-cube.html
- Source: https://web.archive.org/web/20110212165043/http://zavaboy.com/gmod_wire_e2_rubikscube_by_zavaboy.txt
- Source: https://www.youtube.com/watch?v=AjcWpWHUO3w
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Version 1.1 is from the topic and version 1.2 is from the website of the author. The website that solves the cube and the automatic update may not work anymore.
>
> The code of the author adds:
>
> - Each cube needs 66 holograms. If you plan to spawn multiple cubes, increase `wire_holograms_max`.
> - `CurMove`: the move that is being done
> - `Permutation`: a text that shows where all the faces are
> - Use the secondary attack of the material tool to reset the material

Well, I hope this puts me on a good start here at the wiremod forums, as this is my very first post.

Anyway, yes, a Rubik's Cube. It was entirely coded by myself from scratch. I mostly used the E2 reference on the Garry's Mod wiki. Though I looked at the code samples on the wiki, I only used them for usage examples and didn't copy any code from them. I coded the entire chip in the in-game editor.

This is the first version and based on how it is now, it could just be my last version as well. (Edit: Nope, I updated it. Heh.)

So enough blah blah.
### So, what can you do with it?
- **Manually scramble the cube.**
- **Use it.** Just look at the side you wish to turn and press your USE key. This will cause the side to execute a 90 deg. clockwise turn.
- **Wire it.** You can send several moves using [Singmaster notation](https://en.wikipedia.org/wiki/Rubik%27s_Cube#Move_notation). The notation can be sent to the ExecMoves input. If you don't want to use notation, you can wire up each side using the U/R/F/D/L/B inputs. Each side accepts the following values: 1 (90 deg. CW), 2 (180 deg. CW), and -1 (90 deg. CCW). Sending any other non-zero value will just give you a 90 deg. clockwise turn as if you sent it 1.
- **Automatically scramble the cube.** Send a number to the Scramble input and you will scramble the cube that many turns. For example, if you send it a value of 20, the cube will execute 20 random turns without doubling back on itself.
- **Automatically solve the cube.** I use SolveMyCube.com to get a solution for this cube. When the Solve input receives a non-zero input, it will query SolveMyCube for a solution and then execute it.
- **Change the colors of the cube.** Simply use the colour tool to change the color of the "stickers." So, say you want to change the red stickers to purple, choose your color purple with the colour tool and look at the side that has the red "sticker" in the center. Once you do that, all the red stickers will change to purple regardless of where they are on the cube. You can reset the color by using the colour tool's secondary attack.
- **Change the material of the entire cube.** Just like changing color, but it doesn't matter what side you point at.
- **Throw it.** Yeah, you can.
- **Share it.** Every time the cube is duped, the latest version is automatically downloaded into your e2shared. So having a friend dupe your cube will give them their own cube. Sweet, huh?
### How it is oriented
Oh, when spawning, if you are facing West, the front face (the red side) of the cube will be facing you.

This is how I have the cube oriented:
- U - Yellow
- R - Green
- F - Red
- D - White
- L - Blue
- B - Orange
### Edit
I updated it from version 1.0 to version 1.1. If you have 1.0, dupe it to get the latest in your e2shared. I also added a changelog in this update, so you know what happened after each update if you're interested.

Thanks and enjoy!
### Video
[YouTube - Gmod E2 Rubik's Cube](https://www.youtube.com/watch?v=AjcWpWHUO3w)

![image1](./image1.jpg)
