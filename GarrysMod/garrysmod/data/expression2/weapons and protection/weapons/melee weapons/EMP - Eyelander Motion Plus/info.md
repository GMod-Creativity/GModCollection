# Expression 2 - EMP - Eyelander Motion Plus

## Details

### Author

- Author: DanKing

### Publication Info

- Title: EMP - Eyelander Motion Plus
- Date (dd-mm-yyyy): 04-09-2010
- Source: https://web.archive.org/web/20101030170107/http://www.wiremod.com/forum/finished-contraptions/22393-emp-eyelander-motion-plus.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

I heard that I was possible to connect the Wiimote to a computer using bluetooth, so I gave it an attempt. After some fiddling with the connection part, I made it work with this program called GlovePIE. Adding the Wii motion plus extension, I could use the Wiimote as a gyro/air mouse. This gave me a pretty cool idea. (Sorry for the low quality video, blame my cellphone) Using the Eyepod and Podcontroller, I could detect mouse position and turn them into pitch and yaw data, I also added a stab attack. There is no roll ATM, since there is no way I could input roll data to the E2 without some neat lua coding or a module file, or make it trigger the other bindings on the pod controller and give it 8-bit data or something. Here is the code if anyone is interested, it's not that advanced (or well written and cleaned), since I just wanted to get this to work:

You need propcore and any model enabled for this to work. For the gyro/air mouse, I used the gyromouse script that came with GlovePIE, and added this line to it: F = wiimote.stabbing GlovePIE link: GlovePIE ? - Programmable Input Emulator
