/*(C) 2007-2009 by Black Phoenix***********************************************\
|                                  CONLIB                                      |
\******************************************************************************/
#asm
  //Pages
  define ConsolePage,2021;

  //Hardware image control
  define ScreenRatio,2022;
  define HardwareScale,2023;
  define Rotation,2024;
  define BrightnessWhite,2025;
  define BrightnessR,2026;
  define BrightnessG,2027;
  define BrightnessB,2028;
  define VerticalScale,2029;
  define HorizontalScale,2030;

  //Shifting
  define LowShiftColumn,2031;
  define HighShiftColumn,2032;
  define LowShiftRow,2033;
  define HighShiftRow,2034;

  //Screen control
  define Charset,2035;
  define Brightness,2036;

  //Control registers
  define ShiftCells,2037;
  define ShiftRows,2038;
  define ClrRow,2039;
  define ClrColumn,2040;
  define ClrScr,2041;
  define ScrBGColor,2042;

  //Cursor
  define CurRate,2043;
  define CurSize,2044;
  define CurPos,2045;
  define CurVis,2046;

  //Clock
  define ScrClk,2047;

  alloc ScreenActive;

_console_writeint:
    fint EBX;

    cmp EBX,0;
    jge writeInt_NotMinus;
      neg EBX;
      mov ES:#EDI,45;
      inc EDI;
      mov ES:#EDI,EDX;
      inc EDI;
    writeInt_NotMinus:

    //Count number of digits
    mov ESI,EDI; //Use screen as the write buffer
    mov EAX,EBX;

    writeInt_CountDigits:
      div EAX,10;
      fint EAX;
      add ESI,2; add EDI,2; //Move screen pointer too
      cmp EAX,0;
      jg writeInt_CountDigits;
    sub ESI,2;
    
    writeInt_FetchDigit:
      mov EAX,EBX;
      mod EAX,10;      //Get last digit
      div EBX,10;      //Remove last digit
      fint EBX;        //Integer the result
      add EAX,48;      //Convert 0..10 into ASCII digit
      mov ES:#ESI,EBX; //Write character
      inc ESI;         //Write its parameter
      mov ES:#ESI,EDX; //Write attribute
      sub ESI,3;       //Go back 1 character
      cmp EBX,0;       //If we still have digits, repeat
      jg writeInt_FetchDigit;
  ret

_console_write:
    write_WriteLoop:
      cmp #ESI,0;       //If string end reached..
      je write_End;     //..then exit
      mov ES:#EDI,#ESI; //Output char
      inc EDI;
      mov ES:#EDI,EDX;  //Output char param
      inc EDI;
      inc ESI;          //Go to next character
    jmp write_WriteLoop;
    write_End:
  ret

_console_write_transparent:
    writeTransparent_WriteLoop:
      cmp #ESI,0;              //If string end reached..
      je writeTransparent_End; //..then exit
      mov ES:#EDI,#ESI;        //Output new character
      inc EDI;

      mov ECX,ES:#EDI;         //Get char parameter
      div ECX,1000;
      fint ECX;
      mul ECX,1000;            //..clear the lower 3 digits
      add ECX,EDX;             //Replace them with new foreground color
      inc EDI;

      inc ESI;                 //Go to next character
    jmp writeTransparent_WriteLoop;
    writeTransparent_End:
  ret

_console_write_char:
    mov ES:#EDI,EAX;
    inc EDI;
    mov ES:#EDI,EDX;
    inc EDI;
  ret

_console_read_cout_param:
    mov EDX,EBP;
    add EDX,6; //Param 1
    mov ESI,#EDX; //Its value

    mov EDX,EBP;
    add EDX,5; //Param 2
    mov EAX,#EDX; //Its value

    mov EDX,EBP;
    add EDX,4; //Param 3
    mov EBX,#EDX; //Its value

    mov EDX,EBP;
    add EDX,3; //Param 4
    mov ECX,#EDX; //Its value

    mul EBX,30; //Y
    add EAX,EBX; //new char pos
    mul EAX,2;

    mov EDI,EAX;
    mov EDX,ECX;
  ret
#endasm

cout(str,x,y,c) char* str; int x,y,c; {
#asm
  call _console_read_cout_param;
  mov ES:#ScrClk,0; call _console_write;
  mov ES:#ScrClk,#ScreenActive;
#endasm
}

coutt(str,x,y,c) char* str; int x,y,c; {
#asm
  call _console_read_cout_param;
  mov ES:#ScrClk,0; call _console_write_transparent;
  mov ES:#ScrClk,#ScreenActive;
#endasm
}

coutn(n,x,y,c) int n,x,y,c; {
#asm
  call _console_read_cout_param; mov EAX,ESI;
  mov ES:#ScrClk,0; call _console_writeint;
  mov ES:#ScrClk,#ScreenActive;
#endasm
}

clrscr() {
#asm
  mov ES:#ClrScr,ES:#ScrBGColor;
  mov ES:#BrightnessWhite,255;
#endasm
}

setbg(c) int c; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  mov ES:#ScrBGColor,EAX;
#endasm
}

putchar(ch,x,y,c) int ch,x,y,c; {
#asm
  mov EDX,EBP;
  add EDX,5; //Param 1
  mov ECX,#EDX; //Its value

  mov EDX,EBP;
  add EDX,4; //Param 2
  mov EDI,#EDX; //Its value

  cmp EDI,0;  jl __putc_exit;
  cmp EDI,29; jg __putc_exit;

  mov EDX,EBP;
  add EDX,3; //Param 3
  mov EBX,#EDX; //Its value

  cmp EBX,0;  jl __putc_exit;
  cmp EBX,17; jg __putc_exit;

  mov EDX,EBP;
  add EDX,2; //Param 4
  mov EDX,#EDX; //Its value

  mul EBX,30; //Y
  add EDI,EBX; //new Charpos
  mul EDX,2;

  mov ES:#ScrClk,0; mov EAX,ECX;
  call _console_write_char;
  mov ES:#ScrClk,#ScreenActive;

  __putc_exit:
#endasm
}

setactive(value) int value; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  mov #ScreenActive,EAX; mov ES:#ScrClk,EAX;
#endasm
}

shiftcells(c) int c; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  mov ES:#ShiftCells,EAX;
#endasm
}

shiftrows(c) int c; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  mov ES:#ShiftRows,EAX;
#endasm
}

setbounds(left,right,top,bottom) int left,right,top,bottom; {
#asm
  mov EDX,EBP; add EDX,5; //Param 1
  mov ES:#LowShiftColumn,#EDX;

  mov EDX,EBP; add EDX,4; //Param 2
  mov ES:#HighShiftColumn,#EDX;

  mov EDX,EBP; add EDX,3; //Param 3
  mov ES:#LowShiftRow,#EDX;

  mov EDX,EBP; add EDX,2; //Param 4
  mov ES:#HighShiftRow,#EDX;
#endasm
}

setpage(page) int page; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  cmp EAX,0;  jl __setpage_exit;
  cmp EAX,15; jg __setpage_exit;
  mov ES:#ConsolePage,EAX;
  __setpage_exit:
#endasm
}

getpage() {
#asm
  mov EAX,ES:#ConsolePage;
#endasm
}

sethwscale(scale) int scale; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  mov ES:#HardwareScale,EAX;
#endasm
}

setscale(h,v) int h,v; {
#asm
  mov EDX,EBP; add EDX,3; mov EAX,#EDX;
  mov EDX,EBP; add EDX,2; mov EBX,#EDX;
  mov ES:#HorizontalScale,EAX;
  mov ES:#VerticalScale,EBX;
#endasm
}

setbrightness(white) int white; {
#asm
  mov EDX,EBP; add EDX,2;
  mov ES:#BrightnessWhite,#EDX;
#endasm
}

setbrightness_rgb(r,g,b) int r,g,b; {
#asm
  mov EDX,EBP; add EDX,4; //Param 1
  mov ES:#BrightnessR,#EDX;

  mov EDX,EBP; add EDX,3; //Param 2
  mov ES:#BrightnessG,#EDX;

  mov EDX,EBP; add EDX,2; //Param 3
  mov ES:#BrightnessB,#EDX;
#endasm
}

clrrow(row) int row; {
#asm
  mov EDX,EBP; add EDX,2;
  mov ES:#ClrRow,#EDX;
#endasm
}

clrcol(col) int col; {
#asm
  mov EDX,EBP; add EDX,2;
  mov ES:#ClrColumn,#EDX;
#endasm
}

setcursor(active) int active; {
#asm
  mov EDX,EBP; add EDX,2;
  mov ES:#CurVis,#EDX;
#endasm
}

setcusorpos(x,y) int x,y; {
#asm
  mov EDX,EBP; add EDX,3; mov EAX,#EDX;
  mov EDX,EBP; add EDX,2; mov EBX,#EDX;

  mov EDI,EBX; mul EDI,30; add EDI,EAX;
  mul EDI,2;

  mov ES:#CurPos,EDI;
#endasm
}

setcursorparam(rate,size) int rate,size; {
#asm
  mov EDX,EBP; add EDX,3; mov EAX,#EDX;
  mov EDX,EBP; add EDX,2; mov EBX,#EDX;

  mov ES:#CurRate,EAX;
  mov ES:#CurSize,EBX;
#endasm
}

//Set console screen offset
setoffset(offset) int offset; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX;
  mov ES,EAX;
#endasm
}
