# Expression 2 - Mass Colouring

## Details

### Author

- Author: Flamme
- Steam Profile: https://steamcommunity.com/profiles/76561197987105591

### Publication Info

- Title: Mass Colouring
- Date (dd-mm-yyyy): 31-03-2013
- Source: https://web.archive.org/web/20150304055628/http://www.wiremod.com/forum/finished-contraptions/31656-mass-colouring.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The pictures of the author are lost.

### What is this, what does it do?
This e2 finds every entity owned by a player you (or anyone else you have allowed to use it) specify through the chat, and colours them according to your wish.
### How to use it?
All you have to do is to spawn the e2 on the ground, and tell the e2 what to do through the chat:
```plaintext
!colour <prop owner's name; or * for all> <Predefined colour>
!colour <prop owner's name; or * for all> <N>,<N>,<N>,[N]
```
N is a value between 0 and 255, in the format of Red Green Blue [Alpha].

You can use any amount of colours or vectors, for example
```plaintext
!color Ernst blue 20,255,20 red pink
```
would make all Ernst's entities blue, 20,255,20 which is green, red or pink.
### Examples
```plaintext
!colour flamme blue
!colour flamme 50,0,0 pink
!colour flamme random
!colour flamme rainbow
!colour flam invert
!colour flam 255 200 150 100 50 0
!colour flam undo
```
### Extra commands
- random - Sets all the props to random colours.
- rainbow - Attempts to colour all the props into a rainbow.
- invert - Inverts the colours. I made a nyancat for showcase of this... Took me near an hour to type in the pixels
- remove - Removes both material and colour.
- undo - Removes all changes made by this e2, on target's entities.

Keep in mind if you want to be able to target everyone, you might need administration powers due to propprotection.. Other than that, try not to piss people off too much
### Changes
11-04-2013 - v2
- You can now invert the colours of a prop.
- Rather than saying "200,200,200" you can now say "200", same goes for other vectors.
- Added "undo", you can now roll back all changes made by the e2, on the specified player's entities.
- Few performance improvements, as if that was needed.
