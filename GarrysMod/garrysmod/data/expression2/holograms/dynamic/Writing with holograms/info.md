# Expression 2 - Writing with holograms

## Details

### Author

- Author: Magos Mechanicus

### Publication Info

- Title: Writing with holograms
- Date (dd-mm-yyyy): 04-07-2009
- Source: https://web.archive.org/web/20110518161007/http://www.wiremod.com/forum/finished-contraptions/11774-writing-holograms.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Wire `In` to the text, `Scale` to the size and `Masterent` to the prop where the text has to be. Letters such as K, M and W look like an 8. You can change the color with `Oncol` in the code.

So a while back I decided I wanted to do a hologram string display system. This has a number of problems associated with it - one example produces a beautiful display but does it in a hardcoded way for only the word "Minge". Different characters use different numbers of holograms and so on.

Trying to focus on simplicity for this first test I decided to implement 7-segment indicators which had the advantage of requiring a fixed number of holograms per character. The system is designed around a networked model in which each character is handled by a separate chip, so this characteristic is very helpful.

I've got the basics down now - you spawn as many chips as you want characters and hook up your Scale and In (the string) inputs to any one of them. The string will then be displayed in the vicinity of Masterent, or the chip you input to if you don't input one. Everything is defined locally to the master entity, so the display is fully rotatable and so on.

I've run into some problems I'm not sure how to fix, though. When I got down to writing character definitions I found several don't seem to fit into the 7-seg system at all. Anyone got any tips there?

I'll probably try to refine this a little more in the future, maybe make the display scroll through strings that are longer than itself, accept colour inputs (although you can change that easily enough now) and so on.

Anyways, hope it can inspire some people!
