#ifndef NO_SIZE
#asm
  db programsize
#endasm
#endif

#define FLOPPY 1116448

#asm
  call _main;
  retf
#endasm

//---------------system functions

set_int_addr(intr,seg,off) int intr,seg,off; {
#asm
  mov edx,ebp
  add edx,4;
  mov ebx,ss:#edx;
  dec edx
  push es
  mov es,ss:#edx;
  dec edx
  mov edi,ss:#edx
  
  mov eax,2
  int 32
  pop es
#endasm
}

readln(buffer,size) char* buffer; int size; {
#asm
  mov EDX,EBP;
  add EDX,3;
  mov ESI,ss:#EDX;

  dec edx
  mov ECX,ss:#EDX;
  
  mov eax,8
  int 32
#endasm
}

printf(txt) char* txt; {
#asm
    mov edx,ebp
    add edx,2
    mov esi,ss:#edx
    mov eax,9
    int 32
#endasm
}

printnum(num,prec) int num,prec; {
#asm
  mov EDX,EBP;
  add EDX,3;
  mov EAX,ss:#EDX;

  dec edx
  mov ESI,ss:#EDX;
  
  mov edx,eax
  mov eax,10
  int 32
#endasm
}

free_memory() {
#asm
  mov eax,19
  int 32
#endasm
}

malloc(size) int size; {
#asm
  mov edx,ebp
  add edx,2
  mov ecx,ss:#edx
  
  mov eax,20
  int 32
  
  sub eax,ds
#endasm
}

realloc(pointer,size) char* pointer; int size; {
#asm
  mov edx,ebp
  add edx,3
  mov ebx,ss:#edx
  add ebx,ds
  
  dec edx
  mov ecx,ss:#edx
  
  mov eax,21
  int 32
  
  sub eax,ds
#endasm
}

free(pointer) char* pointer; {
#asm
  mov edx,ebp
  add edx,2
  mov ebx,ss:#edx
  add ebx,ds
  
  mov eax,22
  int 32
#endasm
}

strcmp(str1,str2) char *str1,*str2; {
#asm
  push es
  mov es,ds
  
  add ebp,2
  mov edi,ss:#ebp
  inc ebp
  mov esi,ss:#ebp
  
  mov eax,24
  int 32
  
  pop es
#endasm
}

//------------------------screen functions

scr_clrscr() {
#asm
  mov eax,0
  mov ebx,0
  int 33
#endasm
}

scr_setclk(clk) int clk; {
#asm
  mov edx,ebp
  add edx,2
  mov ecx,ss:#edx
  mov eax,0
  mov ebx,1
  int 33
#endasm
}

scr_setcursor(enable,blink,size) int enable,blink,size; {
#asm
	add ebp,4
	mov esi,ss:#ebp
	div esi,100
	dec ebp
	mov edx,ss:#ebp
	div edx,100
	dec ebp
	mov ecx,ss:#ebp
	mov ebx,2
	mov eax,0
	int 33
#endasm
}

scr_gotoxy(x,y) int x,y; {
#asm
  mov EDX,EBP;
  add EDX,3;
  mov ECX,ss:#EDX;

  dec edx
  mov EBX,ss:#EDX;
  mov edx,ebx
  
  mov eax,1
  int 33
#endasm
}

scr_putchar(ch) char ch; {
#asm
	mov ebx,ebp
	add ebx,2
	mov edx,ss:#ebx
	mov eax,2
	int 33
#endasm
}

scr_setparam(param) int param; {
#asm
	add ebp,2
	mov edx,ss:#ebp
	mov eax,3
	int 33
#endasm
}

scr_getdata(x,y,param) int *x,*y,*param; {
#asm
	mov eax,4
	int 33
	mov esi,ebp
	add esi,4
	mov eax,ss:#esi
	mov #eax,ecx
	dec esi
	mov eax,ss:#esi
	mov #eax,edx
	dec esi
	mov eax,ss:#esi
	mov #eax,ebx
#endasm
}

scr_refresh() {
#asm
  mov eax,255
  int 33
#endasm
}

//--------------------keyboard functions

keyb_readkey() {
#asm
	mov eax,0
	int 34
#endasm
}

keyb_keypressed() {
#asm
	mov eax,1
	int 34
#endasm
}

keyb_getkeystate(key) char key; {
#asm
	add ebp,2
	mov edx,ss:#ebp
	mov eax,2
	int 34
#endasm
}

//-----------------------------------------------------

free_hdd() {
#asm
  mov eax,19
  int 35
#endasm
}

file_open(name) char* name; {
#asm
  add ebp,2
  mov esi,ss:#ebp
  
  mov eax,2
  int 35
#endasm
}

file_close(handle) int handle; {
#asm
  add ebp,2
  mov ebx,ss:#ebp
  
  mov eax,3
  int 35
#endasm
}

file_read(handle,buffer,start,count) int handle,buffer,start,count; {
#asm
  add ebp,5
  mov ebx,ss:#ebp
  dec ebp
  mov edi,ss:#ebp
  push es
  mov es,ds
  dec ebp
  mov edx,ss:#ebp
  dec ebp
  mov ecx,ss:#ebp
  
  mov eax,4
  int 35
  pop es
#endasm
}

file_write(handle,buffer,start,count) int handle,buffer,start,count; {
#asm
  add ebp,5
  mov ebx,ss:#ebp
  dec ebp
  mov esi,ss:#ebp
  dec ebp
  mov edx,ss:#ebp
  dec ebp
  mov ecx,ss:#ebp
  
  mov eax,5
  int 35
  
  mov eax,ebx
#endasm
}

file_delete(name) int name; {
#asm
  add ebp,2
  mov esi,ss:#ebp
  
  mov eax,6
  int 35
#endasm
}

file_create(name,attr) int name,attr; {
#asm
  add ebp,3
  mov esi,ss:#ebp
  dec ebp
  mov edx,ss:#ebp
  
  mov eax,1
  int 35
#endasm
}

file_size(handle) int handle; {
#asm
  push es
  mov es,0
  add ebp,2
  mov eax,ss:#ebp
  
  mov eax,es:#eax
  mov es,1182080
  add eax,12
  mov eax,es:#eax
  pop es
#endasm
}

file_attributes(handle) int handle; {
#asm
  push es
  mov es,0
  add ebp,2
  mov eax,ss:#ebp
  
  mov eax,es:#eax
  mov es,1182080
  add eax,15
  mov eax,es:#eax
  pop es
#endasm
}

//-------------------------device functions

/*dev_type(num) int num; {
#asm
	add ebp,2
	mov edx,ss:#ebp
	mov eax,0
	int 36
#endasm
}

dev_size(num) int num; {
#asm
	add ebp,2
	mov edx,ss:#ebp
	mov eax,1
	int 36
#endasm
}

dev_read(num,start,count,buffer) int num,start,count; int* buffer; {
#asm
	add ebp,5
	mov edx,ss:#ebp
    dec ebp
    mov ebx,ss:#ebp
    dec ebp
    mov ecx,ss:#ebp
    dec ebp
    mov edi,ss:#ebp
    
	mov eax,2
	int 36
#endasm
}

dev_write(num,start,count,buffer) int num,start,count; int* buffer; {
#asm
	add ebp,5
	mov edx,ss:#ebp
    dec ebp
    mov ebx,ss:#ebp
    dec ebp
    mov ecx,ss:#ebp
    dec ebp
    mov esi,ss:#ebp
    
	mov eax,3
	int 36
#endasm
}*/

/*************************************************************************************************************************\
    Copied from clib.c
\*************************************************************************************************************************/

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

idle() {
#asm
	idle
#endasm
}
