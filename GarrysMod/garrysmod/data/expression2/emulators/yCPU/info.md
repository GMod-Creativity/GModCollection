# Expression 2 - yCPU

## Details

### Author

- Author: Yevano

### Publication Info

- Title: yCPU
- Date (dd-mm-yyyy): 04-03-2011
- Source: https://web.archive.org/web/20130118123345/http://www.wiremod.com/forum/finished-contraptions/25107-ycpu.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

yCPU is an E2 that runs yASM, which is a semi-machine code language made of hexadecimal, semicolons, and colons.

Syntax is:

- Opcodes = Op,Param1,Param2; e.g. `0001FFBA0439;`
- Labels = Label Name: e.g. `C2AA:`

The opcodes are in `opcodes.txt`.

There are still a few semi-important opcodes to add, which will be done soon. This is actually going to be used in another project I'm working on, so I will most likely keep adding stuff for a while.

### Features

- has mov opcodes
- has arithmetic opcodes
- has a couple of trig operations (I'll add more later)
- has string support
- has unconditional and conditional jumps (I'll be adding more types of conditional jumps soon)
- has calling
- has a stack which can be pushed and popped
- has ports which can interact with wire, along with a couple of opcodes for making yCPU run at 1 instruction per tick.
- it's cool as hell
- has SOME error codes (there are still a lot of missing error codes and handling)

### Known bugs

- No known bugs so far

### What it does

When the E2 is first uploaded, it goes into the preprocessor, which puts the code into an array, and then finds where all the labels are and puts their positions and names into an array. Once preprocessing is done, the code is executed. If execution finishes, the E2 stops.

### Ok, so what do I do with it?

You could program with it if you for some reason don't want to use zCPU :P

Have fun! Please tell me about any bugs or things I should add. No pics because it's just an E2. I could post a picture of an E2 but you guys probably know what those look like :P

UPDATE 3/5/11: Fixed preprocessing and made labels a lot more efficient.
