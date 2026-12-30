# Expression 2 - [E2] Duplicator

## Details

### Author

- Author: LukS

### Publication Info

- Title: [E2] Duplicator
- Date (dd-mm-yyyy): 29-03-2010
- Source: https://web.archive.org/web/20100702233116/http://www.wiremod.com/forum/finished-contraptions/19060-e2-duplicator.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The E2 function of the author is in `is-constrained-to.lua`, it has to be on the server. The video of the author is lost.

### Description
This E2 can save your contraptions and spawn it. You can spawn only props with weld (without wires, entities). Also, you can save your duplications to files on your PC. You can save unlimited duplications into one file.
### Chat commands
```plaintext
command>param1>param2>paramN...
```
- **d(uplicate).** Saves contraptions to RAM. Param 1 is search radius.
- **r(estore).** Restores contraptions from RAM. Param 1 is height offset. Param 2 is angle offset (yaw)
- **s(ave).** Saves current duped contraption to files. Param 1 is filename (without *.txt). Param 2 is duplication name (if multi-duped file!)
- **l(oad).** Loads data from file and uploads it to RAM. Param 1 is filename (without *.txt). Param 2 is duplication name (if multi-duped file!)

**Warning:** I added protection from duping somebody's props (except your own). Do not use this chip for plagiarism!
### How to use?
1. Spawn E2, memory (Flash EEPROM, memory gate... any hi-speed memory), hud indicator (percent bar, A = 0, B = 100).
2. Wire E2 input RAM to memory, Hud to hud indicator. Use wirelink!

Also, for the E2 chip to work correctly you need to install [E2 Constraint functions](https://web.archive.org/web/2012/http://www.wiremod.com/forum/e2-development/14823-wip-e2-e2-constraint-functions.html) and my E2 function.
### Changelog
In next version:
- Rope/Axis support
- List of duplications in file

v0.2:
- Weld support
- Fixed bug with chat & working
- Code optimized
- Fixed a lot of small bugs

v0.1: First release
### Some bugs...
Sometimes I found e2 crashes with lua error (something about string concate) at line with getMaterial(). I marked it. If your E2 crashes, comment this line (#)

Also, bug with percent at spawning (97%)
