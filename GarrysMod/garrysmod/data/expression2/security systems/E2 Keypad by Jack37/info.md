# Expression 2 - E2 Keypad

## Details

### Author

- Author: Jack37
- Steam Profile: https://steamcommunity.com/profiles/76561198010514822
- Github: https://github.com/Jack37

### Publication Info

- Title: E2 Keypad
- Date (dd-mm-yyyy): 06-02-2011
- Source: https://web.archive.org/web/20110208001014/http://www.wiremod.com:80/forum/finished-contraptions/24721-e2-keypad.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The code is `1234`. Change `Pass` in the code to use your own. The pictures and the video of the author are lost.

Hey guys.

I want to show you my E2 Keypad. It requires prop core enabled so it can spawn buttons, and display segments.

It works like a regular keypad, it has 2 outputs, valid and invalid.
### Settings
In first() you can set:
- Password in range 0-9999 or none ()
- Secure mode (1 or 0)
- Values to output when correct and wrong code entered
- Length in seconds to hold these values
### Chat commands
While looking at the keypad you can use these chat commands:
- `-set number` - this will set code to number
- `-set` - this will set code to the code that is currently entered
- `-remove` - this removes the keypad
- `-secure number` - this will change secure mode to 1 or 0, depends on number entered
- `-pass` - this will hint you the code if you forgot it
