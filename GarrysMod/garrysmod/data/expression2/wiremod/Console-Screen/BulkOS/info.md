# Expression 2 - BulkOS > Oh gosh.

## Details

### Author

- Author: Filipe

### Publication Info

- Title: BulkOS > Oh gosh.
- Date (dd-mm-yyyy): 11-01-2010
- Source: https://web.archive.org/web/20100714100751/http://www.wiremod.com:80/forum/finished-contraptions/17283-bulkos-oh-gosh.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `S` to the wirelink of a console screen, `CharIn` to a keyboard, and `Switch` to a button that restarts the system. The dupe is not in the post, only the code.
>
> - To receive messages the code uses `recvstr` and `recvnum`, not `rcvstr` and `rcvnum`
> - There are more commands in the code: `inc` and `dec` (one more or one less), `inv`, `swap` and `store`
> - A file with the name `startup` starts by itself
> - The example program of the author is also in `testprogram.txt`

### BulkOS version 2

I've been slowly venturing into OS design, now, before I proceed, I'd like to state very clearly that I don't really know anything on the subject, and I'm sure a lot of people here will frown at the way I've made this, but it was a fun project, one that I'm going to build on, and I'll probably be back in a week or so with something just a little bit better.

### Features

**BulkOS**'s core is at its two memories, a table and an array, the memory can be looked as a sort of RAM, while the table is a filesystem. All operations involve manipulating this data to achieve a goal, but I'll detail this further down. Alongside the memories there is the debugging console, which handles (in a slim 5 or 6 lines) the visual output, allowing me to easily call it anywhere in the code, it's really pretty basic stuff. On top of that is the action stack...now, I did not implement this action stack right from the start, and if you look at the code you'll see that certain functions bypass it completely (I've already seen some effects of this on the OS, but nothing major), the action stack is not much more than a buffer that runs the commands through the interpreter in the order they arrive.

For organization's sake (I'm already confusing myself by now), here's a neat feature list:

- Number and String support for most functions where applicable.
- Robust debugging console that takes care of most of the heavy lifting, including multi-line support.
- Keyboard and chat input.
- 4 OUT and 4 IN ports allow interface with other systems and contraptions.
- 'Network' functions allow wireless communication through global variables.
- File functions, load, read, write or append.
- Persistent file-system.
- Ability to save program-specific memory sets, with their own name (saved as slots in the filesystem table).
- Simple math functions between memory cells, add, multiply, divide or subtract. Increment and Decrement are also supported.
- Write your own programs using bulkcode, which supports almost all commands, and various functions and operators such as:

1. All memory handling commands, move data between cells, math operations, call system operations, file functions, and even load other programs inside the current program.
2. Primitive branching, call actions if specific conditions are met (a very basic form of IF statements)
3. FOR loops, WAIT and DELAY allow you to control flow.
4. Run programs directly from a file, with some tinkering you can even rewrite the program you're running it and saving it to the original file it was ran from. It's tricky, but possible.
5. The ability to run programs to interface with external systems, such as controlling a simple bot.
6. Much more, there's really a lot that can be done with its basic building blocks.

### Example

Here's an example program written in bulkcode (I'm not that good with names, really):

```plaintext
file testprogram
setnum 2 1000,
beep 1,
inc 1,

prt The pitch is currently:,
prt 1

wait 2,

prt Here we go again :D,
run testprogram,
end
```

This creates a **file** or **function** (this ambiguity is due to the fact you can use this to write plain text to the filesystem, if you need to) called 'testprogram', and what it does is the following:

1. Sets memory cell 2 to 1000, we'll use this value further down the code.
2. BEEP's using the beep function, the beep's pitch refers to the value in memory cell 1.
3. Increments 1 to memory cell 1 (inc always increments 1, use add for other values). We never set memory cell 1's value, in this case it's not important.
4. Print to the console a message, and the value of memory cell 1.
5. WAITS for the period of time specified in cell 2, in this case, 1000 milliseconds. The wait function is performed on the action stack, halting any code from being interpreted until the time is up.
6. Prints another message.
7. Runs the program again, thus looping it.

Pretty simple, right? In this manner you can write some pretty complex programs, and if I'm not mistaken, affect nearly all aspects of the system.

### The ugly

Now, I'm not going to lie, this system is a bit of a pain to use, and there's ALOT of things I did wrong, or did not take into consideration when I started working on it (yesterday).

- I wasn't thorough in the way data is input in the memory, right now I either ONLY allow you to input values directly (i.e. this cell is equal to bacon), or ONLY allow you to get value from one place to the other (i.e. this cell is equal to the contents of this other cell). This makes writing simple programs harder than it should be, by forcing you to first declare a bunch of memory values manually, or through another function. This is one of the main things I'll fix in the next version.
- The code isn't nearly as efficient as it could be, and I'm not quite sure why I used timers for system functions.
- The Actions stack seems to lose operations every once in a while.
- It's really really really really easy to force the system into an endless loop. I had to add a physical switch to it just to restart it on these occasions.
- While it handles it to an extent, if you run two programs or more at the same time, you'll more than likely cause all of them to terminate.

### Learn me how plz

First of all, you're a lunatic. Second, I'd really appreciate if you posted any programs you might do for any chance. EVEN if you don't test them, I'd really like to see how **you** use the code.

I'll try to keep this as simple as possible, here goes nothing!

### Memory operations

Memory operations are simple. When I refer to SOURCE or DESTINATION, I'm talking about memory indexes, a number such as 1 2 or 27, this number marks your data's position in the memory.

`setnum DESTINATION VALUE`  
Sets the destination's cell to the value specified, must be a number.

`setstr DESTINATION VALUE`  
Same as above, must be a string value.

`putnum DESTINATION SOURCE`  
Puts the contents of the source into the destination. The source's contents are not affected.

`putstr DESTINATION SOURCE`  
Puts the contents of the source into the destination. The source's contents are not affected.

`putnumdb DESTINATION SOURCE`  
Puts the source's contents into the filesystem (table) under the STRING name specified in the destination cell. Stores as number.

`putstrdb DESTINATION SOURCE`  
Puts the source's contents into the filesystem (table) under the STRING name specified in the destination cell. Stores as string. You can actually use this to store programs written through other methods.

`getnumdb DESTINATION SOURCE`  
Gets the data stored in the filesystem under the STRING name specified in the SOURCE cell, and puts them in the DESTINATION cell. Gets a number value.

`getstrdb DESTINATION SOURCE`  
Gets the data stored in the filesystem under the STRING name specified in the SOURCE cell, and puts them in the DESTINATION cell. Gets a string value.

### Math functions

`add DESTINATION SOURCE`  
Adds the contents of SOURCE to the DESTINATION, the contents of SOURCE are not affected.

`mul DESTINATION SOURCE`  
Multiplies the contents of SOURCE with the contents of DESTINATION, the contents of SOURCE are not affected.

`sub DESTINATION SOURCE`  
Subtracts to the contents of SOURCE the contents of DESTINATION, the contents of SOURCE are not affected.

`div DESTINATION SOURCE`  
Divides the contents of SOURCE with the contents of DESTINATION, the contents of SOURCE are not affected.

### File functions

`load SOURCE`  
Loads the file with the name specified as a STRING at cell SOURCE, no data is actually placed anywhere, for that you need...

`read DESTINATION SOURCE`  
Reads the data from the file specified as a STRING at cell SOURCE and places them in cell DESTINATION.

`write DESTINATION SOURCE`  
Write the data in cell SOURCE to the file specified as a STRING in cell DESTINATION.

`append DESTINATION SOURCE`  
Append the data in cell SOURCE to contents of the file specified as a STRING in cell DESTINATION.

`remove DESTINATION`  
Removes the file specified as STRING in cell DESTINATION from the server.

### Networking functions

`connect NAME`  
Connects to a global variable group with the specified name, persists unless the system is restarted or another connection is made.

`sendstr DESTINATION SOURCE`  
Sets a global variable at DESTINATION with the contents of SOURCE. DESTINATION refers to a memory cell that must be set to a number value. Sends string data.

`sendnum DESTINATION SOURCE`  
Sets a global variable at DESTINATION with the contents of SOURCE. DESTINATION refers to a memory cell that must be set to a number value. Sends number data.

`rcvstr DESTINATION SOURCE`  
Reads and deletes the contents from SOURCE and places them in the memory at DESTINATION. String value.

`rcvnum DESTINATION SOURCE`  
Reads and deletes the contents from SOURCE and places them in the memory at DESTINATION. Number value.

### Branching and loops

`equal A B ACTION`  
Compares cell A to B, if they are equal, do ACTION, usage example:  
equal 1 2 prt Printing some text to console yay!  
**Only one action can be performed.**

`notequal A B ACTION`  
Compares cell A to B, if they are NOT equal, do ACTION.

`less A B ACTION`  
If A is less than B, do ACTION.

`more A B ACTION`  
If A is greater than B, do ACTION

`for VALUESTART VALUEEND ACTION`  
(here's that ambiguity I mentioned earlier). Loops ACTION X times, a single action is allowed. VALUESTART and VALUEEND represent the interval, and are set directly (as in, do not point to a cell, use the actual values).

`break`  
Clears the action stack, stops the current processes or program.

### Files/Programs

`file FILENAME`  
Opens the editor to create a file with the specified name, at this point you input commands in order.  
**IMPORTANT -> You can use your ENTER key to input various lines of commands, but you MUST use a comma ( , ) at the end of each line!**

`end`  
Used to terminate the editor and save the file/function to the filesystem (table) under the previously specified filename, **does not nest.**

`run FILENAME`  
Opens and runs the contents of FILENAME as a program.

`runfile FILENAME`  
Shortcut. Reads and loads the contents of the specified file as a program.

`runfile script`  
Shortcut, when called will run the contents of script.txt, assuming it was previously loaded.

### Output and input

I sort of screwed up a bit in this one, but it works well enough.

`out PORT SOURCE`  
Puts the contents of SOURCE in output PORT (1-4).

Reading inputs is slightly trickier, tho... Inputs are stored in cells 901 to 904, use the other available functions to read the data contained in them.

### System operations

System operations work in a slightly different way as everything else, they are called with the 'do' prefix, and then the name you will input will start a timer with that string name, thus clk'ing any timers already existent with that name, running it.

`do reset`  
Resets the system, all unsaved data will be lost.

`do clear`  
Clears the debug screen.

`do reload`  
Reloads the last loaded file.

`do dumpmem`  
Dumps the current memory to the filesystem and saves the file. Overwrites any other content stored with this command.

`do loadmem`  
Loads the stored memory from the filesystem, all data in the memory prior to using this command is lost.

### Generic

`prt WHAT`  
If given a CELL ADDRESS, it will print its contents to the debug console, if given a TABLE name, it will print its contents, if it returns nil, it will print whatever you tell it to, so you can print random blabber with it as well.

`prtmem START END`  
Prints the contents of all the cells in the specified index interval.

`beep [optional SOURCE]`  
Plays a short beeping noise, useful for debugging. If provided, it will play the beeping with the pitch specified in the contents of cell SOURCE. You can actually make a simple midi player of sorts with it.

`wait SOURCE`  
Stops the Action stack's actions for the period of time specified in cell SOURCE. Can be used to control program operation speed. Does not persist

`delay SOURCE`  
Similar to the above, but applies to ALL stack actions, and persists between use, this controls the whole system's speed.

### Controls

#### PGUP and PGDOWN

While using the keyboard, these push the contents of the screen up or down, you might find a practical use for them.

#### CHAT INPUT

If you're in a laggier server and the wire keyboard just isn't cutting it, you can use chat input (Warning: not limited to owner, and no hideChat() enabled by default!) to run commands just as if you were using the keyboard. To do so, just input your messages with `>` in front. Simple!

**Whew, that's it, I think!**  
I'm most definitely forgetting something, I can feel it, but if you decide to take it for a ride, you'll certainly find all its features very easily.

This is all but perfect, but I've had a lot of fun working on it, and I hope at least some of you will have some fun with it as well, even if only for a couple of minutes. Post your programs and accomplishments, and your comments, feedback and ideas, I'll definitely appreciate it!
