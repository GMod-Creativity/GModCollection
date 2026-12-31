#include "emufox.h"
#include "hgefont.h"

void strreplace(char* text, char* from, char* to) {
	char* p = text;
	int len = strlen(from);
	while (*p) {
		if ((strncmp(p,from,len) == 0) && (*(p-1) != '"')) {
			strncpy(p,to,len);
			p += len;
		} else p++;
	}
}

int parsefile(lua_State *L, const char* fname) {
	FILE* f = fopen(fname,"rb");
	int sz;	char* buf;
	int status;

	if (!f) {
		printf("Error opening file: %s\n",fname);
		return 0;
	}

	fseek(f,0,2);
	sz = ftell(f); buf = (char*)malloc(sz+1);
	fseek(f,0,0);

	fread(buf,1,sz,f);
	buf[sz] = '\0';

	strreplace(buf,"//","--");
	strreplace(buf," && ","and ");
	strreplace(buf," || "," or ");
    strreplace(buf,"!=","~=");

	status = dostring(L,buf,fname);
	free(buf);
	return status;
}

int flua_print(lua_State *L) {
	if (lua_isstring(L,1)) {
		if (lua_isstring(L, 1)) printf("%s\n",lua_tostring(L,1));
		else printf("%s:%p",lua_type(L,1),lua_topointer(L,1));
	}
	return 0;
}

int flua_msg(lua_State *L) {
	if (lua_isstring(L,1)) {
		printf("%s",lua_tostring(L,1));
	}
	return 0;
}

int flua_include(lua_State *L) {
	if (lua_isstring(L,1)) {
		parsefile(L,lua_tostring(L,1));
	}
	return 0;
}

int flua_tonumber(lua_State *L) {
	if (lua_isstring(L,1)) {
		/*int a = atoi(lua_tostring(L,1));
		if ((a == 0) && (*lua_tostring(L,1) == '0')) {
			lua_pushinteger(L,a);
			return 1;
		} else {
			if (a == 0) {
				return 0;
			} else {
				lua_pushnumber(L,a);
				return 1;
			}
		}*/
		float f;
		if (sscanf_s(lua_tostring(L,1),"%g",&f)) {
			lua_pushnumber(L,f);
			return 1;
		} else return 0;
	}
	if (lua_isnumber(L,1)) {
		lua_pushnumber(L,lua_tonumber(L,1));
		return 1;
	}
	return 0;
}

int flua_tostring(lua_State *L) {
	if (lua_isstring(L,1)) {
		lua_pushstring(L,lua_tostring(L,1));
		return 1;
	}
	if (lua_isnumber(L,1)) {
		char buf[256];
		itoa((int)lua_tonumber(L,1),&buf[0],10);
		lua_pushstring(L,&buf[0]);
		return 1;
	}
	return 0;
}

int flua_readfile(lua_State *L) {
	if (lua_isstring(L,1)) {
		FILE* f = fopen(lua_tostring(L,1),"rb");
		int sz;	char* buf;

		if (!f) {
			printf("Error opening file: %s\n",lua_tostring(L,1));
			return 0;
		}

		fseek(f,0,2);
		sz = ftell(f); buf = (char*)malloc(sz+1);
		fseek(f,0,0);

		fread(buf,1,sz,f);
		buf[sz] = '\0';

		lua_pushstring(L,buf);
		free(buf);
		fclose(f);
	}
	return 1;
}

int flua_writefile(lua_State *L) {
	if (lua_isstring(L,1) && lua_isstring(L,2)) {
		FILE* f = fopen(lua_tostring(L,1),"w+");
		if (!f) {
			printf("Error writing %s",lua_tostring(L,1));
		} else {
			const char* buf = lua_tostring(L,2);
			fwrite(buf,1,strlen(buf),f);
			fclose(f);
		}
	}
	return 1;
}

int flua_appendfile(lua_State *L) {
	if (lua_isstring(L,1) && lua_isstring(L,2)) {
		FILE* f = fopen(lua_tostring(L,1),"a");
		if (!f) {
			printf("Error writing %s",lua_tostring(L,1));
		} else {
			const char* buf = lua_tostring(L,2);
			fwrite(buf,1,strlen(buf),f);
			fclose(f);
		}
	}
	return 1;
}

int flua_curtime(lua_State *L) {
	double time = hge->Timer_GetTime();
	lua_pushnumber(L,time);
	return 1;
}

int flua_wait(lua_State *L) {
	lua_pushnumber(L,getc(stdin));
	return 1;
}

int flua_kpressed(lua_State *L) {
	if (lua_isstring(L,1)) {
		const char* buf = lua_tostring(L,1);
		if (strlen(buf) == 1) {
			lua_pushinteger(L,hge->Input_GetKeyState(buf[0]));
		} else {
			lua_pushinteger(L,hge->Input_GetKeyState((int)atoi(buf)));
		}
		return 1;
	}
	if (lua_isnumber(L,1)) {
		lua_pushinteger(L,hge->Input_GetKeyState((int)lua_tonumber(L,1)));
		return 1;
	}
	return 0;
}

int flua_mousex(lua_State *L) {
	float mx,my;
	hge->Input_GetMousePos(&mx,&my);
	mx = (512.0f*(mx / (float)ScrW));
	my = (512.0f*(my / (float)ScrH));
	lua_pushinteger(L,mx);
	return 1;
}

int flua_mousey(lua_State *L) {
	float mx,my;
	hge->Input_GetMousePos(&mx,&my);
	mx = (512.0f*(mx / (float)ScrW));
	my = (512.0f*(my / (float)ScrH));
	lua_pushinteger(L,my);
	return 1;
}

int flua_cam_start2d(lua_State *L) {
	hge->Gfx_BeginScene(rendertarget);
	return 0;
}

int flua_cam_end2d(lua_State *L) {
	hge->Gfx_EndScene();
	return 0;
}

DWORD current_color = 0xFF000000;

int flua_surface_setdrawcolor(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	luaL_checktype(L, 2, LUA_TNUMBER);
	luaL_checktype(L, 3, LUA_TNUMBER);
	luaL_checktype(L, 4, LUA_TNUMBER);

	//FIXME: IS ALPHA SUPPORTED IN SURFACE?
	current_color = ((int)lua_tonumber(L,1) % 256)*0x10000+
					((int)lua_tonumber(L,2) % 256)*0x100+
					((int)lua_tonumber(L,3) % 256)*0x1+0xFF000000;
	return 0;
}

int flua_surface_drawrect(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	luaL_checktype(L, 2, LUA_TNUMBER);
	luaL_checktype(L, 3, LUA_TNUMBER);
	luaL_checktype(L, 4, LUA_TNUMBER);

	hgeQuad *quad = new hgeQuad();
	quad->blend = BLEND_ALPHABLEND;
	quad->v[0].x = lua_tonumber(L,1);
	quad->v[0].y = lua_tonumber(L,2);
	quad->v[0].col = current_color;

	quad->v[1].x = lua_tonumber(L,1)+lua_tonumber(L,3);
	quad->v[1].y = lua_tonumber(L,2);
	quad->v[1].col = current_color;

	quad->v[2].x = lua_tonumber(L,1)+lua_tonumber(L,3);
	quad->v[2].y = lua_tonumber(L,2)+lua_tonumber(L,4);
	quad->v[2].col = current_color;

	quad->v[3].x = lua_tonumber(L,1);
	quad->v[3].y = lua_tonumber(L,2)+lua_tonumber(L,4);
	quad->v[3].col = current_color;

	hge->Gfx_RenderQuad(quad);
	delete quad;
	return 0;
}

int flua_surface_drawtri(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	luaL_checktype(L, 2, LUA_TNUMBER);
	luaL_checktype(L, 3, LUA_TNUMBER);
	luaL_checktype(L, 4, LUA_TNUMBER);
	luaL_checktype(L, 5, LUA_TNUMBER);
	luaL_checktype(L, 6, LUA_TNUMBER);

	hgeTriple *tri = new hgeTriple();
	tri->blend = BLEND_ALPHABLEND;

	tri->v[0].x = lua_tonumber(L,1);
	tri->v[0].y = lua_tonumber(L,2);
	tri->v[0].col = current_color;

	tri->v[1].x = lua_tonumber(L,3);
	tri->v[1].y = lua_tonumber(L,4);
	tri->v[1].col = current_color;

	tri->v[2].x = lua_tonumber(L,5);
	tri->v[2].y = lua_tonumber(L,6);
	tri->v[2].col = current_color;

	hge->Gfx_RenderTriple(tri);
	delete tri;
	return 0;
}

int flua_surface_genfont(lua_State *L) {
	luaL_checktype(L, 1, LUA_TSTRING);
	luaL_checktype(L, 2, LUA_TNUMBER);

	lua_pushinteger(L, createfont(lua_tostring(L,1),lua_tointeger(L,2)));
	return 1;
}

int flua_surface_drawfont(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	luaL_checktype(L, 2, LUA_TSTRING);
	luaL_checktype(L, 3, LUA_TNUMBER);
	luaL_checktype(L, 4, LUA_TNUMBER);
	luaL_checktype(L, 6, LUA_TNUMBER);

	int align = lua_tointeger(L,6);
	if (align == 0) align = HGETEXT_LEFT;
	if (align == 1) align = HGETEXT_CENTER;

	surface_fonts[lua_tointeger(L,1)].fnt->SetColor(current_color);
	surface_fonts[lua_tointeger(L,1)].fnt->printf(
		lua_tointeger(L,3), lua_tointeger(L,4),
		align,"%s",lua_tostring(L,2));
	//lua_pushinteger(L, createfont(lua_tostring(L,1),lua_tointeger(L,2)));
	return 1;
}

int flua_setinstructions(lua_State *L) {
	InstructionsPerFrame = lua_tointeger(L,1);
	return 0;
}

int flua_sendbytes(lua_State *L) {
	ClientToServerBytes +=  lua_tointeger(L,1);
	return 0;
}

static const luaL_Reg cam_funcs[] = {
  {"Start2D", flua_cam_start2d},
  {"End2D", flua_cam_end2d},
  {NULL, NULL}
};

static const luaL_Reg surface_funcs[] = {
  {"SetDrawColor", flua_surface_setdrawcolor},
  {"DrawRect", flua_surface_drawrect},
  {"DrawTri", flua_surface_drawtri},
  {"GenFont", flua_surface_genfont},
  {"DrawFont", flua_surface_drawfont},
  {NULL, NULL}
};

FILE* bytes = 0;

int flua_bstart(lua_State *L) {
	luaL_checktype(L, 1, LUA_TSTRING);
	luaL_checktype(L, 2, LUA_TSTRING);
	
	if (bytes) fclose(bytes);
	bytes = fopen(lua_tostring(L,1),lua_tostring(L,2));
	return 0;
}

int flua_bseek(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	int pos = (int)(8*lua_tonumber(L,1));
	if (bytes) fseek(bytes,pos,0);
	return 0;
}

int flua_bwrite(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	double n = lua_tonumber(L,1);
	if (bytes) fwrite(&n,8,1,bytes);
	return 0;
}

int flua_bread(lua_State *L) {
	double n = 0;
	if (bytes) fread(&n,8,1,bytes);
	lua_pushnumber(L,n);
	return 1;
}

int flua_bend(lua_State *L) {
	if (bytes) fclose(bytes);
	return 0;
}

int flua_setscrsize(lua_State *L) {
	luaL_checktype(L, 1, LUA_TNUMBER);
	luaL_checktype(L, 2, LUA_TNUMBER);

	//ScrW = lua_tointeger(L,1);
	//ScrH = lua_tointeger(L,2);

	//hge->System_SetState(HGE_SCREENWIDTH,	ScrW);
	//hge->System_SetState(HGE_SCREENHEIGHT,	ScrH);

	return 0;
}

void init_functions(lua_State *L) {
	//luaopen_base(L);
	luaopen_math(L);
	luaopen_table(L);
	luaopen_string(L);
	luaopen_os(L);

	lua_register(L,"print",flua_print);
	lua_register(L,"include",flua_include);
	lua_register(L,"readfile",flua_readfile);
	lua_register(L,"writefile",flua_writefile);
	lua_register(L,"appendfile",flua_appendfile);
	lua_register(L,"wait",flua_wait);
	lua_register(L,"keypressed",flua_kpressed);
	lua_register(L,"mousex",flua_mousex);
	lua_register(L,"mousey",flua_mousey);
	lua_register(L,"SetInstructions",flua_setinstructions);
	lua_register(L,"SendBytes",flua_sendbytes);
	lua_register(L,"bytes_start",flua_bstart);
	lua_register(L,"bytes_write",flua_bwrite);
	lua_register(L,"bytes_read",flua_bread);
	lua_register(L,"bytes_seek",flua_bseek);
	lua_register(L,"bytes_end",flua_bend);
	lua_register(L,"SetScreenSize",flua_setscrsize);

	lua_register(L,"CurTime",flua_curtime);
	lua_register(L,"Msg",flua_msg);
	lua_register(L,"tonumber",flua_tonumber);
	lua_register(L,"tostring",flua_tostring);

	luaL_register(L,"cam",cam_funcs);
	luaL_register(L,"surface",surface_funcs);
}
