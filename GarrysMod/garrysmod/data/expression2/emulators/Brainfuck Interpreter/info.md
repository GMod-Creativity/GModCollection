# Expression 2 - Brainfuck On the Fly Interpreter

## Details

### Author

- Author: Yevano

### Publication Info

- Title: Brainfuck On the Fly Interpreter
- Date (dd-mm-yyyy): 20-02-2011
- Source: https://web.archive.org/web/20130315090832/http://www.wiremod.com/forum/finished-contraptions/24961-brainfuck-fly-interpreter-2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `GPU` to a GPU screen and `Input` to a wired keyboard, and put your program in `Code` at the top of the chip. The dupe and the picture of the author are lost.

[Brainfuck](https://en.wikipedia.org/wiki/Brainfuck)

I got inspired by someguynamedpie's recent post of his [BF 2 E2](https://web.archive.org/web/2012/http://www.wiremod.com/forum/finished-contraptions/24935-brainfuck-2-e2.html) contraption. This works a lot like his, but instead of outputting an E2 file, it compiles on the fly. This means as soon as you give it some BF code to work with, it will start running the program. Here's some of the details:
- It's now pretty fast (does a bit over 4000 instructions/sec at max although loops are slower)
- Gets input from a wired keyboard
- Outputs to a GPU screen
- Uses a stack to keep up with brackets "[]"
- The E2 stops on program end (durr)
### What it still needs
- Support for newline and backspace (actually I don't know if real BF has backspace)
### Known bugs
- Whitespace in BF code makes it slow down a lot [FIXED]
- Brackets within brackets don't work. [FIXED]

Please post suggestions, bugs, and your own BF programs!

Note: Make sure the keyboard is wired to the E2's "Input" input. This will be addressed in the next release.
