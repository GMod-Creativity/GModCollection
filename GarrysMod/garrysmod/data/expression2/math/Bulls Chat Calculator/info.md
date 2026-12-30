# Expression 2 - Bulls Chat Calculator

## Details

### Author

- Author: Bull
- Steam Profile: https://steamcommunity.com/profiles/76561197970199310
- YouTube: https://www.youtube.com/@l3uII

### Publication Info

- Title: Bulls Chat Calculator
- Date (dd-mm-yyyy): 08-07-2009
- Source: https://web.archive.org/web/20110429092327/http://www.wiremod.com/forum/finished-contraptions/11905-bulls-chat-calculator.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

I saw the thread about the 1000 line calculator, which made me decide to make my own.

### Usage

Simply spawn the chip. Say `calc` followed by a mathematical question. Caps and spaces are irrelevant.

### Operators

```plaintext
^ * / + - ( )
```

The expression should go through it properly, first whatever is between () then ^, *, /, + and -.

- `calc (5+5)*10` returns 100
- `calc 5+5*10` returns 55

Other examples:

```plaintext
calc 19 * 17 - 10
calc 17*(876/746-6)
calc 2^(4*2-3)
calc 10/( (165-145)*(153+1) )
```

### Error handling

None, if you make an error it simply spits out #INF or nothing at all.

Have fun.

PS: Change the # at the bottom if you want to switch to concmd.

On a side note: I had to use a `LS=LS:replace( "(" , "<")` workaround, because find(S) spits out errors when you try to find "(" , ")".
