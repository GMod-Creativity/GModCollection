# Expression 2 - [E2] CLIO - A Streamlined Expression 2 Operating System

## Details

### Author

- Author: Blue_Skies

### Publication Info

- Title: [E2] CLIO - A Streamlined Expression 2 Operating System
- Date (dd-mm-yyyy): 03-07-2012
- Source: https://web.archive.org/web/20130211101443/http://www.wiremod.com:80/forum/finished-contraptions/30065-e2-clio-streamlined-expression-2-operating-system.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The video of the set-up is private now. This is how you wire it:
>
> - `Sc`: the console screen
> - `KB`: the keyboard
> - `P`: 1 while someone is using it
> - `U`: the player who is using it
> - `Kick`: becomes 1 when the user leaves CLIO
>
> You can stop the music with the command `stop`.

### History and Purpose

CLIO stands for **C**ommand **L**ine **I**nterface **O**f Expression 2. Its purpose is to incorporate a wide variety of useful tools into a single interface for use by one user. The concept was conceived in fall of 2011; the first prototype manifesting as an early OS, simply called "Expression 2 Operating System". This prototype featured menu screens which continually updated information about players and the server. Some primitive games were even included. However, it used many ops because of its continuous stream of information, and was bulky because of its numerous hardware components needed to run the system. A complete makeover was required, and CLIO was the phoenix to rise from E2 OS' ash.

### Commands, Messages, and Errors

A command will require the user to enter the correct command into the terminal, followed by a stroke of the "Enter" or "Return" key. Input and Player Input commands require a variable to function correctly. There are three kinds of commands available with CLIO:

- Basic
- Input
- Player Input

**Basic Commands**

Basic commands can be run or triggered by a single command phrase, and do not require any entity or other value to operate. For example, the "map" command will return the current server map without any other input. List of basic commands and their functions:

```plaintext
Command name:          Function:
testcmd                Prints "Test Successful."
players                Returns the current number of players on the server.
ping                   Returns the current user's latency in miliseconds.
cakestatus             Prints the current status of cake.
friends                Returns the number of Steam friends the user has on the server.
gravity                Returns the server's gravity.
dedicated              Is the server dedicated?
lan                    Is the server running on the local network?
admins                 Returns the current number of server admins.
map                    Returns the name of the current map.
gamemode               Returns the name of the current gamemode.
steamid                Returns the current user's SteamID.
propgravity            Returns the gravity for props as a vector.
airdensity             Returns the currrent air density.
pvp                    Is player vs. player damage enabled?
issp                   Is the current game in singleplayer mode?
date                   Gives the current date.
eudate                 Gives the current date in European format.
time                   Gives the current time.
exit                   Exit CLIO.
quit                   Quit CLIO.
```

**Input Commands**

Input commands require a string to function properly as well as the command name itself. Note that the "hash" command can accept a string or a number. List of input commands and their functions:

```plaintext
Command name:          Function:
hash                   Turns a number or string into a series of numbers that represent the
                       given input.
cmd                    Executes a console command. This requires the command name (cmd),
                       the console command name, and the desired value, if necessary.
sqrt                   Gives the square root of a numeric input.
cbrt                   Gives the cube root of a numeric input.
play                   Plays music. Possible arguments: bongo, country, cuban, dust1, dust2,
                       dust3, flamenco, latin, hellhound, portal, piano1, piano2, standby
```

**Player Input Commands**

Player input commands require the command name as well as the partial or whole name of another player. List of player input commands and their functions:

```plaintext
Command name:          Function:
team                   Returns the team name of the selected player.
frags                  Returns the number of kills of the selected player.
deaths                 Returns the number of deaths of the selected player.
playeradmin            Is the selected player an admin?
playersuperadmin       Is the selected player a superadmin?
steamid                Returns the SteamID of a player.
ping                   Returns a player's latency in miliseconds.
```

**Messages**

Messages are simply lines of text, prefixed with ":#", that inform the player of an error or a successful command. ":>" is the prefix of an input line.

**Errors**

Errors are malfunctions, such as an invalid command, no data returned, or a nonexistent player. Errors are considered messages, because they are prefixed with ":#".

### Final Notes

Please remember that CLIO was created for fun, and any changes suggested or bugs pointed out by the Wiremod community are encouraged to be posted in this thread. CLIO is only available in the English language, and was tested with the American Wiremod keyboard. Other keyboard types, such as British or German, do not have guaranteed functionality. Thanks to SHOOP DA WHOOP for additional help. And please, **do not distribute any part of this code without the permission of the author.**

### Changelog

```plaintext
1.04         Very minute code alterations
             Added ability to play music using the "play" command
             ...and stop them with the "stop" command
             Added "exit" and "quit" commands

1.03         Fixed "date" and "eudate" commands
             "cmd" is now owner-only to prevent abuse
             Added sqrt and cbrt commands
             Added cool word art "splash screen" in code
             Added "tochar" and "fromchar"
             Changed "issingplayer" to "issp"
             Various code tweaks

1.02         Added date and time commands (GMT)
             Added opcounter enable/disable
             Changed "playeradmin" and "playersuperadmin" to "isadmin" and "issuperadmin"
             Removed old "time" command
             Reduced op usage
             Changed how "ping" and "steamid" work
             Added various other basic commands
             Removed svar1 and svar2 commands

1.01         Commands are no longer case-sensitive
             Added boot timer
             Minor alterations to code

1.0          Initial release
```
