# Expression 2 - [E2] Maper

## Details

### Author

- Author: TheSephiCloud

### Publication Info

- Title: [E2] Maper
- Date (dd-mm-yyyy): 15-12-2014
- Source: https://web.archive.org/web/20150419052845/http://www.wiremod.com/forum/finished-contraptions/33799-e2-maper.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

> GModCollection Comment: The file comes from a copy in `leak 01.04.2017.rar` in https://github.com/Clobie/Expression-2-examples, which still had the address of the post.

So i recently build a maper E2, which basically builds a little map out of holograms.

If you got any questions or suggestions about the Code just ask (but please at least look into it, nothing like "How did you do everything?")

If you use this, please give credit to me!

Thanks to the guys of this forum who answered my questions and helped me build this.

And yes there are some bugs (for example the borders are not fully on the map sometimes), if you can help me fix those, independant of the map the E2 is used on, I would appreciate it.

### Fix for carcon

As it seems there is no fix that includes all maps as the point vec(0,0,0) on carcon is in the part of the map you dont want to map. So there is no solution viable to all but you could add these lines into the code (this will only fix it for carcon):

```
WSP:setZ(-10000)
WSN:setZ(-16000)
```

Add them behind the following part of the code:

```
WSP = vec(PX, PY, PZ)+vec(350,0,0)
WSN = vec(NX, NY, NZ)
```
