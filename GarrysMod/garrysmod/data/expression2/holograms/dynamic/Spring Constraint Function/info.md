# Expression 2 - Spring Constraint Fuction Re-Release [Big Update]

## Details

### Author

- Author: Pyr

### Publication Info

- Title: Spring Constraint Fuction Re-Release [Big Update]
- Date (dd-mm-yyyy): 09-05-2010
- Source: https://web.archive.org/web/20100711101722/http://www.wiremod.com/forum/finished-contraptions/19919-spring-constraint-fuction-re-release-big-update.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The text below is the explanation of the author from the code.
>
> It connects holograms to each other with springs, so they bounce and swing.
>
> - Spring function ball: an example of a ball made with springs
> - Spring function: the empty function to make your own
> - Spring constraint builder: make and connect holograms in the game
>
> **Your own springs**
>
> Add two lines for every spring:
>
> - `ConstrainHolo:pushVector2(vec2(1,2))`: connect hologram 1 and 2
> - `ConstrainHolo:pushVector4(vec4(20,2,1,1))`: the distance, the strength, the damping, and 1 to see the spring or 0 to hide it
>
> Too much strength makes the springs explode.

### Spring constraint builder

- M1 = create holo
- M2 = create constraint
- E = move holo
- E + M1/M2 = push or pull holo
- type `!d` to make constraints use the current distance holos are set.
- type `!d <num>` to set the next constraints' distance.
- type `!print` to generate the code to constrain the holos.

### Spring function

Create your holos and constraints here!  
If you use a loop to create your holos, use a variable other than I.

To create gravity, use a loop to set:

```plaintext
Data["M<holonumber>",vector] = vec(0,0,-2)
```
