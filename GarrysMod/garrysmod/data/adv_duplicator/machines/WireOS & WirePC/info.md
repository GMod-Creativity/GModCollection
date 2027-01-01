# Advanced Duplicator - WireOS & WirePC

## Details

### Author

- Author: Black Phoenix
- Steam Profile: https://steamcommunity.com/profiles/76561197982559015
- YouTube: https://www.youtube.com/@cvant
- Github: https://github.com/PhoenixBlack
- Moddb: https://www.moddb.com/members/blackphoenix1

### Publication Info

- Title: WireOS & WirePC
- Date (dd-mm-yyyy): 14-05-2007
- Source: https://web.archive.org/web/20100709174627/http://www.wiremod.com/forum/full-scale-projects/732-wireos-wirepc.html
- Source: https://web.archive.org/web/20090211151018/http://fileserver.forest-tm.com/misc/wireos.txt
- Source: https://web.archive.org/web/20110502052600/http://www.wiremod.com:80/forum/finished-contraptions/23268-uh-everything.html
- Source: https://disk.yandex.ru/d/x2WU-YEuxfGZ6
- Source Accessed (dd-mm-yyyy): 31-12-2026

## Description

> GModCollection Comment: `cpuchip/wireos.txt` is the code of WireOS 4 for the Wire CPU. `wireos_1.txt` is a computer that already has WireOS 4 on it, for the first Advanced Duplicator. It was saved on 26-08-2009 and shared by ben1066, who is called dlb1 in the game. `cpuchip/beta/wireos.txt` is the code of WireOS 4 Beta, the version that is on this computer. It comes from Black Phoenix's [EmuFox emulator](https://gmod-creativity.github.io/GModCollection/creation/emufox-2f951f/).
>
> The other downloads (WireOS 4.2, WireOS 5 and the pre-built computer) and the pictures from the topic are missing, also the wiring scheme.

*Revised*

**WireOS 4.2** (**WireOS4**, version 2, revision 5)  
WireOS is an OS designed to run at a WirePC. It contains highly effective kernel written in assembly and C.  
Right now WireOS is in **early** stage, which means it works, but most of features are not yet implemented.  
One of main goals of releasing this code is to help people learn assembly, and C (ZASM and ZC compiler respectively). You can contribute to OS - just post your code, I will include it in OS. Or you can fork the code, and build your own OS either based on this kernel, or write your own kernel.

**Features (rev. 5):**

- Assembly kernel
- Console interface (UNIX-like)
- Support for external devices
- Effective kernel structure (3 levels of kernel)
- Memory manager (effective memory managing, up to 1MB of RAM)
- WLib (standard i/o and functions library, saves space in your applications)
- Support for several hard drives
- Support for several partitions on a hard drive
- Built-in applications (they are stored in OS area)

**Upcoming features (not full):**

- XFAT Filesystem for storing data on media \[almost there!\]
- WLib headers for making your own applications \[coming after filesystem\]
- Batch file support
- Networking support (netlib)
- More protection \[with CPU v3\]
- Multitasking (Probably, problems - too slow for parallel work. I'm sure this will be like switching between tasks)
- API for making programs (small programs, all functions are already in the OS, right?)
- HDDReader - program to read and write to wired HDD (in a filesystem)

*Note: these features are not gonna be done in WireOS 4 line anymore*

**Help:**  
Commands:  
**version** - Shows OS version and kernel revision level  
**print/echo \<text\>** - Prints text to screen  
**clear** - Clears console window  
**kcrc** - Calculates kernel CRC  
**cpuinfo** - Shows CPU information (currently - CPU frequency and version)  
**memory** - Shows memory usage, in percent and in KBytes  
**hddlist** - Print all hard drives detected  
**extlist** - Print all built-in extensions/applications

**Built-in extensions (by default):**  
**pqmagic** - Tool for formatting hard drives  
**screentest** - Screen test

**Version 4.2, Build 5:**  
*Known bugs:*

- Broken ASCII screen test
- Filesystem is not ready/not working
- Leftover of some debug stuff (including HDD driver messages)
- *memory* command crashes with RSOD if there is no RAM connected.
- Some misc bugs I did not fix

**Building WirePC:**  
0.) Spawn a Console Screen, CPU, Address Bus, "NOT" logic gate (NOT/Invert), TOGGLE button, Wired Keyboard, Constant value of 2, Constant value of 5000 (or 10000).  
1.) Upload WireOS to CPU. Upload address bus settings to address bus.  
2.) Wire **TOGGLE** button to **CLK** input of CPU  
3.) Wire **TOGGLE** button to **A** input of NOT gate  
4.) Wire **NOT gate** to **RESET** input of CPU.  
5.) Wire **NOT gate** to **RESET** input of Console Screen.  
6.) Wire **FREQUENCY** input on CPU to 10000 constant value  
7.) Wire **MEMORY2** input on address bus to Console Screen  
8.) Wire **MEMORY3** input on address bus to 2 constant value  
9.) Wire **MEMORY4** input on address bus to Wired Keyboard  
10.) Wire **MemBus** input of CPU to Address Bus  
11.) ***OPTIONALLY:*** Wire **MEMORY1** input on address bus to a RAM chip for extra application RAM

**Address bus settings?**  
Use these ones:  
\# - Offset - Size

1 - 0 - 1048576  
2 - 1048576 - 8192  
3 - 1056768 - 1  
4 - 1056769 - 4095

**It does not work!!!**  
What happens: **Black screen, or error 7 on CPU.**  
Verify your wiring with given scheme. Maybe you forgot to wire something! (don't verify constant values and address bus here)

What happens: **Error 7 on CPU, or system crashes with RSOD right after boot, or in some time after boot**  
Verify your address bus settings. Maybe you made a typo!

What happens: **Black screen, error 2 on CPU**  
Did you forget to upload CPU program? Re-upload it again, *check your console for compiler messages, maybe it was compile failure*

What happens: **It works (there is lag), but screen remains black**  
Did you forget to wire **MEMORY2** of Address Bus to console screen? Did you make a typo in address bus settings?

**If that didn't help:**  
Check all of the reasons. You most likely did small error - you should verify it again. In case you are desperate, you can also try running this version of WireOS: `cpuchip/wireos.txt` (increased compatibility).

**WireOS 5:**  
Now announcing new, fifth, version of Wired Operating System. **WireOS 5** (Codename **WireOS FX**) will be next-generation operating system, bringing everything on a much higher level!

Major changes: WireOS 5 features *graphical user interface*, powered by upcoming *Wired Graphics Processing Unit, GPU*. The kernel is totally revised. *Console/terminal functionality will remain in WireOS 5!*

**Major features:**

- **WireFX** window manager system, featuring high-speed renderer of graphical user interface, basic skinning system, and several types of controls
- **Multitasking**, powered by new version of Wired CPU, allowing to run several applications at same time, even in background mode
- **Networking** capabilities (no information on this one, because DniFan wanted to do this)
- **Easy & Fast filesystem**, even though lacking features like growing/expanding files, it allows creation of files, subfolders, etc.
- **Booting from hard drive**. For the first time in WireOS line, there will be ability to boot from either pre-compiled CPU, or hard drive (for example EEPROM chip).
- **Support GPU features** - Variable desktop resolution, variable screen ratio (support for both widescreen resolutions, and 4:3 resolutions), *multiscreen support*, support for 3d graphics provided by GPU, etc.
