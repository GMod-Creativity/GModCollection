strlen(str) char* str; {
#asm
  add ebp,2
  mov esi,ss:#ebp
  
  mov eax,0
__strlen_loop:
  cmp #esi,0
  je __strlen_end
  inc eax
  inc esi
  jmp __strlen_loop
__strlen_end:
#endasm
}

strcat(str1,str2) char *str1,*str2; {
#asm
  add ebp,2
  mov edi,ss:#ebp
  inc ebp
  mov esi,ss:#ebp
  
  push esi
  call _strlen
  pop esi
   
  add esi,eax
__strcat_loop:
  mov #esi,#edi
  cmp #edi,0
  je __strcat_end
  inc esi
  inc edi
  jmp __strcat_loop
__strcat_end:
#endasm
}

atoi(str) char* str; {
#asm
  mov EDX,EBP;
  add EDX,2;
  mov ESI,ss:#EDX;
  
  mov eax,0
  mov ebx,1
  cmp #esi,45 //45 = '-'
  jne __atoi_adding_loop
  mov ebx,-1
  inc esi
  __atoi_adding_loop:
  cmp #esi,48
  jl __atoi_bad_end
  cmp #esi,57
  jg __atoi_bad_end
  mul eax,10
  add eax,#esi
  sub eax,48
  inc esi
  cmp #esi,0
  jne __atoi_adding_loop
  jmp __atoi_good_end
  __atoi_bad_end:
  mov eax,0
  __atoi_good_end:
  mul eax,ebx
#endasm
}

strfind(str,c) char* str; char c; {
#asm
	add ebp,3
	mov esi,ss:#ebp
	dec ebp
	mov ebx,ss:#ebp
	
	mov eax,-1
	__strfind_loop:
	cmp #esi,ebx
	je __koniec_1
	inc esi
	cmp #esi,0
	je __koniec_2
	jmp __strfind_loop
	__koniec_1:
	inc ebp
	mov eax,esi
	sub eax,ss:#ebp
	__koniec_2:
#endasm
}

strcpy(str,pos,n,dest) char* str; int pos,n; char* dest; {
#asm
  add ebp,5
  mov esi,ss:#ebp
  dec ebp
  mov edx,ss:#ebp
  dec ebp
  mov ecx,ss:#ebp
  dec ebp
  mov edi,ss:#ebp
  
  add esi,edx
  __strcpy_loop:
  mov #edi,#esi
  inc edi
  inc esi
  cmp #esi,0
  je __strcpy_dalej
  loop __strcpy_loop
  __strcpy_dalej:
  mov #edi,0
#endasm
}