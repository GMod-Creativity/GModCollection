/*(C) 2007-2009 by Black Phoenix***********************************************\
|                                   CSTR                                       |
\******************************************************************************/

/*
** strcmp - Compare strings str1 and str2
*/
strcmp(str1,str2) char* str1,str2; {
#asm
  mov EDX,EBP;
  add EDX,3;
  mov ESI,#EDX; //Param 1

  mov EDX,EBP;
  add EDX,2;
  mov EDI,#EDX; //Param 2

  __CompareNextChar:
    mov EAX,#ESI; //If ESI ended
    cmp EAX,0;
    jne __NotFirstEnd;
      cmp EAX,#EDI;
      je __SameSize;
    __NotFirstEnd:

    mov EAX,#EDI; //If EDI ended
    cmp EAX,0;
    jne __NotSecondEnd;
      cmp EAX,#ESI;
      je __SameSize;
    __NotSecondEnd:

    mov EAX,#ESI;
    sub EAX,#EDI;

    mov EBX,EAX;

    inc ESI;
    inc EDI;

    cmp EAX,0;
    je __CompareNextChar;
    jmp __Exit;
  __SameSize:
    mov EAX,EBX;
    jmp __Exit;
  __Exit:

#endasm
}

/*
** concatenate t to end of s
** s must be large enough
*/
strcat(s, t) char *s, *t; {
  char *d;
  d = s;
  --s;
  while (*++s) ;
  while (*s++ = *t++) ;
  return (d);
  }

/*
** return pointer to 1st occurrence of c in str, else 0
*/
strchr(str, c) char *str, c; {
  while(*str) {
    if(*str == c) return (str);
    ++str;
    }
  return (0);
  }

/*
** copy t to s
*/
strcpy(s, t) char *s, *t; {
  char *d;
  d = s;
  while (*s++ = *t++) ;
  return (d);
  }

/*
** return length of string s (fast version)
** NOTE: Modified by Black Phoenix for ZASM
*/
strlen(s) char *s; {
  #asm
    mov edx,ebp;
    add ebp,2; //First parameter
    mov edi,#ebp;
    mov eax,0;
    _strlenloop:
      inc eax;
      cmp #edi,0;
      jne _strlenloop;
    dec eax;
  #endasm
  }

/*
** concatenate n bytes max from t to end of s
** s must be large enough
*/
strncat(s, t, n) char *s, *t; int n; {
  char *d;
  d = s;
  --s;
  while(*++s) ;
  while(n--) {
    if(*s++ = *t++) continue;
    return(d);
    }
  *s = 0;
  return(d);
  }

/*
** strncmp(s,t,n) - Compares two strings for at most n
**                  characters and returns an integer
**                  >0, =0, or <0 as s is >t, =t, or <t.
*/
strncmp(s, t, n) char *s, *t; int n; {
  while(n && *s==*t) {
    if (*s == 0) return (0);
    ++s; ++t; --n;
    }
  if(n) return (*s - *t);
  return (0);
  }

/*
** copy n characters from sour to dest (null padding)
*/
strncpy(dest, sour, n) char *dest, *sour; int n; {
  char *d;
  d = dest;
  while(n-- > 0) {
    if(*d++ = *sour++) continue;
    while(n-- > 0) *d++ = 0;
    }
  *d = 0;
  return (dest);
  }

/*
** strrchr(s,c) - Search s for rightmost occurrance of c.
** s      = Pointer to string to be searched.
** c      = Character to search for.
** Returns pointer to rightmost c or NULL.
*/
strrchr(s, c) char *s, c; {
  char *ptr;
  ptr = 0;
  while(*s) {
    if(*s==c) ptr = s;
    ++s;
    }
  return (ptr);
  }
  
/*
** return 'true' if c is an ASCII character (0-127)
*/
isascii(c) unsigned c; {
  return (c < 128);
  }
  
/*
** return lower-case of c if upper-case, else c
*/
tolower(c) int c; {
  if(c<='Z' && c>='A') return (c+32);
  return (c);
  }

/*
** return upper-case of c if it is lower-case, else c
*/
toupper(c) int c; {
  if(c<='z' && c>='a') return (c-32);
  return (c);
  }
  
/*
** atoi(s) - convert s to integer.
*/
atoi(s) char *s; {
  int sign, n;
  while(*s == " ") ++s;
  sign = 1;
  if (*s == '-')
    sign = -1;
  if (*s == '+')
    ++s;
  n = 0;
  while((*s >= "0") && (*s <= "9")) n = 10 * n + *s++ - '0';
  return (sign * n);
  }

/*
** utoi -- convert unsigned decimal string to integer nbr
**          returns field size, else -1 on error
*/
utoi(decstr, nbr)  char *decstr;  int *nbr;  {
  int d,t; d=0;
  *nbr=0;
  while((*decstr>='0')&(*decstr<='9')) {
    t=*nbr;t=(10*t) + (*decstr++ - '0');
    if ((t>=0)&(*nbr<0)) return -1;
    d++; *nbr=t;
    }
  return d;
  }

/*
** xtoi -- convert hex string to integer nbr
**         returns field size, else ERR on error
*/
xtoi(hexstr, nbr) char *hexstr; int *nbr; {
  int d, b;  char *cp;
  d = *nbr = 0; cp = hexstr;
  while(*cp == '0') ++cp;
  while(1) {
    switch(*cp) {
      case '0': case '1': case '2':
      case '3': case '4': case '5':
      case '6': case '7': case '8':
      case '9':                     b=48; break;
      case 'A': case 'B': case 'C':
      case 'D': case 'E': case 'F': b=55; break;
      case 'a': case 'b': case 'c':
      case 'd': case 'e': case 'f': b=87; break;
       default: return (cp - hexstr);
      }
    if(d < 4) ++d; else return (-1);
    *nbr = (*nbr << 4) + (*cp++ - b);
    }
  }

/*
** Place n occurrences of ch at dest.
*/
pad(dest, ch, n) char *dest; unsigned n, ch; {
  while(n--) *dest++ = ch;
  }

/*
** left -- left adjust and null terminate a string
*/
left(str) char *str; {
  char *str2;
  str2=str;
  while(*str2==' ') ++str2;
  while(*str++ = *str2++);
  }

/*
** itox -- converts nbr to hex string of length sz
**         right adjusted and blank filled, returns str
**
**        if sz > 0 terminate with null byte
**        if sz = 0 find end of string
**        if sz < 0 use last byte for data
*/
itox(nbr, str, sz)  int nbr;  char str[];  int sz;  {
  int digit, offset;
  if(sz>0) str[--sz]=0;
  else if(sz<0) sz = -sz;
  else while(str[sz]!=0) ++sz;
  while(sz) {
    digit=nbr&15; nbr=(nbr>>4)&4095;
    if(digit<10) offset=48; else offset=55;
    str[--sz]=digit+offset;
    if(nbr==0) break;
    }
  while(sz) str[--sz]=' ';
  return str;
  }

/*
** itod -- convert nbr to signed decimal string of width sz
**         right adjusted, blank filled; returns str
**
**        if sz > 0 terminate with null byte
**        if sz = 0 find end of string
**        if sz < 0 use last byte for data
*/
itod(nbr, str, sz)  int nbr;  char str[];  int sz;  {
  char sgn;
  if(nbr<0) {nbr = -nbr; sgn='-';}
  else sgn=' ';
  if(sz>0) str[--sz]=NULL;
  else if(sz<0) sz = -sz;
  else while(str[sz]!=NULL) ++sz;
  while(sz) {
    str[--sz]=(nbr%10+'0');
    if((nbr=nbr/10)==0) break;
    }
  if(sz) str[--sz]=sgn;
  while(sz>0) str[--sz]=' ';
  return str;
  }

/*
** itoa(n,s) - Convert n to characters in s
*/
itoa(n, s) char *s; int n; {
  int sign;
  char *ptr;
  ptr = s;
  if ((sign = n) < 0) n = -n;
  do {
    *ptr++ = n % 10 + '0';
    } while ((n = n / 10) > 0);
  if (sign < 0) *ptr++ = '-';
  *ptr = '\0';
  reverse(s);
  }

/*
** itoab(n,s,b) - Convert "unsigned" n to characters in s using base b.
**                NOTE: This is a non-standard function.
*/
itoab(n, s, b) int n; char *s; int b; {
  char *ptr;
  int lowbit;
  ptr = s;
  b >>= 1;
  do {
    lowbit = n & 1;
    n = (n >> 1) & 32767;
    *ptr = ((n % b) << 1) + lowbit;
    if(*ptr < 10) *ptr += '0'; else *ptr += 55;
    ++ptr;
    } while(n /= b);
  *ptr = 0;
  reverse (s);
  }

/*
** reverse string in place
*/
reverse(s) char *s; {
  char *j;
  int c;
  j = s + strlen(s) - 1;
  while(s < j) {
    c = *s;
    *s++ = *j;
    *j-- = c;
    }
  }
  
/* FIXME: FIX THESE */
/* isalnum (c) int c; {return (_is[c] & ALNUM );} /* 'a'-'z', 'A'-'Z', '0'-'9' */
/* isalpha (c) int c; {return (_is[c] & ALPHA );} /* 'a'-'z', 'A'-'Z' */
/* iscntrl (c) int c; {return (_is[c] & CNTRL );} /* 0-31, 127 */
 isdigit (c) int c; {return (c >= "0" && c <= "9");} /* '0'-'9' */
/* isgraph (c) int c; {return (_is[c] & GRAPH );} /* '!'-'~' */
/* islower (c) int c; {return (_is[c] & LOWER );} /* 'a'-'z' */
/* isprint (c) int c; {return (_is[c] & PRINT );} /* ' '-'~' */
/* ispunct (c) int c; {return (_is[c] & PUNCT );} /* !alnum && !cntrl && !space */
 isspace (c) int c; {return (c = " ");} /* HT, LF, VT, FF, CR, ' ' */
/* isupper (c) int c; {return (_is[c] & UPPER );} /* 'A'-'Z' */
/* isxdigit(c) int c; {return (_is[c] & XDIGIT);} /* '0'-'9', 'a'-'f', 'A'-'F' */
