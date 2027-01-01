# Expression 2 - [E2] RAM/memory debugger

## Details

### Author

- Author: Deltaz

### Publication Info

- Title: [E2] RAM/memory debugger
- Date (mm-yyyy): 12-2011
- Source: https://web.archive.org/web/20120106130341/http://www.wiremod.com/forum/finished-contraptions/27999-e2-ram-memory-debugger.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

> GModCollection Comment: The page only has a relative date, so the date is counted back from the day that the page was archived.

Hello wmforums! I made this in about 15 minutes, as a debugger for several RAM devices in wiremod. What it does is that it reads values off the memory and you are able to scroll through all of them. This does not detect the size of the RAM due to i dont want this to write anything on the RAM itself, i've even made it use a second RAM chip to avoid writing on the memory you are debugging.

I also attached a adv. dupe of this so you dont have to wire it up by yourself, but if you want to wire it up by yourself then read the following: The Reset, Up and Down inputs are non-toggle buttons. CS is a wirelink to a console screen. SYS is a wirelink to a small memory chip and RAM is wirelink to the memory device you are debugging. If you find any bugs, feel free to tell me. Also feel free to modify this as much as you want. EDIT: Replaced the SYS RAM with a persist value, the adv. dupe now differs from this code but it still works the same.
