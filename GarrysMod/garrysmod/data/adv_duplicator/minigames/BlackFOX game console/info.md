# Advanced Duplicator - BlackFOX game console

## Details

### Author

- Author: Black Phoenix
- Steam Profile: https://steamcommunity.com/profiles/76561197982559015
- YouTube: https://www.youtube.com/@cvant
- Github: https://github.com/PhoenixBlack
- Moddb: https://www.moddb.com/members/blackphoenix1

### Publication Info

- Title: BlackFOX
- Date (dd-mm-yyyy): 18-01-2009
- Source: https://web.archive.org/web/20100904160316/http://www.wiremod.com/forum/full-scale-projects/7935-blackfox.html
- Source: https://www.moddb.com/mods/wiremod/images/blackfox-game-console
- Source: https://web.archive.org/web/20130907195211/http://brain.wireos.com/?tag=blackfox
- Source: https://web.archive.org/web/20110502052600/http://www.wiremod.com:80/forum/finished-contraptions/23268-uh-everything.html
- Source: https://git.riftpixel.com/isaacntk/gmod-data
- Source: https://web.archive.org/web/20210720191727/https://www.youtube.com/watch?v=A9vHZx2iF8w
- Source: https://disk.yandex.ru/d/x2WU-YEuxfGZ6
- Source Accessed (dd-mm-yyyy): 31-12-2026

## Description

<!-- no pack link -->

> GModCollection Comment: The dupes are for the first Advanced Duplicator. `BlackFOX Release 1.txt` is the console, and the games are cartridges. Connect the console to a Wire GPU, not to a digital screen. Pong only works with two players.
>
> The download links in the topic are dead, but ben1066 had saved the dupes. The files in the `expression2` folder were found in a pack by Tze Ken. The other pictures from the topic and three pictures from the blog are lost.
>
> The `cpuchip` folder has the source code of FoxBIOS and the games, from Black Phoenix's [EmuFox emulator](https://gmod-creativity.github.io/GModCollection/creation/emufox-2f951f/). This is the BIOS of release 2 BETA, while the dupe has release 1. Minesweeper is compiled code, and the game Space Vixen only has a text.

![BlackFOX game console](image1.jpg)

The new game console. It’s a 6th generation wired computer, and it uses GPU as primary output. Also for the first time ever, it has fully operational wireless interconnection system called WireFI based on regular radios, and WireFI specification.

**BlackFOX:** `BlackFOX Release 1.txt`

**Laser pointer input controller + screen:** `BlackFOX Laser Pointer Input.txt`

**Games:**

- VectorBall 2009 - `VectorBall _128k C_.txt`
- Pong (MP only) - `Pong _64k C_.txt`

**Hardware specs:**

- **CPU:** 2x 3.80 MHZ ZCPU
- **RAM:** 256KB RAM ( 64KB x2 + 128KB )
- **Video:** ZGPU video output
- **Sound:** 8-channel mono sound synth
- **BIOS:** FoxBIOS ( 16KB ) + ACPI-BIOS ( 4KB )
- **Cartridge:** FoxROM cartridges, max 1MB
- **CD:** support for external CD drive (not available yet)
- **Storage:** 56KB ROM (save games)
- **Communication:** WireFI compatible, 4 radio channels, up to 16 simultenous devices.
- **Input:** Universal Joystick Interface (via WireFI)
- **Motherboard:** Fox Motherboard (Zeta)

Vector Ball 2009 with Laser Pointer Input: https://web.archive.org/web/20210720191727/https://www.youtube.com/watch?v=A9vHZx2iF8w

### From ModDB (22-03-2010)

"BlackFOX" game console - the first 6th generation wire computer (which combines controlling power of CPU and graphics output power of GPU). There were three motherboards for it, with hardware improvements.

BlackFOX uses wireless connectivity to attach to nearby game controllers, and allows two-player modes in many games. The library of games includes Minesweeper, Pong, Vectorball, and some unfinished games.

It has 256KB of RAM, and supports cartridges of up to 1MB in size. There is a CD drive addon for it.

### From the blog of Black Phoenix

#### Inside BlackFOX 1 (05-04-2009)

I’ll attempt to tell you how BlackFOX console works – the software part at least. The hardware is fairly simple, it’s just some radios, sound emitters, and data sockets attached to an address bus (well, a few of them). There is also shared ram, a 1024 byte memory which is used as interface between ACPI CPU and CPU0/CPU1).

Okay, to be exact, there are TWO BIOS programs in BlackFOX – one is called **ACPIBIOS**, it’s a controller program which provides basic WireFI functionality (radio input and output), and also performs power management (even though there is no power in Wiremod, it emulates as if there was).

The other one is called **FoxBIOS**, it’s the primary program which runs BlackFOX and provides interface to it’s hardware for games. It restricts access to some hardware so programs can’t mess it up (trying to write to hardware interface will give you access error for example).

First, I’m gonna write about ACPIBIOS – because this is what runs first, and it performs most basic hardware tasks in the console.

ACPIBIOS has two primary routines: **ACPI\_PowerUp** and **ACPI\_PowerDown**. These do precisely what their name says – they enable and disable external devices. In this case, they enable/disable GPU (set it to empty program), enable/disable WireFI system (actually just entering and leaving scan loop), front LED’s, and turn on/off the CPU0 and CPU1.

ACPIBIOS contains WireFI controller, custom modification for supporting 4 radio channels with 4 subchannels each. This allows for smooth connection. The default mapping for using radios is following:

```
RADIO0 - Controller 1
RADIO1 - Controller 2
RADIO2 - Custom device
RADIO3 - Scanning channel
```

**RADIO3** is usually used for scanning the radio range. For WireFI it is channels #0..#127.

WireFI controller detects and automatically assigns controllers to their channels (although this can be changed). It also copies data to radios (therefore sending them), and copies from radios (receiving them).

ACPIBIOS is fairly simple program, it’s only 1182 bytes (right now), and it doesn’t get updated very often. In fact, it got major updates only once or twice. This controller doesn’t have any bugs that would crash it – as if it would crash, the console would stop working at all (it handles power button!).

Tomorrow there will be a post detailing FoxBIOS (or maybe two posts, it’s very big)

#### Inside BlackFOX 2 (06-04-2009)

This is how FoxBIOS’s day starts.

First, before doing anything, **FoxBIOS** thoughtfully setups segment offsets so they point where she wants. These segment registers are:

```
GS  851968   Cartridge
FS  327680   GPU
ES  1901568  Sound
KS  1900544  ACPIRAM
LS  1902592  RAWIO
```

Remember them, because they are important, and BIOS gets angry if you modify them. After setting these registers, the BIOS proceeds to initializing **VideoBIOS** part of it (the GPU program). It loads first 400 bytes of **VideoBIOS**, which contain the code it wants to be loaded first (the “BlackFOX” logo and “Loading…” screens). It displays those, and proceeds loading the rest of **VideoBIOS** (that’s currently 3827 bytes).

After loading **VideoBIOS** it starts performing *shadowing* – it copies its copy into higher 16KB of RAM and sets privilegies for regular RAM, and hardware interface, so programs can’t get write access to it. Although this was how it was before, after this post I am going to replace old copying routine with new one, which will use MMU of ZCPU (it was added not so long ago, it allows to physically remap blocks of data without actually moving them).

To be precise, it protects ACPI interface, RAWIO interface, cartridge interface, and CD interface (which isn’t currently present, but it’s protected!).

After it did what it wanted to be done, it calls its own copy which is now located in higher 16KB of RAM, and clears lower 16KB of CPU RAM where it previously was located. It also sets permissions on those areas (runlevel 2, which is, surprisingly, lesser privilegie level than runlevel 0 the BIOS runs at).

The **FoxBIOS** initializes a massive interrupt table (over 80 entrypoints to system functions). It also initializes universal error handler for all of CPU errors, and possibly will setup some kind of debugging window for the DEBUG TRAP interrupt (int 31).

![fox ramstate](image2.png)

If user is still holding the power button (naughty man), we are falling into debug terminal at this point. The debug terminal displays fancy – and this fancy consists of boot time, and the serial number. Possibly later this will also include some interactivity, but right now the terminal is read-only.

The BIOS calls cartridge check also – but I’ll write about this later. We did everything, so we are showing user the menu. Showing the menu isn’t complex – it requires setting current “screen” to **BIOS\_MENU\_MAIN**, and forcing menu item to be 0. Don’t forget to flush too.

BIOS menu checks for moving around menu (using WireFI controller interface to read input from primary controller, aka `mov EAX,KS:#2;` (reading this doesn’t require privilegies, so you can do it from games too, in fact, that’s how it’s done).

There are 5 menu items to pick from – run game, configure console (wirefi), fox facts (tee hee), hardware/joystick test (was a hidden item, but I liked it), console information screen (Console Information Screen is *(C) Black Phoenix*, and it shows content *(C) Black Phoenix*. If you are using it, you should tell everyone that you are using something *(C) Black Phoenix*).

![fox menu](image3.png)

Menu item handlers are responsible for setting GPU themselves, but the return function will reset stuff to BIOS menu automatically. It performs `mov FS:#GPU.State,1;` which turns on the GPU, and I don’t think it’s neccesary (I’m going to remove it), and also restores menu-specific variables.

#### Inside BlackFOX 3 (07-04-2009)

I’ll start describing the screens now. They are not exactly in order, because I’m looking at an ASM file right now, and they go backwards there for some reason, which is unknown to me.

**Console information** – nothing interesting here (besides the fact that it’s *(C) Black Phoenix*). It just reads compile date/time (`mov FS:#32770,__date_day__;` – special ZASM macro that gives you compile date/time) from ACPI, and from itself. Waits till you press B. Nothing special.

**Fox facts** – I ripped this text off [http://ozfoxes.com](http://ozfoxes.com/) because I did, those people are nice, and I’m evil for not including copyright in test releases (I am going to edit it and add the (C))

**WireFI configuration** – this screen shows you wireless devices which are around you. It detects them, and shows a list of channel numbers and device names.

**Joystick test** – just redirects joystick data to the GPU, which renders a cute circle moving around as you press keys.

**Run game** – (Okay, they don’t go exactly backwards) Run the cartridge check routine. Possibly runs a game. Unlikely if someone has plugged it out with physgun.

![fox menu](image3.png)

The cartridge check routine does the following:

- Checks if CD drive is connected (*NOT IMPLEMENTED YET*)
- Checks if a cartridge is present (first byte is non-zero)
- Checks if loader is present (first byte must be 2, aka `JMP`)
- Searches for a magic byte (4607832, HEXish for FOX)
- Reads cartridge flags
- Runs the code from catrdige or copies it into RAM and runs from there.
- Restores **VideoBIOS**

**VideoBIOS** handles drawing all these, and it has some specific code for each screen. The screen selection is done by this code (it’s fairly obvious):

```
db 4,25,65515,776,14,25,65514,512,14,25,65533,0,
db 211,0,1,14,250008,32768,10,8,49,19,8,49,18,8,60,31,24,201,0,202
db 201,0,0,0,0,0,0,0,0,0,0,0,0,0,0,354,31,354,60
db 369,396,996,1488,1777,3187,3366,97,214,0,342,14
```

As you can see, 38432 85 101592 58 with the 2358 283 58 2.

Actually this is the code:

```
mov EBP,#32768;
add EBP,ScreenList;
max EBP,ScreenList; min EBP,ScreenList.End;
call #EBP;
dexit;

ScreenList:
  db _BIOS_NULL,_BIOS_CUSTOM,_BIOS_INIT,_BIOS_TERMINAL,_BIOS_ERROR;
  db _BIOS_MENU,_BIOS_CONFIG,_BIOS_HWCONFIG,_BIOS_HWTEST,_BIOS_INFO;
  db _BIOS_LOAD;
ScreenList.End:
```

As you can see, it just reads current screen number from memory address 32768 (should have been 63488! Fix this lazy bastard!).

**\_BIOS\_LOAD** is interesting, because it’s not used at the moment (supposed to be loading screen for CD loading), right now it draws an AJAX-like loading wheel:

![fox ajax](image4.png)

There is **fox\_draw** routine which draws the fox on background. It takes shade as input, and sends polygon data to GPU vertex buffer.

![fox logo](image5.png)

**\_BIOS\_MENU** uses some smoothing tricks to draw the the scrolling menu.
**\_BIOS\_CONFIG** is the WireFI configuration screen, it shows a list of devices (CPU sends list count, and device ID’s in list). It has some reduant code for showing a moving pointer (you could select devices before, for no reason…).

**\_BIOS\_HWTEST** is a joystick test, and it uses `dcvxpipe 3` mode to convert controller coordinates (-1..1) directly to screen coordinates.

There is extra routine called **BIOS\_ControllerState** which draws a spinny thingy in window corner if WireFI controller is still scanning for a controller (it’s used by some routines). I hope you don’t need a picture of it, because it looks like two partial circles spinning. It’s so exciting.

#### Inside BlackFOX 4 (08-04-2009)

As you can see, the FoxBIOS is pretty huge, and I had to split it not into two, not into three, but into FOUR posts! Horrible!

Interrupt table is fairly big. There are 97 interrupts defined in one or another way (some are still missing, and 30 of them are generic error handlers).

**Interrupt 0** is same as interrupt 40, and it links to **ACPI\_Restart** routine, which restarts the console/game.

**Interrupt 1** is same as interrupt 41, and it invokes **ACPI\_PowerOff** which properly turns off the console (including GPU).

**2..31** are error handlers, they are handled by one generic handler, which shows a BlackFOX logo with “SOFTWARE ERROR” written all over it. Also it tells you what error you received.

**Interrupts 32..39** are BIOS generic routines – get version, set the GPU power state, perform delay of N seconds, idle (you can’t use `IDLE` opcode in unprivilegied mode), unlock (gives full hardware access, isn’t implemented yet… OR IS IT?), game load & save feature (this allows for saving 12 bytes of game data tied to a 4-letter game ID. It stores them in ACPI ROM, forgot to mentoin it in first post, and it keeps the save data between dupes). There is also **SET\_VIDEOMODE** routine, which sets videomode (custom GPU program, program supervised by VideoBIOS, invalid videomode, and rendering mode powered by a GPU driver)

**Interrupts 40..49** are the ACPI routines – restart, power off, set LED states, set CPU1 state (on/off), set CPU speeds, tell WireFI controller to STOP ANNOYING SCANNING.

**Interrupts 50..53** are the extended input functions – support for a keyboard connected via cartridge slot (which acts as extension slot, sort of). **THERE IS A BUG RIGHT NOW:** these rely on a GS segment register, which is also used by terminal console and GPU driver (it’s set to BIOS DS segment). It’s not restored, it should be. BAD BIOS.

**Interrupts 54..56** – terminal console. Has three functions – initialize & display terminal console, write a string (possibly formatted with printf format stuffs!) and append parameters to it.

**57..87** interrupts is a wrap around GPU driver, more about them functions later. Also 88..97 are a wrap around WireFI driver.

*(This fantastic realistic game uses the GPU driver for rendering, and the WireFI driver for shooting a person who looses with a gun, which is wirelessly connected to the console, I’m serious).*

**Interrupts 98..103** are currently undefined, but they will be used by the CD drive system soon (when the CDDC controller is ready).

#### Inside BlackFOX 5 (09-04-2009)

FoxBIOS drivers are separate from the rest of BIOS and can be used by any ZASM program. You can use them directly, or just add a wrapper like FoxBIOS does. These drivers are the CD driver (to be completed), GPU driver (almost complete), and WireFI driver (complete, but only for BlackFOX WireFI controller).

**GPU driver** provides rendering on a GPU without actually doing it – you call drawing functions on CPU, and it creates GPU program, and sends it. This is based on the command sequences, there’s 14 of them at the moment. They are very nice, and look like this:

```
_GPU.Command.Begin:    db 14,25,65515,-9996661,14,25,65514,-9996662,-9996660;
_GPU.Command.End:      db 201,0,-9996660;
```

Doesn’t make much sense? The driver replaces -999666x stuff with register (*x = 0* marks end of command).

Internally driver stores these variables (you need GS to be set properly, so it can use them):

```
alloc Screen.Width; //Screen W/H
alloc Screen.Height;
alloc Screen.BasePtr; //Pointer to GPU program
alloc Screen.ResourcePtr; //Pointer to GPU program resources
alloc Screen.DataPtr; //Unused
```

BasePtr is set to 0 on initialization, and it is incremented as each new byte is written into the command buffer. Command buffer is filled by **GPU.Command** routine – it adds command into the command buffer.

ResourcePtr is a pointer to next free slot where driver will write GPU resources (e.g. string, vector, float). It’s incremented by **GPU.CreateResource** routines, but they are currently internal (they return a pointer you can use though).

DataPtr is not used at the moment – it was supposed to be a pointer to user modifiable resources. Although while writing this line (precisely this line, not previous one, I tell you!) I got an idea of using MMU to map area of physical memory (RAM) to GPU memory, so you can set GPU resources directly. That would be kickass! And I’m gonna totally do it. This would fully replace DataPtr.

**GPU.CreateResource** returns a pointer in GPU memory. With this change I could make it use pointers from real memory, and then mapping that memory onto GPU memory – so instead of calling **GPU.SetResource** you just write directly to the variables (actual alloc’d variables, not any special pointer or anything!). Waste of memory, but worth it.

Most of GPU driver rendering functions look like this:

```
  push ESI;
    mov ECX,2; call GPU.CreateResource.EAX; //VEC2F
    mov ECX,2; call GPU.CreateResource.EBX; //VEC2F
    mov ESI,_GPU.Command.DrawOutl;
    call GPU.Command.Internal;
   pop ESI;
```

It just calls a command to write that to command buffer (I’m not cheating with **INTERNAL** version there, the internal version **IS** actually internal, it uses GS instead of DS for data pointer).

The functions which don’t look like that are the ones I didn’t implement yet.

Oh yeah, I just remembered this:

```
  mov GS:#Screen.BasePtr,0;
  mov GS:#Screen.ResourcePtr,32768;
  mov GS:#Screen.DataPtr,63488;
```

Apparently DataPtr is 63488 by default, it means if someone would write there, it would automatically send the data to GPU – without any caching stuff! I should also add a mode in GPU caching system so it sends only changed data. Good idea, will implement it (I might have already implemented this by the time this post will be posted).

#### Inside BlackFOX 6 (10-04-2009)

I lied (and I knew I would lie! Truth is, I wrote these posts at Sunday-Monday night, and I’m just splitting this mammoth post into several smaller posts because that will grant me FIVETHREE DOT FIVE days of not updating my blog! I want to sleep, so all kinds of typos sneak in, but oh wait, by the time you read this, these days will already pass. Heh, it feels weird writing something that is technically in future. Because I can leave a message for myself here, that I’ll read only in 3 days. *the message was removed the next morning because it contains some obscene words.*) and here is the **sixth** post on FoxBIOS (as you can see, it is fairly big). It’s not the last post actually, because there’s the CD drive which I didn’t complete at the moment of writing this. I might have completed it in previous 3 days, so I might post another post tomorrow.

![fox wirefi](image6.png)

WireFI driver! It’s not big, it’s mostly just interfaces to the WireFI controller. In fact, it’s small enough to describe all of it’s routines:

- **WireFI\_GetDeviceByChannel(channel)** – this routine tells you what device is located on a specific channel. It’s fast (uses lookup table), but works only if autoscan is enabled.
- **WireFI\_GetChannelByDevice(device)** – get channel where the device is located. It’s a slow routine, don’t use it a lot (it looks through entire lookup table to find the device)
- **WireFI\_GetRadioChannel(radioid,subchid)** – get channel that specific radio is tuned to
- **WireFI\_SetRadioChannel(radioid,subchid,channel)** – tune a specific radio and it’s subchannel to a channel (subchannels are duplex mode, you can have several different channels on physically single radio)
- **WireFI\_SetRadioMasterChannel(radioid,channel)** – tune all subchannels to one channel
- **WireFI\_SetRadioParams(radioid,subchid,d2nptr,n2dptr)** – set parameters of a specific radio. D2N and N2D pointers are places in RAM where WireFI controller will automatically put received data (*NETWORK 2 DEVICE*), and where it will take new data from (*DEVICE 2 NETWORK*)
- **WireFI\_SetRadioMasterParams(radioid,d2nptr,n2dptr)** – same as previous one, but for all subchannels
- **WireFI\_ScanForDevice(deviceid,radioid)** – scan for a specific device. I’m not sure what exactly this routine does, because it’s not yet implemented
- **WireFI\_SendBlock(D2Nptr,dataptr)** – send a block of data (reliable, will report error on timeout, and it wont miss any bytes. Suitable for [WSR](http://www.wiremod.com/forum/wiremod-addons/8958-wire-socket-radio-documentation.html)!)
- **WireFI\_ReceiveBlock(N2Dptr,dataptr)** – it spawns your own personal satan, but also it receives block of data!

The WireFI driver allows for data exchange over 7 channels at speed of 364 bytes per second (usually, the data rate [depends on server tick rate](http://brain.wireos.com/?p=903) – the higher it is, the more data can be transferred)

#### FoxBIOS update (15-07-2009)

Been working on BlackFOX BIOS – I fixed some internal bugs, mostly in GPU driver code. This post will contain a changelog (with comments). Changelog starts here:

- Fixed spinning wheel loading screen (it’s now used when game is loading from CD)
- Fixed debug menu (now you can pick more than 3 things)
- Fixed copy-cartridge-to-CD routine (now it reads cartridge into memory before writing)
- `CD_GetError` now will wait until drive stops doing current operation
- Disc read & write routines now work – but I didn’t test them on real controller yet
- `BIOS_SetVideoMode` and other API functions now preserves registers
- Added `Render_DriverCommand` to talk directly with GPU driver
- Fixed restart routine (didn’t work)
- Added more functions to read filesystem on CD discs
- GPU driver now checks if GPU is ready (`Render_Begin` was called)
- Added error message “GPU not ready!”
- Added `Input_IsKeyPressed`
- GPU driver is now not dependant on neither DS or any other segment registers except for FS (GPU offset)

Soon GPU and other drivers for BlackFOX will be available to use in any other program and other hardware.

#### BlackFOX minesweeper (15-07-2009)

I’ve been working on BlackFOX SDK – it can be used to write games for BlackFOX in C without a single line of assembly (it even allows you to draw on GPU without writing actual GPU program). So far there are only three applications – “Hello World” (classic), “API Test” (test most of BlackFOX BIOS calls, except for WireFI and CD API as of now), “Minesweeper” (fully working minesweeper!).

Minesweeper works exactly same way as Windows minesweeper:

![minesweeper](image7.png)

You can mark cells, open cells, open 8 cells around current one (it doesn’t check if you marked all of mines, like in Windows, so be careful). It might take a while to open a large field, and you need to have good FPS so you can receive updates to GPU program in time.

![victory](image8.png)

(I know that situation is not yet winning, it was just a small bug I was searching for when I took that screenshot)
