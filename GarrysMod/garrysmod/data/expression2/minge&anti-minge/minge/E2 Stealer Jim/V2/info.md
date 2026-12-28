# Expression 2 - E2 Stealer Fix/Update

## Details

### Author

- Author: Jim Dangle
- YouTube: https://www.youtube.com/@RuthlessSpork

### Publication Info

- Title: E2 Stealer Fix/Update
- Date (dd-mm-yyyy): 10-06-2015
- Source: https://web.archive.org/web/20150824182937/http://www.wiremod.com:80/forum/finished-contraptions/34505-e2-stealer-fix-update.html
- Source: https://www.youtube.com/watch?v=cgOothTu8O4
- Source Accessed (dd-mm-yyyy): 16-08-2025

## Description

> [!Note]
> The following if statement at line 167 is not complete:
> 
> ```plaintext
>     if(C1=="/remove"){
>        
>        }
> ```

Video:  
[YouTube - E2 Stealer Fix/Update](https://www.youtube.com/watch?v=cgOothTu8O4)

I added a few new features.

- Return
- Hide/Show
- TP

The return function takes the information received when you use the /find function and allows you to return a chip with its position and angles.

The hide/show just makes it so the chip is set to notSolid. This doesn't hide the hologram but it does make the chip impossible to copy/move/see.

The TP function just takes the propmanipulate function and only uses the position parameter. Added this if someone wanted to easily move the found object.
