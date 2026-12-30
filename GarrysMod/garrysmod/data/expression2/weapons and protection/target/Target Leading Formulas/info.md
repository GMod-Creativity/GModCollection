# Expression 2 - [E2] Target Leading Formulas V. #INF

## Details

### Author

- Author: xixo12e
- YouTube: https://www.youtube.com/@xixo12e

### Publication Info

- Title: [E2] Target Leading Formulas V. #INF
- Date (dd-mm-yyyy): 02-06-2011
- Source: https://web.archive.org/web/20130216132411/http://www.wiremod.com:80/forum/finished-contraptions/26101-e2-target-leading-formulas-v-inf.html
- Source: https://www.youtube.com/watch?v=7eHkBKGRVLg
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `Target` and `Gun`, and aim your turret at the output `LeadPos`. The code is set up for a GDC gun. For another weapon, change which `if(1)` and `if(0)` is used and fill in the speed of the shot.

So here is what I have been looking for ever since I started playing GMod. I'm letting the cat out of the bag.

**What it is:** A formula to (insanely) accurately hit a moving target with a non-instantaneously traveling projectile

### Results

- Effective enough to reliably shoot down individual (not multiple at one time) incoming GCombat artillery shells (about the size of an 0.25-PHX-unit size cube) at short-medium ranges (as video below shows)
- Most shots land within a sphere of approx 0.5 PHX unit radius at medium-long range

Note: the video uses a semi-accurate Gatling gun. Using a facer turret with just one GDC gun would yield even better results

### The formula

The variable guide (for the variables used)

```plaintext
TA / SA  - Target's/Shell's ACCELERATION  (AT START)
TV / SV  - Target's/Shell's VELOCITY      (AT START)
TP / SP  - Target's/Shell's POSITION      (AT START)
```

### The basic principle

An iterative formula finds the distance between the target and the shell as a function of time. Using the Newton-Raphson method, the time at which that distance is 0 is approximated. That time value is then plugged into a function that yields position of the target at a given time.

```plaintext
# This comes from the Newtonian mechanics formula "S = v0*t + 0.5*a*t^2"
LeadPos = TP + TV*(BestTick/TS) + 0.5*TA*(BestTick/TS)^2
```

That position is ultimately what the gun will aim at.

### Possible Bugs

If the projectile cannot reach the target fast enough, the algorithm will keep running, causing a quota reach and disabling the E2. However, this is unlikely given the small size of GMod maps and the high speed of most projectiles.

Note that this formula must match the path of the projectile as closely as possible. That means that if the projectile has ballistic "drop", that must be added to the formula as well (though it will not aim upward to account for that drop as it currently is - unless it is a GDC weapon.)

This formula iterates along the current path of the shell, not the path it will take if shot towards the lead position. This is why using multiple iterations increases its accuracy.

### Changelog

```plaintext
7/22/2011: Code updated with Newton's method-ish estimation; Result: much more efficient E2
7/25/2011: Code cleaned up/refurbished/debugged; Result: much easier to work with, works with missiles too
8/8/2011:  Code minorly updated; Result: minor improvements to lead chip
10/7/2011: Code decluttered/updated with guess-and-check; Result: slightly less efficient but more accurate formula, a lot less code to work with
```

### Credits

- GDC - Generic Default (Gun used to shoot down incoming artillery shell)
- Gcombat - ? (Gun used to fire the artillery shell)

### Video

[YouTube - Testing Lead Targeting System / C-RAM](https://www.youtube.com/watch?v=7eHkBKGRVLg)
