# Expression 2 - [E2-Holo] Holographic interface

## Details

### Author

- Author: feha
- Steam Profile: https://steamcommunity.com/profiles/76561197972236094

### Publication Info

- Title: [E2-Holo] Holographic interface
- Date (dd-mm-yyyy): 12-03-2010
- Source: https://web.archive.org/web/20100706074524/http://www.wiremod.com:80/forum/finished-contraptions/18718-e2-holo-holographic-interface.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Weld the chip to a seat, look at the slider, the joystick or the button and hold `Mouse 1` to use it. The outputs are `SliderValue`, `JoystickValue` and `Toggle` (the button). The pictures of the author are lost.

Ok, I have made a little holo interface, which is just a slider and a joystick (meant for a spaceship, thrust with slider and pitch/roll with joystick).

The slider and joystick range from -1 to 1, and the joystick outputs a 2d vector where x is roll and y is pitch.

I got a slight problem though, with the holos "shaking" when you use them, and it is (probably) because of my initial equation not being exact for it, making the outcome a slight overshoot. If you for example press far from the joystick it will shake much at start, then close into where you actually hold (so the shake is also based on range from holo). The slider got same problem, just not as noticeable. If anyone could help me with this part I would be happy.

I figured this out myself, by reading up on line-point intersection.

### Credits

- myself - as I coded everything
- adadr - can get credit for almost anything I've done with holos so far (he gave me a code I use as "holotraces"). I used his code at first, but now I figured out how to use line-plane intersection math. So he gets credit for giving me some code I used at start when I coded this.

### Updates

EDIT: Updated code with a button, some repositioning, and positioning stuff now is made local to the base holo, not pod.

EDIT3: Updated code with point-line intersection code, some tweaking to positions and scale, some other tweaks and a hell of a lot of comments (including explanation of line-point intersection).
