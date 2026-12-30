# Expression 2 - {Release} Monkey Ball!

## Details

### Author

- Author: Muffin Burglar

### Publication Info

- Title: {Release} Monkey Ball!
- Date (dd-mm-yyyy): 05-07-2010
- Source: https://web.archive.org/web/20100709174715/http://www.wiremod.com:80/forum/finished-contraptions/21209-release-monkey-ball.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: You have to build the chair yourself. The picture and the video of the author are lost.

Hey everyone, I've been working on this E2 for about a month, and I decided it was complete enough to make a release thread for it.
### Description
Super Monkey Ball and Super Monkey Ball 2 (GC) were some of my favorite games ever, and in honor of those games, I created an E2 that simulates Monkey Ball in Garrysmod!
### Requirements
To use this E2, you'll need...
- Wiremod (Durrr)
- PHX3
- Unofficial Wiremod (Prop Core to be exact)
### Instructions
There are a lot of instructions, so I'll try to explain them as best as I can.

Now, when you spawn it, a bunch of hints will come up. These give you instructions on how to place the start, end, and resetting positions:
- `+start` - Looking at a prop, this sets the position that the ball resets to, or the 'spawn' position. Typing `-start` will remove this.
- `+end` - Looking at a prop, this sets the position of the finish point, or the ending position. Typing `-end` will remove this.
- `+reset` - I have to admit, this is a bit confusing, I couldn't think of an easier way to do this. Basically, when looking at a prop, it sets that prop to the resetting position, what this does is when the ball falls below the resetting position, it resets to the start position.

Once these three are set, you'll be prompted with the option to create a timer. What this does is it sets a timer every time you spawn. If this timer runs out, you reset.
- `+timer <time>` - After '+timer' goes the time, in seconds.

If you don't want a timer, just type `+next`

After you're done with this step, the ball you're controlling will spawn.

When you get in the chair, use WASD to control it, space to jump (Togglable)  
Pushing shift is a manual reset.
### Commands
You will also get prompted with a huge amount of commands, I'll go through them one-by-one.
- `+cp` - Sets the prop you're looking at as a checkpoint, if the ball goes over it, it activates, and if you fall off, it resets to the checkpoint, until you get out of the chair or beat the level.
- `+lava` - Lava does basically the same thing as the resetting prop, but instead of it resetting when the ball goes lower, it resets when the ball goes on top of the lava.
- `+tp` - Makes the prop you're looking at a teleporter, when 'stepped' on, it 'teleports' you to the destination prop. To set the destination, push E on the prop after you've entered the command.
- `+jp <power>` - Makes the prop you're looking at a jumppad, when stepped on, it flings you up in the air. The number after that (and it has to be 1-10) tells the jumppad how much power to fling you with.
- `+restart` - Resets the E2, bringing you back to the first step.
- `+help` - Brings up the commands again.

Also, typing - before either "+cp", "+lava", "+jp", or "+tp" removes the one that you're looking at (obviously doesn't work if you're not looking at one)
### Limits
Also, seeing as I'm a horrible optimizer, the code DOES exceed quota, in extreme cases, to show you how extreme these cases are, I did a stress test, this is what I concluded:

It took approximately...
- 63 Teleporters to exceed the quota
- 156 individual lava entities to exceed quota
- 84 checkpoints to exceed quota
- 10 jumppads to exceed quota (Be careful with these, they are extremely unoptimized, and I can't think of a way to optimize them.)

Yeah so that's pretty much it, please, any ideas, suggestions, bugs, tips, whatever, don't be afraid to comment
### Credits
Thanks a bunch to Dr.Frev for code help.
