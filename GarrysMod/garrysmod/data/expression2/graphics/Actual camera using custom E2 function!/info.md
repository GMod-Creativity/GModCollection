# Expression 2 - Actual camera using custom E2 function!

## Details

### Author

- Author: Kiporshnikov

### Publication Info

- Title: Actual camera using custom E2 function!
- Date (dd-mm-yyyy): 01-11-2009
- Source: https://web.archive.org/web/20110209043950/http://www.wiremod.com:80/forum/finished-contraptions/15648-actual-camera-using-custom-e2-function.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

I discovered the clientside render.GetSurfaceColor function a few days ago, and soon realised it's potential for real cameras, instead of ones based on distances. I made a few small e2 functions for dealing with this inside the E2 gate, wrote a quick E2 gate to use it, and hooked it up to a digical screen. This is the outcome This is a 512 by 512 pixel image generated in singleplayer. Unfortunately, since the only way of getting this color is clientside, it takes a great deal of time before you actually receive the data, from the request is made. Compared to regular distance based cameras anyway. Here's the screen compared to the real deal. Seeing as I couldn't find any threads mentioning this method, I thought I'd share my findings C: Here's the E2 extension with the functions: http://errur.com/New/Uploads/91.rar It works as follows: entity:queueTraceColor( vector Start, vector End ) request the color info for that trace entity:isTraceDone() returns 1 if the the trace is complete and you can grab the color entity:getTraceColor() grab the vector containing the RGB values for the returned trace 0-255 And the E2 code used for the camera(Not commented):

This method is very slow, and shouldn't really be used for anything as elaborate as I did above (Took about 20 minutes to generate that image!), but I still think it shows just how flexible Wire, and indeed E2 can be :P
