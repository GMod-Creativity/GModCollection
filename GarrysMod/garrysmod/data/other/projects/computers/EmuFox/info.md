# Large project - EmuFox

## Details

### Author

- Author: Black Phoenix
- Steam Profile: https://steamcommunity.com/profiles/76561197982559015
- YouTube: https://www.youtube.com/@cvant
- Github: https://github.com/PhoenixBlack
- Moddb: https://www.moddb.com/members/blackphoenix1

### Publication Info

- Title: EmuFox (complete ZCPU/ZGPU/Console Screen emulator)
- Date (dd-mm-yyyy): 01-02-2009
- Source: https://web.archive.org/web/20121114035525/http://www.wiremod.com/forum/cpu-gpu-hi-speed-discussion-help/8159-emufox-complete-zcpu-zgpu-console-screen-emulator.html
- Source: https://web.archive.org/web/20130907081907/http://brain.wireos.com/?tag=emufox
- Source: https://web.archive.org/web/20140101003434/http://brain.wireos.com/?page_id=737
- Source: https://web.archive.org/web/20130315033547/http://www.wiremod.com/forum/full-scale-projects/11789-fsim-research-flight-simulator.html
- Source: https://disk.yandex.ru/d/x2WU-YEuxfGZ6
- Source Accessed (dd-mm-yyyy): 31-12-2026

## Description

<!-- cover: image1.jpg -->

> GModCollection Comment: EmuFox is a Windows program that runs Wire CPU and GPU code outside of Garry's Mod. These are the source files of the version from 18-01-2010. The programs (`.exe` and `.dll`) are not included for safety. The `fsim` folder is the FSIM Research Flight Simulator. The download links are dead, and the pictures from both topics are missing.
>
> The code of the consoles is included too. The consoles themselves are on their own pages: [BlackFOX](https://gmod-creativity.github.io/GModCollection/creation/blackfox-game-console-7aca34/), [Saturn Neo](https://gmod-creativity.github.io/GModCollection/creation/saturn-neo-c81e82/), [Wired Super Mario](https://gmod-creativity.github.io/GModCollection/creation/wired-super-mario-5e68c2/) and [WireOS](https://gmod-creativity.github.io/GModCollection/creation/wireos-wirepc-dccf92/).
>
> The `alcyone` folder is AlcyoneOS, an operating system for the Wire CPU by Fizyk, with parts by Black Phoenix. Its compiler `zc32.exe` is not included, so it does not start right away.
>
> The `hge17` folder is the source code of Haaf's Game Engine 1.7 by Relish Games, which you need to build EmuFox. It is not part of the original EmuFox. You also need Lua 5.1, and the BASS sound library to build HGE itself. The [complete HGE 1.7](https://web.archive.org/web/20120301052920/http://hge.relishgames.com/files/hge17.zip) is in the web archive.

**Beta version!**  
**EmuFox** is a complete emulation environment for emulating any contraption that includes ZCPU, ZGPU, or Console screen. It is a **full** emulator, which means it supports every feature that component should support. It also uses **Wire SVN LUA**, which means it is very easy to update and use.

**EmuFox** is written in C and LUA. All new architectures are made as LUA files. It's a beta version, so it ain't very convinient yet. **EmuFox** correctly emulates CPU frequency and very specific GPU features! Although due to some specifics of Garry's Mod, the speed will be slightly different (e.g BlackFOX boots in 2.3 seconds rather than 2.6).

**EmuFox** is supplied with full emulation support of **BlackFOX** and **Saturn**, and some examples (console screen + CPU, and GPU-only).

**Features/supported entities:**

- ZCPU
- ZGPU
- Console screen
- ZASM2 compiler
- Address bus
- Data port
- RAM

### From the blog of Black Phoenix

#### Saturn Emerald PC emulator (27-09-2008)

![semerald](image3.png)

WIP, it doesn’t run code yet. I ported 80 out of 124 opcodes, and there’s still virtual machine to do.

#### EmuFox (15-02-2009)

![pasted data a111](image1.jpg)

EmuFox is a complete emulator of ZCPU, ZGPU, Console screens, Address busses, Data ports, and RAM’s from Garry’s Mod. Which means it can emulate anything based on those entities.

The biggest interest is of course in emulating complex devices like Saturn or BlackFOX (there are others, but these are ones which are included in package by default).

You can read (and download) about EmuFox [here.](https://web.archive.org/web/20130907081907/http://www.wiremod.com/forum/cpu-tutorials-programs/8159-emufox-complete-zcpu-zgpu-console-screen-emulator.html)

![pasted data d13d](image2.jpg)

#### EmuFox emulates keyboard (07-03-2009)

![zvt12e3tmp](image4.jpg)

![eq812e4tmp](image5.jpg)

EmuFox now supports keyboard. Get new version here: [http://users.d2k5.com/Black%20Phoenix/files/emufox2.rar](https://web.archive.org/web/2013/http://users.d2k5.com/Black%20Phoenix/files/emufox2.rar)

Also I added it to SVN, and updated projects page. Now I’m adding neat pages [like this one](https://web.archive.org/web/2013/http://brain.wireos.com/?page_id=737) for all of the projects.

#### OMFGNotepad 3.1 (25-03-2009)

New version of OMFGNotepad! This version includes support for debugging programs with conjunction with EmuFox emulator (Wiremod ZCPU).

**Download**:  
[http://users.d2k5.com/Black%20Phoenix/files/OMFGNotepad.3.1.rar](https://web.archive.org/web/2013/http://users.d2k5.com/Black%20Phoenix/files/OMFGNotepad.3.1.rar)

![debug omfg](image6.png)

Debugging features:

- Step by step execution
- Pausing CPU execution at any time
- View complete CPU state (registers only for now)
- Breakpoints (setable in source code by special EmuFox-only opcode)
- Supports loading map file for any source code
- Properly debugs even if code moves within memory

#### BlackFOX & ZASM update (28-03-2009)

It only took 2 years to add “##include##” macro to ZASM – local clientside file inclusion. Well I added it, and it’s also supported by EmuFox now (SVN version).

I used this to divide BlackFOX bios into separate parts – and I moved out WireFI and GPU driver into separate file. They are not dependant on BlackFOX architecture or anything, so you can use these drivers in other ZASM programs!

![gpudrv](image7.png)

The API got updated, and the FoxBIOS is now 62KB in total (7200 fbytes compiled).

#### EmuFox 3d cube (31-03-2009)

![3dcube](image8.png)

Fixed 3d GPU support for EmuFox, but it’s not yet full done (I’m working on redoing 3d rendering system, so it finnaly properly supports lighting and projection).

The old 3d system had a problem with flushing vector data, and a problem with calculating lighting. I’m gonna fix this in new 3d system.

The problem with flushing – it didn’t accept vector data properly if you transferred more than 1 triangle per opcode, I fixed this already. The problem with calculating lighting – it seemed to use pretty much random normal when doing that (it’s a luck it resulted in moderately correct lighting).

There was a bug which actually made it stop drawing everything at all, for no reason (thats gonna be fixed too in an update I’m gonna make soon)

### FSIM Research Flight Simulator (04-07-2009)

FSIM RFS is a big, massive, computerized, and shiny system that basically allows you to fly a plane safely in virtual envrionment - and possibly test your new plane designs.

It's a flight simulator. It simulates behaviour based on visual model (kind of like X-Plane, except very simplified). Yes, it runs inside Garry's Mod, and no, it's still under developement (right now I started physics engine, and done most important part of it).

Physics for the plane are calculated as following: aircraft model is specified by fuselage size, wing placement, vertical stabilizers placement, engines, and airfoil parameters (very basic). Then the simulator runs physics equations on every wing and stabilizer. And then it collects all those forces, and moves plane as they command.

Right now there's 80x80km terrain area, but no runways and no way to land on ground (yet!). Planes are rendered, and there's external view, first-person view, and cinematic camera view.

*Source code as it is right now is available in GWCD SVN, but it's incomplete*
