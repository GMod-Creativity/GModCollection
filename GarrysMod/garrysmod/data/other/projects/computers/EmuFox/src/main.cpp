#include "emufox.h"

int main (int argc, char **argv) {
  int status;
  lua_State *L = lua_open();  //create state
  if (L == NULL) return EXIT_FAILURE;
  luaopen_base(L);

  srand(GetTickCount());

  hsystem_init(L);
  init_functions(L);
  status = parsefile(L,"_emufox_.lua");

  //getc(stdin);
  hsystem_start();
  //while(true) {
  //  dostring(L,"Think()","main");
  //}

  lua_close(L);
  return (status) ? EXIT_FAILURE : EXIT_SUCCESS;
}

