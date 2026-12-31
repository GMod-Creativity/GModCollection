/*(C) 2007-2009 by Black Phoenix***********************************************\
|                                  CMATH                                       |
\******************************************************************************/

#asm
  define _E,2.7182818284590452354
  define _LOG2E,1.4426950408889634074
  define _LOG10E,0.43429448190325182765
  define _LN2,0.69314718055994530942
  define _LN10,2.30258509299404568402
  define _PI,3.14159265358979323846
  define _PI_2,1.57079632679489661923
  define _PI_4,0.78539816339744830962
  define _1_PI,0.31830988618379067154
  define _2_PI,0.63661977236758134308
  define _2_SQRTPI,1.12837916709551257390
  define _SQRT2,1.41421356237309504880
  define _SQRT1_2,0.70710678118654752440
#endasm

sin(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; fsin EAX,#EDX;
#endasm
}
cos(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; fcos EAX,#EDX;
#endasm
}
tan(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; ftan EAX,#EDX;
#endasm
}
asin(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; fasin EAX,#EDX;
#endasm
}
acos(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; facos EAX,#EDX;
#endasm
}
atan(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; fatan EAX,#EDX;
#endasm
}
exp(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; fexp EAX,#EDX;
#endasm
}
log(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; flog EAX,#EDX;
#endasm
}
log10(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; flog10 EAX,#EDX;
#endasm
}
pow(x,y) int x,y; {
#asm
  mov EDX,EBP; add EDX,3; mov EAX,#EDX;
  fpwr EAX,#EDX;
#endasm
}
sqrt(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX; fpwr EAX,0.5;
#endasm
}
floor(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX; fint EAX;
#endasm
}
ceil(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; mov EAX,#EDX; fceil EAX;
#endasm
}
fabs(x) int x; {
#asm
  mov EDX,EBP; add EDX,2; fabs EAX,#EDX;
#endasm
}
fmod(x,y) int x,y; {
#asm
  mov EDX,EBP; add EDX,3; mov EAX,#EDX;
  mov EDX,EBP; add EDX,2;
  mod EAX,#EDX;
#endasm
}
sign(z)  int z;  {
#asm
  mov EDX,EBP;
  add EDX,2; //Param 1
  mov EAX,#EDX;
  cmp EAX,0; je __Zero_Sign;
    div EAX,EAX;
    jmp __Sign_End;
  __Zero_Sign:
    mov EAX,0;
  __Sign_End:
#endasm
}
