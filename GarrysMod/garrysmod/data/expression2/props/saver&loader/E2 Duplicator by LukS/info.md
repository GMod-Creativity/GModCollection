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

Saves your contraption and spawns it again, also from a file on your PC. It only saves props with welds, no wires or entities. It cannot copy the props of other players.

### Instructions

1. Wire `RAM` to the wirelink of a fast memory, such as a flash EEPROM
2. Wire `Hud` to the wirelink of a hud indicator with a percent bar, A = 0 and B = 100

It needs the E2 constraint functions and the E2 function in `is-constrained-to.lua`, which has to be on the server.

### Commands

- `duplicate><radius>`: copy the props around the place you look at
- `restore><height>><angle>`: spawn the copy
- `save><file>><name>`: save the copy to a file
- `load><file>><name>`: load a copy from a file

You can also use the first letter. With a name, you can save more copies in one file.

If you get an error, the author says to turn off the line with `getMaterial()`.
