# Expression 2 - Tron holo-models

## Details

### Author

- Author: Drfrev
- Aliases: Dr.Frev

### Publication Info

- Title: Tron holo-models
- Date (dd-mm-yyyy): 06-04-2011
- Source: https://web.archive.org/web/20110817084358/http://www.wiremod.com:80/forum/finished-contraptions/25451-tron-holo-models.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
>
> - `tron-wheel.txt`: wire `AdvPod` to the wirelink of an advanced pod controller and `CamCon` to the wirelink of a cam controller
> - `tron-gir.txt`: the robot is Gir
> - `chat-coder.txt`: opens a small window at the bottom of your screen. What you type there goes to the chat in code, and only players with the same chip can read it. It uses functions to draw windows (`dPanel` and `dTextBox`) that are not in normal Wiremod
> - `pathfinder-base.txt`: replace the text "the code that you want to trigger the search" with your own condition

Here are some random models I made when I was bored.

---

This is a little hut thing that I was planning to make into a 3d computer, but didn't finish because holoText didn't show up inside.

File: `hut.txt`

---

This is a vehicle that is best described as a Tron Wheel

### Controls

- W - forward
- S - backward
- A - left
- D - right
- R - flight mode (I never finished this part so it sorta sucks)
- Shift - speed up
- Space - jump

Just attach it to a seat, and add a Advanced Pod controller and a Cam Controller then wirelink those suckers up

File: `tron-wheel.txt`

---

This is just... a thing, really has no purpose whatsoever.

File: `model-3.txt`

---

This is my attempt at creating a small little robot friend, has no personality code. All it does is follow you in a straight line. Want to change the Disposition of it, go to line 87 and change Disp to a number between 1 and 10, where 1 is angry.  
You are free to add whatever code you want to this little fella'

File: `tron-gir.txt`

---

This isn't really a model... but ohh well.  
Have you ever wanted to have a secret conversation with your friend across a server but know that people can use e2 to hear everything you type, Not anymore... because you have the chat scrambler.  
Jacoby3000 helped make this

File: `chat-coder.txt`

---

And finally, yet another chip that isn't a model. An A* pathfinding code. I'm giving this out mainly because of everyone making it and acting like a freakin e2 god when all they are doing is a simple loop. If you don't understand this code just search "A* path finding" in google and you should find a tutorial for it.  
Note: this code is the absolute bare minimum, if you want to add height restrictions or other parameters you need to add it into the loop. This is just to help if you struggle with it.

File: `pathfinder.txt`

And if you want it without the hologram trail and whatnot:

File: `pathfinder-base.txt`

Sorry for the lack of pictures.
