#pragma warning (disable : 4244)

#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define lua_c

#include "lua.hpp"
#include "lauxlib.h"
#include "lualib.h"
#include "hge.h"

#include "functions.h"
#include "runlua.h"
#include "hsystem.h"
#include "hgenfont.h"
