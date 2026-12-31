#define NO_SIZE
#include "sys/bios_lib.c"
#include "sys/strings.c"
#include "sys/interrupts.c"

char path[1024];
char temp_path[1024];
char* query;
int i,j,a;
char buffer[512],bufferx[20];
char buffer2[16],name[13];
int x,y,param;
int handle;
int executed;
char seg;

int com_table[14];
int n_commands;

init_com_table() {
  com_table[0] = "dir";
  com_table[1] = dir;
  com_table[2] = "cd";
  com_table[3] = cd;
  com_table[4] = "md";
  com_table[5] = md;
  com_table[6] = "del";
  com_table[7] = del;
  com_table[8] = "fdump";   //com = with org 1
  com_table[9] = fdump;
  com_table[10] = "cls";
  com_table[11] = cls;
  com_table[12] = "freemem";
  com_table[13] = freemem;
  n_commands = 7;
}

init_interrupts() {
	//set_int_addr(40,system_interrupt);
	set_int_addr(41,hdd_interrupt);
	set_int_addr(42,string_interrupt);
}

do_query() {
    printf(path);
    printf(query);
    readln(buffer,512);
}

root_entries() {
#asm
  push fs
  mov fs,1182080
  mov eax,fs:#5
  mul eax,8
  pop fs
#endasm
}

read_root_entry(num) int num; {
#asm
  push fs
  add ebp,2
  mov esi,ss:#ebp
  mul esi,16
  mov fs,1182080  //hdd
  mov edx,fs:#4
  inc edx
  mul edx,128
  add esi,edx
  add esi,fs
  lea edi,#_buffer2
  mcopy 16
  pop fs
#endasm
}

dir(parametr) 
char* parametr;
{  
  if(strcmp(path,"")!=0)
  {
        handle = file_open(path);
        a = file_size(handle);
        a/=16;
        for(i=0;i<a;i++)
        {
            file_read(handle,buffer2,i*16,16);
            if(buffer2[0]!=0)
            {
                strcpy(buffer2,0,12,name);
                name[12]=0;
                scr_getdata(&x,&y,&param);
                printf(name);
                scr_gotoxy(13,y);
                printnum(buffer2[12],0);
                if(buffer2[15]%2==1)
                {
                    scr_gotoxy(29,y);
                    scr_setparam(99);
                    printf("D");
                    scr_setparam(param);
                }
                else
                    printf("\n");
            }
        }
        file_close(handle);
  }
  else
  {
    for(i=0;i<root_entries();i++)
    {
        read_root_entry(i);
        if(buffer2[0]!=0)
        {
            strcpy(buffer2,0,12,name);
            name[12]=0;
            scr_getdata(&x,&y,&param);
            printf(name);
            scr_gotoxy(13,y);
            printnum(buffer2[12],0);
            if(buffer2[15]%2==1)
            {
                scr_gotoxy(29,y);
                scr_setparam(99);
                printf("D");
                scr_setparam(param);
            }
            else
                printf("\n");
        }
    }
  }
}

cd(parametr) 
char* parametr;
{  
    temp_path[0]=0;
    if(strcmp(parametr,"..")==0)
    {
        a=strlen(path);
        while(path[a]!='/') a--;
        path[a]=0;
    }
    else
    {
        strcat(temp_path,path);
        strcat(temp_path,"/");
        strcat(temp_path,parametr);
        handle = file_open(temp_path);
        if(handle<0)
        {
            printf("Invalid directory.\n");
            return;
        }
        if(file_attributes(handle)%2!=1)
        {
            printf("Invalid directory.\n");
            return;
        }
        file_close(handle);
        strcpy(temp_path,0,strlen(temp_path),path);
    }
}

md(parametr) 
char* parametr;
{  
    temp_path[0]=0;
    strcat(temp_path,path);
    strcat(temp_path,"/");
    strcat(temp_path,parametr);
    handle = file_create(temp_path,1);
    file_close(handle);
}

del(parametr) 
char* parametr;
{  
    temp_path[0]=0;
    strcat(temp_path,path);
    strcat(temp_path,"/");
    strcat(temp_path,parametr);
    handle = file_delete(temp_path);
    if(handle==-1) printf("Error -1.\n");
}

fdump(parametr) 
char* parametr;
{  
    a = FLOPPY;
    #asm
      sub #_a,ds
    #endasm
    temp_path[0]=0;
    strcat(temp_path,path);
    strcat(temp_path,"/");
    strcat(temp_path,parametr);
    handle = file_create(temp_path,0);
    handle = file_write(handle,a+1,0,(*a));
    file_close(handle);
}

cls(parametr) 
char* parametr;
{  
	scr_clrscr();
}

freemem(parametr) 
char* parametr;
{
	printf("Free memory: ");
	printnum(free_memory(),0);
	printf(" B\nFree HDD: ");
	printnum(free_hdd(),0);
	printf(" B\n");
}

main() {   
	#asm
		mov #_seg,cs
	#endasm
    init_com_table();
	init_interrupts();
    query = "-> ";
    path[0]=0;
    printf("Starting Alcyone v0.3\n");
    while(1)
    {
        do_query();
        a = strfind(buffer,' ');
        if(a==-1) a=20;
        strcpy(buffer,0,a,bufferx);
        
        executed = 0;
        
        for(j=0;(j<n_commands)&&(executed==0);j++)
        {
            if(strcmp(bufferx,com_table[2*j])==0)
            {
                strcpy(buffer,a+1,strlen(buffer),bufferx);
                com_table[2*j+1](bufferx);
                executed = 1;
            }
        }
        
        if(executed==0)
        {
            temp_path[0]=0;
            strcat(temp_path,path);
            strcat(temp_path,"/");
            strcat(temp_path,bufferx);
            strcat(temp_path,".bin");
            handle=file_open(temp_path);
            if(handle>0)
            {
                a = malloc(file_size(handle));
                if(a<0)
                {
                    printf("Low memory.\n");
                    continue;
                }
                #asm
                  sub #_a,ds
                #endasm
                file_read(handle,a,0,file_size(handle));
                #asm
                  add #_a,ds
                  mov eax,#_a
                  push ds
                  mov ds,eax
                  callf 0,eax
                  pop ds
                #endasm
                free(a);
                executed=1;
            }
        }
        
        if(executed==0)
        {
            temp_path[0]=0;
            strcat(temp_path,path);
            strcat(temp_path,"/");
            strcat(temp_path,bufferx);
            strcat(temp_path,".com");
            handle=file_open(temp_path);
            if(handle>0)
            {
                a = malloc(file_size(handle));
                if(a<0)
                {
                    printf("Low memory.\n");
                    continue;
                }
                #asm
                  sub #_a,ds
                #endasm
                file_read(handle,a,0,file_size(handle));
                #asm
                  add #_a,ds
                  mov eax,#_a
                  dec eax
                  push ds
                  mov ds,eax
                  callf 1,eax
                  pop ds
                #endasm
                free(a);
                executed=1;
            }
        }
        
        if(executed==0)
            printf("Invalid command.\n");
    }
}

/**************************** interrupt ********************************************/