# Expression 2 - [E2] DarkRP Fading Door

## Details

### Author

- Author: Steve Jobs

### Publication Info

- Title: [E2] DarkRP Fading Door
- Date (dd-mm-yyyy): 20-09-2012
- Source: https://web.archive.org/web/20130211101526/http://www.wiremod.com/forum/finished-contraptions/30564-e2-darkrp-fading-door.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `Fade` to one or more fading doors. The door opens when someone on the list is within 50 units of the chip.
>
> - `%remove <name>`: remove a player
> - `%clear`: remove everyone
> - `%togglefilter`: open for everyone, or only for the list again
>
> The code remembers only one player for each job. If you add a second player with the same job, the first one is removed from the list.

I was quite bored, out of ideas. So I made another automatic fading door. It's slightly different than most, featuring automatic removal of players who change jobs, adding players by their jobs, and the simple use of an output to allow it to open any number of doors. There's hundreds of these already so I'll provide the commands for those who can't figure it out themselves and just get to posting the code.

The `%add` command has two functions, where you may either add by including a player name (partial works, eg `%add steve`) or just adding the player you are aiming at.

The `%addjob` will add a player by their team, or job in DarkRP. (`%addjob mayor`)

Other commands are:

- %clear
- %togglefilter
- %remove

File: `darkrp-fading-door.txt`
