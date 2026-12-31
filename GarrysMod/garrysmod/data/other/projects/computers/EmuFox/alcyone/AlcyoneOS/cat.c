#asm
  offset 1;
#endasm

#define NO_SIZE
#include "sys/bios_lib.c"
#include "lib/clib.c"
#include "sys/strings.c"

main() {
  char buf[256];
  int file;
  int fsize;
  int* mbuf;
    
  printf("filename=");
  readln(&buf,256);
  printf("\n");

  file = file_open(buf);
  if (file) {
    fsize = file_size(file);
    mbuf = malloc(fsize+1);
    if (mbuf) {
      file_read(file,mbuf,0,fsize);
      mbuf[fsize] = '\0';
    } else {
      printf("out of memory\n");
    }
    file_close(file);
	printf("ok\n");
	free(mbuf);
  } else {
    printf("not found\n");
  }
}
