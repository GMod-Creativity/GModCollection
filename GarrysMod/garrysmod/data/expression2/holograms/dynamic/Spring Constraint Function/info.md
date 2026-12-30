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

> GModCollection Comment: About the files:
>
> - `spring-function-ball.txt`: the ball demo
> - `spring-function.txt`: the bare function to make your own
> - `spring-constraint-builder.txt`: the GUI editor
>
> Too much stiffness makes the springs explode. If you use a loop to create your holos, use a variable other than `I`. The picture of the author is lost.

Gigantic update and I couldn't find the old thread.

I realized what I did wrong in the last version and fixed it. What I did was isolate all the movement data so energy didn't travel through the whole constraint.  
This has been fixed and it looks great now!

I also used a while() loop instead of a for() so it won't overload no matter what. It'll just be slow ;3.
### Constrain two holos
Now for the explanation on how to use the function, and to have the bare function itself so you can make your own. ;3

To constrain two holos, you must add this code:
```plaintext
ConstrainHolo:pushVector2(vec2(1,3))
ConstrainHolo:pushVector4(vec4(28,3,1,1))
```

The first 2d vector contains the two holos you wish to constrain. In this case, we are constraining holo 1 to holo 3.

The second variable is a 4d vector. The first variable in the vector is the desired distance you want the holos to be separated [28]. The second variable is the strength or stiffness of the spring [3]. The third variable is the damper, or how much energy is lost when idle [1]. The final variable determines if you want a visual spring or not [1]. (1 = yes, 0 = no)

So the final translated code would look like this:
```plaintext
ConstrainHolo:pushVector2(vec2(<HOLO1>,<HOLO2>))
ConstrainHolo:pushVector4(vec4(<DESIRED DISTANCE>,<STIFFNESS>,<DAMPAGE>,<VISUAL SPRING>))
```
### Constrain one holo to a position
Now if you just wanted to constrain ONE holo to a certain position, similar to a chain chomp, then use this code below:
```plaintext
ConstrainHolo:pushVector4(vec4(owner():aimPos(),1))
ConstrainHolo:pushVector4(vec4(10,5,5,0))
```

In the first line, we added a 4d vector containing the position coordinates, and the holo to constrain to the coordinates. In this case, we are constraining holo number 1 to the owner's aim position.

The second line is the same as last time, in this case the distance is 10, stiffness is 5, dampage is 5, and there is no visual spring.

Translated code:
```plaintext
ConstrainHolo:pushVector4(vec4(<POS>,<HOLONUM>))
ConstrainHolo:pushVector4(vec4(<DESIRED DISTANCE>,<STIFFNESS>,<DAMPAGE>,<VISUAL SPRING>))
```
### Gravity
If you want to add gravity or set movement data, use this code:
```plaintext
Data["M<HOLONUM>",vector] = vec(0,0,-1)
```

NOTE: For non-static, single holo constraints, you may need it to update every frame. Do NOT use "pushVector4" to set the constraint data.  
Use something like `ConstrainHolo[31,vector4]=<loldata>`, that will keep it from adding a new constraint every frame.

That's it for explaining the functions. Show me what you make and leave me some feedback!
### GUI editor!
- M1 = create holo
- M2 = create constraint
- E = move holo
- E + M1/M2 = push or pull holo
- type `!d` to make constraints use the current distance holos are set.
- type `!d <num>` to set the next constraints' distance.
- type `!print` to generate the code to constrain the holos.

You can't undo or remove holos yet, I'll get to that...
