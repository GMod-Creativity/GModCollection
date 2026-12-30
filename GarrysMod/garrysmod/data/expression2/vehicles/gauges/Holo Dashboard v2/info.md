# Expression 2 - [E2] Holo Dashboard v2

## Details

### Author

- Author: Monskiller
- Aliases: // Dak
- Steam Profile: https://steamcommunity.com/profiles/76561198034202243

### Publication Info

- Title: [E2] Holo Dashboard v2
- Date (dd-mm-yyyy): 06-02-2015
- Source: https://web.archive.org/web/20150304092420/http://www.wiremod.com:80/forum/finished-contraptions/34033-e2-holo-dashboard-v2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The pictures of the author are lost.

More hologram stuff!

Car dashboard including RPM, KPH, Fuel gauges and a gear counter. All-in-one, customisable and editable to set your max RPM/KPH limit, plus the ability to choose which is your reverse gear (Displaying an R)

### Features

- Spawn state, activate it once (Active input) to have it up and running
- Ignition state/needle flick when the engine is ignited
- Customisable colors
- Choose between angled numbers or regular
- RPM inner circle turns red when RPM reaches red-zone
- Gear counter

### Other features

- Scalable
- Ability to choose which number is your reverse gear. Default is 0 (set to -1), and it can be set to anything between 1 and 9. If it's set to 1, all other gears get shifted down by 1. aka: Gear 2 = 1, Gear 3 = 2, etc. (Mostly for ACF users)
- Choose which face and outer ring materials you want to use
- Max RPM and KPH auto-adjust themselves according to the division step. Ex: If RPM step is 1000 and your max RPM is 8500, the max value auto-adjusts itself to 9000
- Thanks to delays into spawning holos and setting them up, this E2 can support higher max values and remain within the default tickquota without losing holos.
- Hint warning when the contraption finished spawning and if additional holos are needed.

### Credits

- Jack37 > For various suggestions, tips and help he's offered me through this forum and Steam
- Name and jacoby6000 > Help with trying to figure out multi-type conditionals
- Divran > Value oscillation that I used for the ignition animation. Thanks to his answer I remembered how sin() and cos() worked (Became rusty on maths since High School)
- xk4melot > Again, for the nice solution into storing needed setup values for a holo into tables, and the 7-segment display
- Tweak > Creator of the Mini Gauge, his functions helped me setup the labels and numbers in an easy and flexible manner

### Questions

**Can I get rid of the Fuel gauge?**  
For now. No. In a further update I'll separate the fuel gauge from the other two and add the option to take it off or not.

**Why v2? Where is v1?**  
There is v1. I've never submitted it because it was far too ugly and incomplete. I consider this being v2 since I made it more flexible, customisable and rewrote most of the code.

Best regards
