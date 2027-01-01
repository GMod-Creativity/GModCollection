# Advanced Duplicator - "Saturn Neo" wired game console

## Details

### Author

- Author: Black Phoenix
- Steam Profile: https://steamcommunity.com/profiles/76561197982559015
- YouTube: https://www.youtube.com/@cvant
- Github: https://github.com/PhoenixBlack
- Moddb: https://www.moddb.com/members/blackphoenix1

### Publication Info

- Title: "Saturn Neo" wired game console
- Date (dd-mm-yyyy): 14-07-2008
- Source: https://web.archive.org/web/20100904160251/http://www.wiremod.com:80/forum/full-scale-projects/5687-saturn-neo-wired-game-console.html
- Source: https://garrysmods.org/download/40725/saturn-game-consolezip
- Source: https://web.archive.org/web/20130907165205/http://brain.wireos.com/?tag=saturn
- Source: https://disk.yandex.ru/d/x2WU-YEuxfGZ6
- Source Accessed (dd-mm-yyyy): 30-12-2026

## Description

> GModCollection Comment: The dupe is for the first Advanced Duplicator and has the BIOS (version 5.3) inside. This copy was saved by assassin Master on 17-10-2008. Its case is blue, while the one in the pictures from the blog is green, so it may be changed or another version. The two other consoles from the post, Shaitan-box and Saturn Black, are lost, and so are the pictures of the post. The pictures here are from the blog of the author, except the last one. The `cpuchip` folder has the source code of Saturn BIOS 6.0, a newer version than the one in the dupe, from Black Phoenix's [EmuFox emulator](https://gmod-creativity.github.io/GModCollection/creation/emufox-2f951f/).

Saturn Neo is a wired game console. It runs games from cartridges. Right now several games are available, like [Wired Super Mario (WSM)](https://gmod-creativity.github.io/GModCollection/#/p/wired-super-mario-5e68c2).

### Physical parameters

- CPU: 2x Zyelios CPU, 1.6MHZ (3.2MHZ total)
- RAM: 124KB RAM (60KB CPU0 RAM, 64KB CPU1 RAM)
- BIOS: Saturn Neo BIOS V.5.3 (4KB)
- Cartridge: up to 256KB cartridges (4 banks by 64KB)
- Extension slot: 2 devices
- Input: up to 2 controllers (joystick or gamepad)
- Screen: up to 4 console screens

### Usage instructions

Spawn it, and attach plugs to appropriate (named) slots. Press green button.

Use numpad to control the controller as following:

- 7 - **A**
- 9 - **B**
- 5 - **START**
- 8 4 6 2 - **Arrow keys**

**If green light does not come up, then you or server has old wire**

**If red light comes up, plug the screen in**

### Raw specification (for smart people, helps to build the console)

```text
All processor MEMBUS'es are connected to MAIN BUS!

Main bus:
Console screen bus    [0     ] [8192  ]
BIOS bus              [8192  ] [256   ]
Cartridge             [8448  ] [262144]
Extension bus         [270592] [196608]

Console screen bus:
Screen 1              [0   ] [2048]
Screen 2              [2048] [2048]
Screen 3              [4096] [2048]
Screen 4              [6144] [2048]

BIOS bus:
Input 1               [0  ] [8  ]
Input 2               [8  ] [8  ]
Input 3               [16 ] [8  ]
Input 4               [24 ] [8  ]

Extension bus:
Extension slot        [0     ] [131072]
Aux core bus*         [131072] [65536]

* - connected to 2nd wire CPU


There are 3 processors:
Main CPU
Aux CPU
ACPI CPU (input 1 to CLK, its always active)

All CPU's are linked to Main Bus (membus).
All CPU's are linked to data port (iobus).


Data port (all CPU's are connected to it):

INPUT:
[0] - Cartridge read rate
[1] - Extension slot rate
[2] - Aux core error output
[3] - Power button pressed*
[4] - Linked to output [4]
[5] - Linked to output [5]
[6] - Linked to output [6]
[7] - Main CPU error output

* - non-toggle button

OUTPUT:
[0] - Main CPU speed**
[1] - Front LED (work/error)
[2] - Aux CPU speed**
[3] - Power LED
[4] - Hardware error
[5] - Power state*** (1 - on, 0 - off)
[6] - Force reset (trigger 1 to reset)
[7] - Front LED #2 (network/extension)


** - CLAMP THIS TO 1000-50000 RANGE
*** - All processor CLK's are connected to power state


JOYSTICK INPUTS:
[0] - Left
[1] - Right
[2] - Up
[3] - Down
[4] - A
[5] - B
[6] - Start
[7] - ID

JOYSTICK OUTPUTS:
[0] -
[1] -
[2] -
[3] -
[4] -
[5] -
[6] -
[7] - Power/LED on joy
```

### Other saturn-based game consoles

**Shaitan-box:**

- CPU: Zyelios CPU, 1.6MHZ
- RAM: 60KB RAM
- BIOS: Saturn Neo BIOS V.5.3 (4KB)
- Cartridge: up to 256KB cartridges (4 banks by 64KB)
- Input: up to 2 controllers (joystick or gamepad)
- Screen: up to 4 console screens
- Very tiny design

**Saturn Black:**

- CPU: 2x Zyelios CPU, 1.6MHZ (3.2MHZ total)
- RAM: 124KB RAM (60KB CPU0 RAM, 64KB CPU1 RAM)
- BIOS: Saturn BLACK BIOS V.5.4 (4KB)
- Cartridge: up to 256KB cartridges (4 banks by 64KB)
- Extension slot: 2 devices
- Input: up to 2 controllers (joystick or gamepad)
- Screen: up to 4 console screens
- Image on screen rotates as you rotate game console unit. Kind of like iPhone.
- Completely flat and black design

Turn on by pressing numpad 0

### Screenshots

![image1](./image1.jpg)
![image2](./image2.jpg)
![image3](./image3.jpg)
![image4](./image4.jpg)
![image5](./image5.jpg)
![image6](./image6.jpg)
![image7](./image7.jpg)
![image8](./image8.png)
