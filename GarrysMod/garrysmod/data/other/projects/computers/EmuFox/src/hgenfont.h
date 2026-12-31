#ifndef HGENFONT_H
#define HGENFONT_H

#include "hgesprite.h"
#include "hgefont.h"

#define MAX_TEXTURE_SIZE 1024

struct SURFACE_FONT_RECORD {
	HTEXTURE tex;
	hgeFont	*fnt;
};

struct CHAR_DESC {
	int x, y, w, h;
	int a, c;
};

extern int createfont(const char* name, int size);

extern SURFACE_FONT_RECORD surface_fonts[8192];
extern int surface_fonts_count;

#endif