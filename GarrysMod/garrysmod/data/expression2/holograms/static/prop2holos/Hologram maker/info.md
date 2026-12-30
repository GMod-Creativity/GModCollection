# Expression 2 - [E2] Hologram maker

## Details

### Author

- Author: Thomas672

### Publication Info

- Title: [E2] Hologram maker
- Date (dd-mm-yyyy): 07-12-2011
- Source: https://web.archive.org/web/20111208022036/http://www.wiremod.com:80/forum/finished-contraptions/28020-e2-hologram-maker.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The video of the author is private now.

Hello, I wanted to make a very easy to use hologram maker so I got this idea.
### What is it?
This is a hologram maker as the title said.

What it does is convert props into holos so you just need to know how to spawn props (and weld them) and you can make holos!
### How to use
In this holo maker you select a prop by typing !select, this will select the prop you are aiming at. It should now say you have selected the prop on the screen. Now all the props the selected prop is constrained to will be selected too.

Now you type `!save <name>`, it can be any name (with spaces too) and it will display on the screen what hologram is created.

When all holograms are created it will say it was saved. It will be saved in "data\Expression2\e2shared\Holograms\\" (Don't forget to press update!) so when it's saved you go in there and find the e2 and spawn it, it should now show all the holos.

Now you can use the code in other e2s. All the holos will be parented to holo 1.  
If you want to change the position and/or angle you have to change it after all the other holo code else it may not work.
### Commands
- `!select` - selects the prop you're aiming at
- `!save <name>` - saves the "data\Expression2\e2shared\Holograms\\" with the name
### Settings
You can change this where it says @Settings:
- SavingTime will change the time it takes for each hologram to create. Some servers can't have it at 100 (default) and it is in milliseconds so 1 sec will be 1000.
- Size will change the size of the saved holos, vec(1,1,1) is normal
### Requirements
"wire_holograms_modelany 1" in console - this is only if you don't use holo props. But I haven't tested it with holo props.
