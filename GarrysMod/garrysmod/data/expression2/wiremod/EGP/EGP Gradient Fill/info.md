# Expression 2 - EGP Gradient Fill

## Details

### Author

- Author: Jack37
- Steam Profile: https://steamcommunity.com/profiles/76561198010514822
- Github: https://github.com/Jack37

### Publication Info

- Title: EGP Gradient Fill
- Date (dd-mm-yyyy): 25-07-2010
- Source: https://web.archive.org/web/20110220205337/http://www.wiremod.com:80/forum/finished-contraptions/21617-egp-gradient-fill.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

Gradient4.jpgGradient3.jpgGradient2.jpg This is E2 that I made a while ago. It has no any special functionality, but it's nice effect. Tell me what you think. It can create smooth blend (depends on EGP Elements you want) of 2 colors which you can set as vector in FromColor and ToColor

For Horizontal fill just replace

```
for(X = 0,Elements)
    {
        R = R1 + ceil(Dr * X)
        G = G1 + ceil(Dg * X)
        B = B1 + ceil(Db * X)
 
        #E:egpLine(X, vec2(X,0), vec2(X,512), vec(R,G,B))
        E:egpBox(X, vec2(0,X*Max), vec2(512,X*Max), vec(R,G,B))
    }
```

with

```
for(Y = 0,Elements)
    {
        R = R1 + ceil(Dr * Y)
        G = G1 + ceil(Dg * Y)
        B = B1 + ceil(Db * Y)
 
        #E:egpLine(Y, vec2(0,Y), vec2(512,Y), vec(R,G,B))
        E:egpBox(Y, vec2(0,Y*Max), vec2(512,Y*Max), vec(R,G,B))
    }
```
