# Expression 2 - Basic Admin Only Door

## Details

### Author

- Author: monkeyfish

### Publication Info

- Title: Basic Admin Only Door
- Date (mm-yyyy): 01-2012
- Source: https://web.archive.org/web/20120123103625/http://www.wiremod.com/forum/finished-contraptions/28250-basic-admin-only-door.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

> GModCollection Comment: The page only has a relative date, so the date is counted back from the day that the page was archived.

I know its basic and most people can do this easily but I thought I'd share anyway. Basically its just a door that only opens when the closest player is an admin and closes if its not. It's useful if you want to make an admin only base or something like that What you need: Target Finder E2 Chip Some Form Of Door Small "Control Panel" Wire Text Screen Target Finder Settings: Minimum Range: 1 Maximum Range: (personal preferance, i use 150) Only Have Target Players Checked Here's the code

How to wire: Target:entity on the E2 > Ent1 on the Target Finder String:string on the Text Screen > Name:string on the E2 FGColor:vector on the Text Screen > FGColor:vector on the E2 BGColor:vector on the Text Screen > BGColor:vector on the E2 Length on the Hydraulic Controller > Length on the E2 You can probably use the E2 as the Target Finder but I've never used it before so I don't know how, if anybody does I would appreciate if the could help with that but for now it's easier for me to use a Target Finder. The length of the hydraulic obviously depends on the door, so change that to what you need
