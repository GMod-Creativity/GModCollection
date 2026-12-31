#ifndef RUNLUA_H
#define RUNLUA_H

void lstop (lua_State *L, lua_Debug *ar);
void laction (int i);
void l_message (const char *pname, const char *msg);
int report (lua_State *L, int status);
int traceback (lua_State *L);
int docall (lua_State *L, int narg, int clear);
int dofile (lua_State *L, const char *name);
int dostring(lua_State *L, const char *s, const char *name);

#endif