# Expression 2 - E2 Security entity recogniser (probably buggy and maybe laggy)

## Details

### Author

- Author: Burrito

### Publication Info

- Title: E2 Security entity recogniser (probably buggy and maybe laggy)
- Date (mm-yyyy): 06-2010
- Source: https://web.archive.org/web/20100630184849/http://www.wiremod.com:80/forum/finished-contraptions/20937-e2-security-entity-recogniser-probably-buggy-maybe-laggy.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

> GModCollection Comment: The page only has a relative date, so the date is counted back from the day that the page was archived.

Hi Looked at a few of the E2s and contraptions here... they all look really handy. Then I saw something for hacking keypads :O I understand that keypads are there for giving access to certain people, so I decided to post a code here that helps people on a "whitelist" to access. It's one of my first really good complicated codes, and I don't think I really took lag into account (using an array in every single spoken command :O ) ... might be a little buggy too. Any improvements/bugs, please reply

Make sure the ranger is defaulted to 0... Wire the "Ranger" input to the "Dist" output on the ranger, and the rest should be pretty obvious Secondary ranger is optional... if you want to use a secondary ranger, wire the own chip's "Secondranger" input up to the chip's "CV" output, which will always equal 1. You can also wire a toggle button up to the Secondranger, in case you want to switch it on or off in the E2. I designed this for opening hangars for Spacebuild ships. If a prop is added, it finds the owner of the prop and adds the owner too. If the owner is added, it only adds the owner and nothing else. You can add an entity by putting the entity in the primary ranger, and inputting 1 onto Allowbutton, or aiming at the entity and saying !aimallow. If the entity crosses the path of the primary OR secondary ranger, it opens the gate. Gates can be manually opened by inputting through "Openbutton". The delay I put in is 10s, so use non-toggle buttons or wire it directly with an add gate or something o_O The only way I can think of anyone possibly hacking this, is if they were to steal a prop of the player and use that to open the gate... but only possible on servers without prop protection, or if the person is on your prop protection list. edit: Please leave any arguments about keypad hacking and stuff out of this thread... the purpose of this isn't to replace keypads or kill the hacker E2s, it's for an alternative on servers that have keypad hackers or where using keypads would be impractical (like space). (Mainly the latter reason - as I said, it's designed for that in the first place) Mine is not as cool as entering a code and something magically happens.
