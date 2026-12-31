#include "emufox.h"

HGE			*hge;
HTARGET		rendertarget;
lua_State	*_L;
int			InstructionsPerFrame;
int			ClientToServerBytes;
int			ScrH,ScrW;

float LastThinkTime = 0;
float LastDataRateTime = 0;

bool FrameFunc() {
	if (hge->Input_GetKeyState(HGEK_ESCAPE)) return true;
	if (hge->Timer_GetTime() - LastThinkTime > 0.01) {
		dostring(_L,"ServerThink()","main");
		LastThinkTime = hge->Timer_GetTime();
	}
	if (hge->Timer_GetTime() - LastDataRateTime > 0.25) {
		char buf[256];
		float fps = hge->Timer_GetFPS();
		sprintf(&buf[0],"EmuFox, FPS: %.2f, Instructions: %d, Client-to-server data rate: %d bytes/sec",fps,InstructionsPerFrame,ClientToServerBytes*4);
		hge->System_SetState(HGE_TITLE,buf);

		ClientToServerBytes = 0;
		LastDataRateTime = hge->Timer_GetTime();
	}
	return false;
}


//Render game view
hgeQuad* renderQuad;

bool RenderFunc() {
	dostring(_L,"ClientThink()","main");

	hge->Gfx_BeginScene(0);

	
	renderQuad->tex = hge->Target_GetTexture(rendertarget);
	renderQuad->blend = BLEND_ALPHABLEND;

	renderQuad->v[0].x = 0;
	renderQuad->v[0].y = 0;
	renderQuad->v[0].tx = 0;
	renderQuad->v[0].ty = 0;
	renderQuad->v[0].col = 0xFFFFFFFF;

	renderQuad->v[1].x = ScrW;
	renderQuad->v[1].y = 0;
	renderQuad->v[1].tx = 1;
	renderQuad->v[1].ty = 0;
	renderQuad->v[1].col = 0xFFFFFFFF;

	renderQuad->v[2].x = ScrW;
	renderQuad->v[2].y = ScrH;
	renderQuad->v[2].tx = 1;
	renderQuad->v[2].ty = 1;
	renderQuad->v[2].col = 0xFFFFFFFF;

	renderQuad->v[3].x = 0;
	renderQuad->v[3].y = ScrH;
	renderQuad->v[3].tx = 0;
	renderQuad->v[3].ty = 1;
	renderQuad->v[3].col = 0xFFFFFFFF;


	hge->Gfx_RenderQuad(renderQuad);

	hge->Gfx_EndScene();

	return false;
}

void hsystem_init(lua_State *L) {
	_L = L;
	hge = hgeCreate(HGE_VERSION);

	ScrW = 800;
	ScrH = 500;

	hge->System_SetState(HGE_LOGFILE,		"");
	hge->System_SetState(HGE_FRAMEFUNC,		FrameFunc);
	hge->System_SetState(HGE_RENDERFUNC,	RenderFunc);
	hge->System_SetState(HGE_TITLE,			"EmuFox");

	hge->System_SetState(HGE_WINDOWED,		true);
	hge->System_SetState(HGE_SCREENWIDTH,	ScrW);
	hge->System_SetState(HGE_SCREENHEIGHT,	ScrH);
	hge->System_SetState(HGE_SCREENBPP,		32);

	hge->System_SetState(HGE_USESOUND,		false);
	hge->System_SetState(HGE_SHOWSPLASH,	false);

	hge->System_Initiate();
	rendertarget = hge->Target_Create(512,512,false);
	hge->Gfx_BeginScene(rendertarget);
	hge->Gfx_Clear(0x00000000);
	hge->Gfx_EndScene();

	renderQuad = new hgeQuad();

	surface_fonts_count = 0;
	createfont("Arial",16);
}

void hsystem_start() {
	hge->System_Start();
	hge->System_Shutdown();
	hge->Release();
}