#ifndef SURFACE_H
#define SURFACE_H

#include "emufox.h"

extern HGE *hge;
extern HTARGET rendertarget;
extern int ScrH,ScrW;
extern int InstructionsPerFrame;
extern int ClientToServerBytes;
extern void hsystem_init(lua_State *L);
extern void hsystem_start();

#endif