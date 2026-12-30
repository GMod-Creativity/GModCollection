# Expression 2 - [E2] Projectile Lead Formulas: More complex than you think

## Details

### Author

- Author: xixo12e
- YouTube: https://www.youtube.com/@xixo12e

### Publication Info

- Title: [E2] Projectile Lead Formulas: More complex than you think
- Date (dd-mm-yyyy): 21-12-2010
- Source: https://web.archive.org/web/20101223052236/http://www.wiremod.com:80/forum/finished-contraptions/24015-e2-projectile-lead-formulas-more-complex-than-you-think.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
>
> - `gdc-fire-control.txt`: the code for GDC weapons. Weld the chip to the gun and wire `T` to the target
> - `lead-formula-explained.txt`: how the author got to the formula, step by step

Well, let's start off by saying that I think I have made a huge leap in terms of lead equations. Now to most of us, the essential lead equation is the following.

```plaintext
Aim Position = (Targets Velocity * Distance from Gun to Target at Time = 0) + Target's Current Position
```

Here's why that is fundamentally flawed. If you think about it, that only takes into account the position the target is currently at. (Time from shot, or **t** = 0) And since our projectile won't be hitting the target at t = 0, the formula is flawed. A projectile that hit the target at t = 0 would be an instantaneous hit, or a hitscan weapon.

Instead, I took the approach of deriving a custom lead formula. For the math nerds among us, I've listed that in `lead-formula-explained.txt`.

So, all in one big thing here is the formula for lead

```plaintext
LeadPos=(TgtVel*(TgtPosCur+GunPos)/(TgtVel-(ShootDir*ShellVel)))+TPosCur
```

### Testing

Though I didn't test the conventional formula in years (the many hours I spent on it were fruitless), testing of my listed formula yielded some surprising results. Testing with a GDC PKM (the E2 code is for this), I managed to score several hits on fast moving targets at range. The only drawback is that this works best with constant-velocity objects and is not designed to account for acceleration. The code is for a general series of GDC (Generic Default's Combat) weapons. Simply change the MzVel variable to the velocity of your weapon, input a target, and you are good to go!

### FAQ 1

How is this any different from Gunnanmon's code?

Though I can't quite tell what he meant when doing that, it does not appear to be designed for guns so much as it is for missiles. Though this was tested with guns, I have no doubt it could be ported to a missile version. His code also attempts to calculate the lead position without apparently doing any algebraic solving. My approach was to solve for the time at the lead position, then calculate the lead position.

### Credit

**I have nothing wrong with people using or modifying this code in any way. But by all means, credit me with either a named E2, chat blurb, or some other conspicuous (easy to see, out in the open) method. The following are good examples of credit.**

```plaintext
Named E2: @name Missile (uses Xixo12e's lead formula)
Blurb: if(first()|duped()){concmd("say This contraption uses Xixo12e's lead formula.")}
```
