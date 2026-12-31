/*(C) 2007-2009 by Black Phoenix***********************************************\
|                                  CLIB                                        |
\******************************************************************************/

/* Basic defines */
#define true   1
#define false  0
#define NULL   0
#define nil    0

/* Program initialization - CLIB ONLY */
#asm
  //Initalize stack
  mov ES,65536;
  mov #_hispeed,65536;
  
  call _main;  //execute main function
  __stop: int 1; //Ssop
#endasm

int* hispeed;

/* Compiler-critical routines */
#asm
__true:  mov eax,1;   ret;
__false: xor eax,eax; ret;
__eq: cmp eax,ebx;  je __true; jmp __false; //Equal
__ne: cmp eax,ebx; jne __true; jmp __false; //Not equal
__uge:
__ge: cmp eax,ebx; jle __true; jmp __false; //Greater or equal
__ugt:
__gt: cmp eax,ebx;  jl __true; jmp __false; //Greater
__ule:
__le: cmp eax,ebx; jge __true; jmp __false; //Less or equal
__ult:
__lt: cmp eax,ebx;  jg __true; jmp __false; //Less
__lneg: //Logical negate
 min eax,1;
  max eax,0;
  neg eax;
  add eax,1;
  ret
_ccargc: mov eax,ecx; ret //Arguments count
//Switch
__switch:
  pop ebx              // ebx -> switch table
  jmp __skip            // skip the pre-increment
__back:
  add ebx,2            // 2 values skip
__skip:
  mov ecx,cs:#ebx
  cmp ecx,0
  jz  __default         // end of table -- jump out
  mov edx,ebx
  add edx,1
  cmp eax,cs:#edx
  jne __back
  jmp ecx              // match -- jump to case
__default:
  inc ebx              // FIXED: Check it again
  jmp ebx              // jump to default/continuation
#endasm

/*
** delay - time in miliseconds
*/
delay(time) int time; {
#asm
  mov EDX,EBP;
  add EDX,2; //Param 1
  mov EAX,#EDX;

  div EAX,1000;
  timer EBX;
  __Delay:
    timer ECX;
    sub ECX,EBX;
    cmp ECX,EAX;
    jl __Delay;
#endasm
}

/*
** curtime - CPU time in seconds
*/
curtime() {
#asm
  timer EAX;
#endasm
}
  
/*
** outport -- output value to port
*/
outport(port,value) int port,value; {
#asm
  mov EAX,EBP; add EAX,3;
  mov EBX,EBP; add EBX,2;
  out SS:#EAX,SS:#EBX;
#endasm
}

/*
** inport -- return value of port
*/
inport(port) int port; {
#asm
  mov EBX,EBP; add EBX,2;
  in EAX,SS:#EBX;
#endasm
}
