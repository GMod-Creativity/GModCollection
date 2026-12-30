# Expression 2 - NPC Control

## Details

### Author

- Author: MHGR

### Publication Info

- Title: NPC Control
- Date (dd-mm-yyyy): 23-07-2010
- Source: https://web.archive.org/web/20110220212535/http://www.wiremod.com/forum/finished-contraptions/21597-npc-control.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: For `-equip` you can use for example `crowbar`, `pistol`, `smg1`, `ar2`, `shotgun`, `rpg` or `stunstick`. The pictures of the author are lost.

I guess this would be my first E2 code.

This here is an E2 chip that allows you to "latch" on to an NPC and give it basic commands. I also made it use holograms to make it look better aesthetically.
### How to use
Simply spawn the E2 anywhere, then type in `-latch` in chat. This will enable latching mode and allow you to select the NPC you would like to control. Look at the NPC, then hit your USE key. If all goes well, a green hologram should appear over it; meaning you've successfully latched on.
### Commands
- `-follow`: Makes the NPC follow you
- `-go`: Makes the NPC go to wherever your cursor is pointed at. A small hologram should appear over its destination.
- `-stop`: Stops the NPC
- `-attack`: The NPC will attack any NPC/Player you aim at; a red arrow will appear over its target.
- `-attack: <player>`: The NPC will specifically seek out a player
- `-forgive`: The NPC will stop attacking said player.
- `-equip <weapon>`: Equips the NPC with a weapon

It's still kind of a work in progress, but it's functional and I'd like to know if I'm doing anything wrong before I proceed any further.
