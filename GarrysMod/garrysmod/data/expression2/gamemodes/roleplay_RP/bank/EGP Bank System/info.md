# Expression 2 - [E2/EGP] Bank System

## Details

### Author

- Author: cristophercct

### Publication Info

- Title: [E2/EGP] Bank System
- Date (dd-mm-yyyy): 18-12-2010
- Source: https://web.archive.org/web/20101220145105/http://www.wiremod.com:80/forum/finished-contraptions/23985-e2-egp-bank-system.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: How to wire it:
> - `bank-main.txt`: wire `EGP` to the screen, and `E` to something that gives the player
> - `bank-shop.txt`: wire `EGP` to the screen of the owner, `EGP2` to the screen of the customer, and `E` the same as above
>
> It is not real DarkRP money. The pictures of the author are lost.

Hello, I made a bank system to use in RP.

It has a main Bank System, to Deposit, Withdraw and Check Balance. And a secondary system to use in shops, the owner types the value, and the client confirms it.

But it uses global variables, that means, when the server closes, the money is lost. I tried to make a file system to save, but it did not work. Any ideas are welcome.
### Shop
1. Type the value and press OK. It has a keypad lock.
2. The client views the value, and confirms by pressing the button.
3. If he has money, the payment is confirmed. If he hasn't money, an error message is shown.

**Ps: Some things are in Portuguese, because I'm from Brazil**
