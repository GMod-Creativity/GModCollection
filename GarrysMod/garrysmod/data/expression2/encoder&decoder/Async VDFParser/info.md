# Expression 2 - [E2][Library] Async VDFParser

## Details

### Author

- Author: ILOVEPIE

### Publication Info

- Title: [E2][Library] Async VDFParser
- Date (dd-mm-yyyy): 31-07-2012
- Source: https://web.archive.org/web/20130211101450/http://www.wiremod.com/forum/finished-contraptions/30297-e2-library-async-vdfparser.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Turns VDF files, the format that Valve uses, into tables that you can use in E2. An example is the item list of Team Fortress 2.

Put `#include "vdfparser"` at the top of your code. There is also a small code to test it.

- `canParseVDF()`: is it ready to start or finished
- `parseVDF()`: read the text of a VDF file
- `getParsedVDF()`: get the tables

Big files take very long and can cause lag. The item list of Team Fortress 2 takes more than an hour. Keys without quotes do not work.
