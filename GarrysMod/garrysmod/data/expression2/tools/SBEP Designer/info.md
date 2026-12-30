# Expression 2 - SBEP designer

## Details

### Author

- Author: cooldudetb

### Publication Info

- Title: SBEP designer
- Date (dd-mm-yyyy): 15-02-2010
- Source: https://web.archive.org/web/20100709174645/http://www.wiremod.com:80/forum/finished-contraptions/18194-sbep-designer.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: In `/mdl` you can also write a short name instead of the category number: `sw`, `dw`, `split`, `ht`, `ship`, `station`, `panel` or `other`. The chip saves a design as `SBEP_<name>`.

I've been spending the last few days working on a way to easily design and build simple and complex SBEP ships, space-stations and bases. This is the result.

The SBEP designer allows you to build all manner of ships and buildings using the smallbridge props of SBEP, in miniature scale.

- Your design can then be automatically built by the designer in real size.
- You can save and load designs.
- You can change the appearance of the design using skins.
- You can add, edit, move, rotate and delete pieces with ease.
- It's also quite easy to use (apart from the part library).

### How to set it up

Spawn an E2 chip on the ground with the designer code. Create a chair. Create a adv. pod controller and cam controller. Link them to the chair. Wirelink the E2's inputs to the adv. pod controller and cam controller. Done!

### How to use it

### Quick tutorial

Press shift. A new part will be created. It will be a 1/2 length corridor. Type in chat "/mdl 1 2". It will change to a normal corridor. Press W 4 times to move the corridor up a bit. Scroll your mouse wheel up. A hint will appear saying "2". Press shift again. A new part will appear. this part has an index of 2. Type in chat "/mdl 6 4" to change the part to a sphere bridge. Scroll the mouse wheel between indexes 1 and 2 to change the currently selected prop (blue). Press F to toggle the windows on the current prop. Type in chat "/skin 3" to change the design to the slybridge skin. Type in chat "/save test" to save the design as "test". Press the RMB to build the design.

### The controls are as follows

- Shift - Add part
- R - delete part
- W A S D Space Alt - Move part
- LMB - Rotate the current part
- RMB - Build the design
- Weapon change keys (default mouse wheel) - Change current part index
- F - Toggle windows (on supported parts)
- Mouse - move view

### Explanation of chat commands

`/mdl CATEGORY PART`  
The categories are as follows: 1 - Single-width parts 2 - Double-width parts 3 - Splitters 4 - Height Transfers 5 - Ship Parts 6 - Station Parts 7 - Panels 8 - Other  
The parts are any number from 1 upwards. If the part turns into an error, you know you've gone too far. The full category is in the code below.

`/skin SKIN`  
Skins are as follows: 1 - Scrappers (Default) 2 - White 3 - Slybridge 4 - Metal 5 - Dark

`/save NAME`  
Saves the current design under the name you choose.

`/load NAME`  
Loads the design with the specified name into the designer.

### Known issues

Some props might not be correctly aligned with the grid. If you find one, please tell me.  
Some props may have different skins to the rest. If you find one, please tell me.  
You must manually weld the built version of the design.  
Not all props are in the library. If you really want one, tell me.

**NOTE - REQUIRES holoModelAny()**

![image1](./image1.jpg)
