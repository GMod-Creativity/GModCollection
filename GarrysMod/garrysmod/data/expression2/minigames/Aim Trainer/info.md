# Expression 2 - E2: Aim-Trainer

## Details

### Author

- Author: uke94

### Publication Info

- Title: E2: Aim-Trainer
- Date (dd-mm-yyyy): 11-05-2014
- Source: https://web.archive.org/web/20150429003259/http://www.wiremod.com/forum/finished-contraptions/33028-e2-aim-trainer.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Made this chip a while ago and it's still not as finished as I wanted it to be, but it's got all the basic functions it needs to train some skills. I made it to improve my aiming skills and thought you could also profit from it.

It's meant to train your muscle memory, so you have to set the mouse sensitivity to the same as for the game you want to exercise for. Enable raw input and disable mouse acceleration, if you can also in the Windows options, for the best possible result. And you won't become better from using it once (maybe 10-30 min a day would be good if you're taking it serious).

### Got 2 types of targets

- Orange: Click them 1-2 times to kill them.
- Blue: Hold your attack key while aiming at them for some seconds (0-2)

### Got 4 types of exercise

- Aim: Static size, orange targets which can be static or moving.
- Multitasking: Random size, both targets moving towards you while you should dodge them.
- Tracking: Static size, blue targets which are moving randomly.
- Reflex: Random size, orange targets which are static.

A sound will play each time a target spawns for localization, they will bounce off walls instead of disappearing in them. After each 'kill' the chip gives you feedback of your reaction time and accuracy, also you get the remaining hitpoints of your active target printed in realtime on your screen.

### Activated by chat commands

- Aim: `.aim`, `.a`
- Multitasking: `.multitask`, `.multi`, `.mt`, `.m`
- Tracking: `.tracking`, `.track`, `.tr`, `.t`
- Reflex: `.re`, `.r`
- Stop training: `.stop`, `.st`, `.s`

But you don't need to type stop to start another kind of training, just switch by entering another chat command.

### Why it's not done?

I wanted to output the data to get a nice graph of my results and to have some kind of point system which calculates the points by distance, size, speed, agility, reaction time and accuracy for another graph which involves all the relevant variables.

And I started making a random mode but at the moment it's a copy of the reaction test with the exception that a target immediately spawns after the last one died.

Feel free to improve or use this script however you like, I'm not even credit-hungry if you upload it with some edits.

![image1](./image1.jpg)

![image2](./image2.jpg)
