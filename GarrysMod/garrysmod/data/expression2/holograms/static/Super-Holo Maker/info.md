# Expression 2 - [E2 Code] Super-Holo Maker

## Details

### Author

- Author: Remscar

### Publication Info

- Title: [E2 Code] Super-Holo Maker
- Date (dd-mm-yyyy): 21-04-2010
- Source: https://web.archive.org/web/20100501160143/http://www.wiremod.com:80/forum/finished-contraptions/19591-e2-code-super-holo-maker.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: There are 4 examples in the code. The position is added to the position of the chip.

SUPER HOLO MAKER v1.2  
Presented by Remscar

I have created an e2 code that allows you to create a hologram with a string. For example if I wanted to create a hologram with the following settings:
```plaintext
holo: 1
position: entity():pos()+vec(1,2,3)
Angle: ang(90,25,25)
Scale: vec(10,10,10)
color: vec(255,255,255)
Model: hqCone
```

Normally you would have to A: create a very long holoCreate() with all the data there, or B: make multiple lines, one for POS, ANG, Scale, etc.

NOT ANYMORE! My SUPER HOLO MAKER E2 allows you to create holograms with all the settings you want (minus alpha channel, parenting, and material) in a single string! All you have to do is put a "|" between each value.

For example if I wanted to make that holo above then the string would look something like this:
```plaintext
"1|1|2|3|10|10|10|90|25|25|255|255|255|hqCone"
```

That single line can create a hologram with all the settings I stated above!
### Looks confusing? Don't worry!
All you need to know is what you want! Once you know what you want you simply put the numbers into the right places!
```plaintext
HOLONUMBER|POSX|POSY|POSZ|SCALEX|SCALEY|SCALEZ|ANGLEP|ANGLEY|ANGLER|COLORR|COLORG|COLORB|MODELNAME
```

THAT'S ALL IT IS! It's amazing isn't it!?

Basically, once you have made that line you just stick it into an E2 chip with the code I have created and it will create you a hologram!

The code I have written explodes that string and then takes the values and sends them into the right locations, then it creates the holograms 1 at a time, every time your holo interval refreshes! It's too long for some to understand but it does its job. Editing it will cause the system to break though!

This is suggested for still holo models. But it can be used for anything.

Find bugs or glitches CONTACT ME and I will fix!

Please don't claim as your own. Just give me credit for the system...
### Credits
- Super holo maker was made by Remscar!
- FLASH LIGHT MODEL BY Mr.Orange on D3Vine Build
