# Expression 2 - Red's Holographic Tank Treads V4!

## Details

### Author

- Author: RedReaper
- Aliases: Red Reaper, redreaper2020
- YouTube: https://www.youtube.com/@redreaper-xe6so

### Publication Info

- Title: Red's Holographic Tank Treads V4!
- Date (dd-mm-yyyy): 23-03-2013
- Source: https://web.archive.org/web/20130705150507/http://www.wiremod.com:80/forum/finished-contraptions/31623-reds-holographic-tank-treads-v4.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: About the files:
>
> - `reds-track-system-v4_2.txt`: the version for two tracks
> - `reds-track-system-v4_2-single.txt`: the version for a single track
>
> The part "How to use" is the author's own explanation from the code. The video of the author is private now.

Update 4.2 is out! Now added proper orientation of tracks as technically some of the textures were backwards, compatibility with WTP track_r textures which are oriented properly, and the ability to texture the chip itself if you set it to skin(0), and it'll apply that material. As before, low in calories, high in protein, and chock full of vitamin X

### Features

- Support for 2-6 roadwheels per track
- Solid ops reduction, especially with lower # of roadwheels
- Very significant in reduction--20% for a 4 wheel, 40% for a 3 wheel tank, and 60% for a 2 wheel.
- Better general response time
- Less footprint when stationary
- Same simple setup as v3
- Same interface as v3--if you used the v3 chip, v4 will set up and be tweaked the exact same way.

In case you didn't remember, the setup is fuckall simple. Parent it upright facing forward to your vehicle, then use a pair of adv e markers, and link to it the wheels front to back on each side. Then wire link La to the left side's adv e marker, and Ra to the right side's. Total setup with adjusting variables takes me ~30 seconds per tank, and I use it on every tracked vehicle.

UPDATE 5/2: IT NOW COMES IN SINGLE TRACKED AND DUAL TRACKED FLAVORS WITH SLIGHTLY DECREASED LAG.

These should be a tad less lag, a bit better when rolling slowly, and of course one can be used for single track vehicles like snowmobiles. Or use multiples on bogies with suspension, like some of those interwar tanks with floating idlers and a reinforcing bar and shit. Or if your tank only has to drive forward, straight at the enemy, because steering is for capitalists.

### How to use

This is a near-total rewrite of the old track chip with many optimizations. It may look the same but it's totally different. The interface has been kept almost entirely the same, for commonality and ease of use.

Added in 4.2: skin 0 lets you mat the chip itself and also fixed rotation of some links

To use this, parent it upright, facing forward, to your vehicle. Make sure the chip loads upright.  
Scaling should be relatively automatic, use the variables to tweak them.

To use, link entity markers on one side from front to back, sprocket/roadwheels/idler.  
It supports up to 6 roadwheels. If you have other things linked to the adv entity marker you must manually specify the number of wheels.
