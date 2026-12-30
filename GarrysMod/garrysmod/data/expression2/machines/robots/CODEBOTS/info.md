# Expression 2 - CODEBOTS - plug-and-play programmable bot module. [PRE-RELEASE]

## Details

### Author

- Author: Filipe

### Publication Info

- Title: CODEBOTS - plug-and-play programmable bot module. [PRE-RELEASE]
- Date (dd-mm-yyyy): 25-06-2010
- Source: https://web.archive.org/web/20100628035228/http://www.wiremod.com:80/forum/finished-contraptions/20980-codebots-plug-play-programmable-bot-module-pre-release.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire the thrusters to `FORWARD`, `BACKWARD`, `LEFT` and `RIGHT`, and the rangers to `SENSOR1`, `SENSOR2` and `SENSOR3`. The example scripts are not E2 codes, but scripts for CODEBOTS. The part "From the code" is the explanation of the author in the chip. The picture of the author is lost.

CODEBOTS is supposed to be a simple and fun to use framework for scripting simple bots. At the most basic level, you can just place some wheels and rangers on a box, 4 thrusters for movement, a CODEBOTS chip on top and load an existing script.

**Documentation is not currently available, but the E2 chip contains details on ALL functions and operators.**

### Example scripts

- AvoidBot
- ColorBot
- AnnoyBot

### From the code

Would you like to play a game?

CODEBOTS was developed by Filipe D. June 2010.

You are free to modify and redistribute CODEBOTS in any form you wish, as long as you credit the original author(s), and respect the original license.

**CHAT INPUT**

Handles basic support for chat-command input to the stack.

USE THE ' OPERATOR BEFORE YOUR LINE, SPLIT COMMANDS WITH COMMAS, EXAMPLE:

```plaintext
'print Hello world!, beep 150, beep 10
```

CHAT INPUT does not overwrite the current script (if any). WILL NOT WORK IF THE SCRIPT IS RUNNING IN A CLOSED LOOP.
