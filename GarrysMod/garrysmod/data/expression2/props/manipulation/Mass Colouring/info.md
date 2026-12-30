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

> GModCollection Comment: The text below is the explanation of the author from the code.
>
> You need admin rights to change the props of other players.

### Usage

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

### Extra commands

- random - Sets all the props to random colours.
- rainbow - Attempts to colour all the props into a rainbow.
- invert - Inverts the colours.
- remove - Removes both material and colour.
- undo - Removes all changes made by this e2, on target's entities.
