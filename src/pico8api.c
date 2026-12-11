#include <time.h>
#include "nvs_flash.h"
#include "nvs.h"
#include "pico8api.h"
#include "engine.h"
#include "backend.h"
#include "lua/lauxlib.h"
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void gfx_line(int16_t x0, int16_t y0, int16_t x1, int16_t y1, const palidx_t color);
// callers have to ensure this is not called with x > SCREEN_WIDTH or y > SCREEN_HEIGHT
static inline void put_pixel(uint8_t x, uint8_t y, palidx_t p){
    if (x&0x1) {
        frontbuffer[(y*SCREEN_WIDTH/2+x/2)] &= 0x0f;
        frontbuffer[(y*SCREEN_WIDTH/2+x/2)] |= (pal_map[p] << 4);
    } else {
        frontbuffer[(y*SCREEN_WIDTH/2+x/2)] &= 0xf0;
        frontbuffer[(y*SCREEN_WIDTH/2+x/2)] |= pal_map[p];
    }
}

static uint16_t fill_pat = 0; static bool fill_trans = false;
void guarded_put_pixel(int16_t x, int16_t y, palidx_t p){
	if(x>=0&&x<SCREEN_WIDTH && y<SCREEN_HEIGHT&&y>=0 && x>=drawstate.clip_x && x<drawstate.clip_x+drawstate.clip_w && y>=drawstate.clip_y && y<drawstate.clip_y+drawstate.clip_h) {
		if (fill_trans && fill_pat && ((fill_pat >> (15 - ((y & 3) * 4 + (x & 3)))) & 1)) return; if (p > 15 || fill_pat) p = ((fill_pat >> (15 - ((y & 3) * 4 + (x & 3)))) & 1) ? ((p >> 4) & 15) : (p & 15); put_pixel(x, y, p);
	}
}

void gfx_ovalfill(int16_t x0, int16_t y0, int16_t x1, int16_t y1, palidx_t p){
   int a = abs (x1 - x0), b = abs (y1 - y0), b1 = b & 1; /* values of diameter */
   long dx = 4 * (1 - a) * b * b, dy = 4 * (b1 + 1) * a * a; /* error increment */
   long err = dx + dy + b1 * a * a, e2; /* error of 1.step */

   if (x0 > x1) { x0 = x1; x1 += a; } /* if called with swapped points */
   if (y0 > y1) y0 = y1; /* .. exchange them */
   y0 += (b + 1) / 2;
   y1 = y0-b1;   /* starting pixel */
   a *= 8 * a; b1 = 8 * b * b;
   do
   {
	   for(int16_t y=y1; y<=y0; y++){
		   guarded_put_pixel(x0, y, p);
		   guarded_put_pixel(x1, y, p);
	   }
       e2 = 2 * err;
       if (e2 >= dx)
       {
          x0++;
          x1--;
          err += dx += b1;
       } /* x step */
       if (e2 <= dy)
       {
          y0++;
          y1--;
          err += dy += a;
       }  /* y step */
   } while (x0 <= x1);
   while (y0-y1 < b)
   {  /* too early stop of flat ellipses a=1 */
       guarded_put_pixel(x0-1, y0, p); /* -> finish tip of ellipse */
       guarded_put_pixel(x1+1, y0++, p);
       guarded_put_pixel(x0-1, y1, p);
       guarded_put_pixel(x1+1, y1--, p);
   }
}

void gfx_oval(int16_t x0, int16_t y0, int16_t x1, int16_t y1, palidx_t p){
   int a = abs (x1 - x0), b = abs (y1 - y0), b1 = b & 1; /* values of diameter */
   long dx = 4 * (1 - a) * b * b, dy = 4 * (b1 + 1) * a * a; /* error increment */
   long err = dx + dy + b1 * a * a, e2; /* error of 1.step */

   if (x0 > x1) { x0 = x1; x1 += a; } /* if called with swapped points */
   if (y0 > y1) y0 = y1; /* .. exchange them */
   y0 += (b + 1) / 2;
   y1 = y0-b1;   /* starting pixel */
   a *= 8 * a; b1 = 8 * b * b;
   do
   {
       guarded_put_pixel(x1, y0, p); /*   I. Quadrant */
       guarded_put_pixel(x0, y0, p); /*  II. Quadrant */
       guarded_put_pixel(x0, y1, p); /* III. Quadrant */
       guarded_put_pixel(x1, y1, p); /*  IV. Quadrant */
       e2 = 2 * err;
       if (e2 >= dx)
       {
          x0++;
          x1--;
          err += dx += b1;
       } /* x step */
       if (e2 <= dy)
       {
          y0++;
          y1--;
          err += dy += a;
       }  /* y step */
   } while (x0 <= x1);
   while (y0-y1 < b)
   {  /* too early stop of flat ellipses a=1 */
       guarded_put_pixel(x0-1, y0, p); /* -> finish tip of ellipse */
       guarded_put_pixel(x1+1, y0++, p);
       guarded_put_pixel(x0-1, y1, p);
       guarded_put_pixel(x1+1, y1--, p);
   }
}

void gfx_circlefill(int16_t x, int16_t y, int16_t radius, palidx_t p){
    uint32_t r_sq = radius * radius;
    for (int w = 0; w <= radius * 2; w++) {
        int dx = radius - w; // horizontal offset
        uint32_t dx_sq = dx * dx;
        if((x + dx) < 0) continue;
        if((x + dx) >= SCREEN_WIDTH) continue;
        for (int h = 0; h <= radius * 2; h++) {
            int dy = radius - h; // vertical offset
            if((y + dy) >= SCREEN_HEIGHT) continue;
            if((y + dy) < 0) continue;
            if ((dx_sq + dy*dy) <= r_sq) {
                guarded_put_pixel(x + dx, y + dy, p);
            }
        }
    }
}
void gfx_circle(int32_t centreX, int32_t centreY, int32_t radius, palidx_t color){
    const int32_t diameter = (radius * 2);

    int32_t x = (radius - 1);
    int32_t y = 0;
    int32_t tx = 1;
    int32_t ty = 1;
    int32_t error = (tx - diameter);

    while (x >= y) {
        //  Each of the following renders an octant of the circle
        guarded_put_pixel(centreX + x, centreY - y, color);
        guarded_put_pixel(centreX + x, centreY + y, color);
        guarded_put_pixel(centreX - x, centreY - y, color);
        guarded_put_pixel(centreX - x, centreY + y, color);
        guarded_put_pixel(centreX + y, centreY - x, color);
        guarded_put_pixel(centreX + y, centreY + x, color);
        guarded_put_pixel(centreX - y, centreY - x, color);
        guarded_put_pixel(centreX - y, centreY + x, color);

        if (error <= 0) {
            ++y;
            error += ty;
            ty += 2;
        }

        if (error > 0) {
            --x;
            tx += 2;
            error += (tx - diameter);
        }
    }
}


void gfx_cls(palidx_t c) {
    memset(frontbuffer, ((c & 0xf) << 4) | (c & 0xf), sizeof(frontbuffer));
}

void gfx_rect(int16_t x0, int16_t y0, int16_t x2, int16_t y2, const palidx_t color) {
    x0 = MAX(0, MIN(x0, SCREEN_WIDTH-1));
    x2 = MIN(x2, SCREEN_WIDTH-1);
    y0 = MAX(0, MIN(y0, SCREEN_HEIGHT-1));
    y2 = MIN(y2, SCREEN_HEIGHT-1);

    for(int16_t y=y0; y<=y2; y++)
        for(int16_t x=x0; x<=x2; x++)
            if ((y==y0) || (y==y2) || (x==x0) || (x==x2))
                guarded_put_pixel(x, y, color);
}

void gfx_rectfill(int16_t x0, int16_t y0, int16_t x2, int16_t y2, const palidx_t color) {
    // this is _inclusive_
    x0 = MAX(0, MIN(x0, SCREEN_WIDTH-1));
    x2 = MIN(x2, SCREEN_WIDTH-1);
    y0 = MAX(0, MIN(y0, SCREEN_HEIGHT-1));
    y2 = MIN(y2, SCREEN_HEIGHT-1);

    for(int16_t y=y0; y<=y2; y++) {
        for(int16_t x=x0; x<=x2; x++) {
            guarded_put_pixel(x, y, color);
        }
    }
}


inline palidx_t get_pixel(uint8_t x, uint8_t y) {
    if (x&0x1) {
        return (frontbuffer[(y*SCREEN_WIDTH/2+x/2)] & 0xf0) >> 4;
    } else {
        return (frontbuffer[(y*SCREEN_WIDTH/2+x/2)] & 0x0f);
    }
}


static void map(int16_t mapX, int16_t mapY, int16_t screenX, int16_t screenY, uint8_t cellW, uint8_t cellH, uint8_t layerFlags=0) {

    //Map at 0 -16, S 0 0, C 16 16, F 4
    if(mapX<0) return;
    if(mapY<0) return;
    const uint8_t sprite_count = 16;

    for(uint8_t y = mapY; y < mapY+cellH; y++) {
        int16_t ty = screenY+(y-mapY)*8;

        for(uint8_t x = mapX; x < mapX+cellW; x++) {
            uint8_t sprite = map_data[x+y*128];
            if(sprite==0) continue;

            int16_t tx = screenX+(x-mapX)*8;
            uint8_t flags = spritesheet.flags[sprite];
            const uint8_t xIndex = sprite % sprite_count;
            const uint8_t yIndex = sprite / sprite_count;

            if ((flags & layerFlags) == layerFlags && sprite != 0) {
                render(&spritesheet, sprite, tx, ty, -1, false, false);
            }
        }
    }
}

void render_text(Spritesheet* s, uint16_t sprite, uint8_t x0, uint8_t y0, uint8_t width_ratio, uint8_t height_ratio) {
    const uint8_t sprite_count = 16;
    const uint8_t xIndex = sprite % sprite_count;
    const uint8_t yIndex = sprite / sprite_count;
    uint8_t val;

    if (drawstate.bg_color) {
        for (uint8_t y=0; y<7*height_ratio; y++) {
            if ((y+y0-1) >= SCREEN_HEIGHT) return;
            for (uint8_t x=0; x<9*width_ratio; x++) {
                if ((x+x0-1) >= SCREEN_WIDTH) break;
                put_pixel(x0+x-1, y0+y-1, drawstate.bg_color);
            }
        }
    }
    for (uint8_t y=0; y<6*height_ratio; y++) {
        if ((y+y0) >= SCREEN_HEIGHT) return;
        // TODO: memcpy if far from edges
        for (uint8_t x=0; x<8*width_ratio; x++) {
            if ((x+x0) >= SCREEN_WIDTH) break;
            val = s->sprite_data[y/height_ratio*128 + x/width_ratio + xIndex*8 + yIndex*8*128];
            if (val!=0) {
                put_pixel(x0+x, y0+y, drawstate.pen_color);
            }
        }
    }

}

void _print(const char* text, const uint8_t textLen, int16_t x, int16_t y, int16_t paletteIdx) {
    // FIXME: this only works for ascii
    // FIXME: this should crop, and return the "cropped" number
    drawstate.pen_color = paletteIdx;

    int16_t print_x_offset = x;
    int16_t print_y_offset = y;
	uint8_t char_width = 4;
    int16_t print_width_ratio = 1;
    int16_t print_height_ratio = 1;
    int16_t old_pen;

	uint8_t i = 0;
	while (i<textLen) {
		bool printed_double_wide = false;
		uint8_t c = text[i];
        // FIXME: have to handle all control chars in a row
		switch(c) {
			case 6: // \^ change rendering modes
				if (i==textLen-1) return; // text ends in \^; probably illegal
				i++;
				if (i==textLen-1) return; // text ends in \^<MODE>; pointless
				c = text[i];
				switch(c) {
					case 'w':
						print_width_ratio = 2; // FIXME, maybe *= 2?
						break;
					case 't':
						print_height_ratio = 2;
						break;
					case 'i': // inverted
						old_pen = drawstate.pen_color;
						drawstate.pen_color = drawstate.bg_color;
						drawstate.bg_color = old_pen;
						break;
                    case 'g': // home
                        print_x_offset = x;
                        print_y_offset = y;
                        break;
                    case '-': // disable something
                        if (i==textLen-1) return; // text ends in \^-; probably illegal
                        i++;
                        if (i==textLen-1) return; // text ends in \^-<MODE>; pointless
                        c = text[i];
                        switch(c) {
                            case 'i': // inverted
                                // FIXME probably not how it should be done
                                old_pen = drawstate.pen_color;
                                drawstate.pen_color = drawstate.bg_color;
                                drawstate.bg_color = old_pen;
                                break;
                            default:
                                printf("supposed to disable %c now\n", c);
                        }
                        break;
				}
				i++;
				c = text[i];
				break;
			case '\n':
                print_x_offset = x;
                print_y_offset += 6;
				if (i==textLen-1) return; // text ends in \n; pointless
				i++;
				c = text[i];
				break;
			case '\f':
				// TODO: hex colors (a-f)
				if (i==textLen-1) return; // text ends in \f; probably illegal
				i++;
				drawstate.pen_color = (text[i] >= 'a') ? text[i] - 'a' + 10 : text[i] - '0'; // ascii numbers are offset by '0'
				if (i==textLen-1) return; // text ends in \f<COLOR>; pointless
				i++;
				c = text[i];
				break;
			case 0x2: // \#
				// TODO: hex colors (a-f)
				if (i==textLen-1) return; // text ends in \#; probably illegal
				i++;
				drawstate.bg_color = (text[i] >= 'a') ? text[i] - 'a' + 10 : text[i] - '0'; // ascii numbers are offset by '0'
				if (i==textLen-1) return; // text ends in \#<COLOR>; pointless
				i++;
				c = text[i];
				break;
			case 0xe2: 
				i++;
				c = text[i];
				switch(c) {
					case 0x9d:// ❎ = 0xe2 0x9d 0x8e
						printed_double_wide = true;
						c = 151; // X in font
						i += 1;
						break;
					case 0x99:// ❤️ = 0xe2 0x99 0xa5
						printed_double_wide = true;
						c = 135; // heart in font
						i += 1;
						break;
					case 0xac:// U/L/D
						i++;
						c = text[i];
						switch (c) {
							case 0x86: // U
								printed_double_wide = true;
								c = 9*16+4; // UP
								i += 3;
								break;
							case 0x85: // L
								printed_double_wide = true;
								c = 8*16+11; // L
								i += 3;
								break;
							case 0x87: // D
								printed_double_wide = true;
								c = 8*16+3; // D
								i += 3;
								break;
						}
						break;
					case 0x9e: // RIGHT = 0xe2 0x9e +4
						printed_double_wide = true;
						c = 9*16+1; // RIGHT
						i += 4;
						break;
				}
				break;
			case 0xf0: // 🅾  = 0xf0 0x9f 0x85 0xbe
				printed_double_wide = true;
				c = 142; // "circle" in font (square)
				i += 6;
				break;
		}
		if (c > 15) { // FIXME: this covers \^w\^t (many specials in a row)
			render_text(&fontsheet, c, print_x_offset, print_y_offset, print_width_ratio, print_height_ratio);
			print_x_offset += (char_width * print_width_ratio);
			i++;
		}
		if (printed_double_wide)
			print_x_offset += (char_width * print_width_ratio);
	}
	drawstate.bg_color = 0;

}

// Bresenham line algorithm
// https://gist.github.com/bert/1085538
void gfx_line(int16_t x0, int16_t y0, int16_t x1, int16_t y1, const palidx_t color) {
    int16_t dx =  abs (x1 - x0), sx = x0 < x1 ? 1 : -1;
    int16_t dy = -abs (y1 - y0), sy = y0 < y1 ? 1 : -1; 
    int16_t err = dx + dy, e2; /* error value e_xy */

    for (;;){  /* loop */
        guarded_put_pixel(x0,y0, color);
        if (x0 == x1 && y0 == y1) break;
        e2 = 2 * err;
        if (e2 >= dy) { err += dy; x0 += sx; } /* e_xy+e_x > 0 */
        if (e2 <= dx) { err += dx; y0 += sy; } /* e_xy+e_y < 0 */
    }
}
static int16_t print_cx = 0, print_cy = 0;
int _lua_print(lua_State* L) {
    int argc = lua_gettop(L);
    const char* text; size_t textLen = 0;
    if (lua_isstring(L, 1)) text = lua_tolstring(L, 1, &textLen);
    else if (lua_isboolean(L, 1)) { text = lua_toboolean(L, 1) ? "true" : "false"; textLen = strlen(text); }
    else { text = "nil"; textLen = 3; }
    bool at = (argc >= 3);
    int16_t x = at ? (int16_t)luaL_checkinteger(L, 2) - drawstate.camera_x : print_cx;
    int16_t y = at ? (int16_t)luaL_checkinteger(L, 3) - drawstate.camera_y : print_cy;
    int16_t c = at ? luaL_optinteger(L, 4, drawstate.pen_color) : luaL_optinteger(L, 2, drawstate.pen_color);
    if (at ? argc >= 4 : argc >= 2) drawstate.pen_color = (uint8_t)c; _print(text, (uint8_t)textLen, x, y, c);
    if (!at) { print_cy = y + 6; print_cx = 0; }
    lua_pushnumber(L, x + ((uint8_t)textLen) * 4 + (at ? drawstate.camera_x : 0));
    return 1;
}

int _lua_palt(lua_State* L) {
    uint8_t argcount = lua_gettop(L);
    if (argcount == 0) {
        // reset for all colors
        reset_transparency();
        return 0;
    }
    if (argcount == 1) {
        // TODO: should this use fix32?? not sure if rotr is what i want
        uint16_t bitfield = luaL_checkinteger(L, 1);
        for(uint8_t idx = 0; idx < 16; idx++) {
            drawstate.transparent[idx] = (bitfield & 1);
            bitfield >>= 1;
        }
        return 0;
    }
    uint8_t idx = luaL_checkinteger(L, 1);
    bool transparent = lua_toboolean(L, 2);
    drawstate.transparent[idx] = transparent;

    return 0;
}


#define SC565(r,g,b) ((color_t)((((r)>>3)<<11)|(((g)>>2)<<5)|((b)>>3)))
static color_t secret_rgb(int v) { static const color_t t[32] = { SC565(0,0,0),SC565(29,43,83),SC565(126,37,83),SC565(0,135,81),SC565(171,82,54),SC565(95,87,79),SC565(194,195,199),SC565(255,241,232),SC565(255,0,77),SC565(255,163,0),SC565(255,236,39),SC565(0,228,54),SC565(41,173,255),SC565(131,118,156),SC565(255,119,168),SC565(255,204,170),SC565(41,24,20),SC565(17,29,53),SC565(66,33,54),SC565(18,83,89),SC565(116,47,41),SC565(73,51,59),SC565(162,136,121),SC565(243,239,125),SC565(190,18,80),SC565(255,108,36),SC565(168,231,46),SC565(0,181,67),SC565(6,90,181),SC565(117,70,101),SC565(255,110,89),SC565(255,157,129) }; if (v >= 128 && v < 144) return t[16 + v - 128]; return t[v & 15]; }
void _replace_palette(uint8_t palIdx, lua_State* L) {
    // Push another reference to the table on top of the stack (so we know
    // where it is, and this function can work for negative, positive and
    // pseudo indices
    lua_pushvalue(L, 1);
    // stack now contains: -1 => table
    lua_pushnil(L);
    // stack now contains: -1 => nil; -2 => table
    while (lua_next(L, -2))
    {
        // stack now contains: -1 => value; -2 => key; -3 => table
        const uint8_t value = luaL_checkinteger(L, -1);
        const uint8_t key = luaL_checkinteger(L, -2);
        if (key == 0 || (key >= 1 && key <= 16)) { int ci = key ? key - 1 : 0; if (palIdx == 1) palette[ci] = secret_rgb(value); else pal_map[ci] = value & 15; }
        // pop value, leaving original key
        lua_pop(L, 1);
        // stack now contains: -1 => key; -2 => table
    }
    // stack now contains: -1 => table (when lua_next returns 0 it pops the key
    // but does not push anything.)
    // Pop table
    lua_pop(L, 1);
    // Stack is now the same as it was on entry to this function
}

int _lua_pal(lua_State* L) {
    // TODO: significant functionality missing
    // https://pico-8.fandom.com/wiki/Pal
    uint8_t argcount = lua_gettop(L);
    if (argcount == 0) {
        memcpy(pal_map, orig_pal_map, sizeof(orig_pal_map)); for (int i = 0; i < 16; i++) palette[i] = original_palette[i];
        reset_transparency();
        return 0;
    }
    if(lua_istable(L, 1)) {
        uint8_t palIdx = luaL_optinteger(L, 2, 0);
        _replace_palette(palIdx, L);
        return 0;
    }

    const uint8_t origIdx = luaL_optinteger(L, 1, 0) & 15;
    const uint8_t newIdx = luaL_optinteger(L, 2, 0) & 15;
    if (luaL_optinteger(L, 3, 0) == 1) palette[origIdx] = original_palette[newIdx]; else pal_map[origIdx] = newIdx;
    return 0;
}

inline void cls(uint8_t palIdx = 0) {
    gfx_cls(palIdx);
}
int _lua_cls(lua_State* L) {
    uint8_t palIdx = luaL_optinteger(L, 1, 0);
    cls(palIdx); print_cx = 0; print_cy = 0;
    return 0;
}

static bool sspr_fx = false, sspr_fy = false; int _lua_sspr(lua_State* L) {
    // TODO: optional w/h/flip_x/flip_y
    // sspr( sx, sy, sw, sh, dx, dy, [dw,] [dh,] [flip_x,] [flip_y] )
    int sx = luaL_optinteger(L, 1, 0);
    int sy = luaL_checkinteger(L, 2);
    int sw = luaL_checkinteger(L, 3);
    int sh = luaL_checkinteger(L, 4);
    int dx = luaL_checkinteger(L, 5);
    int dy = luaL_checkinteger(L, 6);
    int dw = luaL_optinteger(L, 7, sw);
    int dh = luaL_optinteger(L, 8, sh);
    sspr_fx = lua_toboolean(L, 9); sspr_fy = lua_toboolean(L, 10); render_stretched(&spritesheet, sx, sy, sw, sh, dx, dy, dw, dh); sspr_fx = sspr_fy = false;
    return 0;
}

inline void spr(uint16_t n, z8::fix32 x, z8::fix32 y, z8::fix32 w = z8::fix32(1.0f), z8::fix32 h = z8::fix32(1.0f), bool flip_x = false, bool flip_y = false) {
    render_many(&spritesheet, n, (int16_t)x, (int16_t)y, -1, flip_x, flip_y, w, h);
}

int _lua_spr(lua_State* L) {
    uint8_t argcount = lua_gettop(L);
    if (argcount < 3)
        return 0;

    int n = luaL_optinteger(L, 1, -1);
    if (n==-1)
        return 0;
    int x = luaL_checkinteger(L, 2);
    int y = luaL_checkinteger(L, 3);
    z8::fix32 w = luaL_optinteger(L, 4, 1.0);
    z8::fix32 h = luaL_optinteger(L, 5, 1.0);

    bool flip_x = false;
    bool flip_y = false;

    if (argcount >= 6)
        flip_x = lua_toboolean(L, 6);
    if (argcount >= 7)
        flip_y = lua_toboolean(L, 7);

    spr(n, x, y, w, h, flip_x, flip_y);

    return 0;
}

int _lua_line(lua_State* L) {
    //TODO: handle all cases https://pico-8.fandom.com/wiki/Line
    int16_t x0 = luaL_optinteger(L, 1, drawstate.line_x);
    int16_t y0 = luaL_optinteger(L, 2, drawstate.line_y);
    int16_t x1 = luaL_optinteger(L, 3, 0);
    int16_t y1 = luaL_optinteger(L, 4, 0);
    int col = luaL_optinteger(L, 5, drawstate.pen_color);
    drawstate.pen_color = col;
    drawstate.line_x = x1;
    drawstate.line_y = y1;
    gfx_line(x0-drawstate.camera_x, y0-drawstate.camera_y, x1-drawstate.camera_x, y1-drawstate.camera_y, col);
    return 0;
}

int _lua_rect(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);
    int16_t x2 = luaL_checkinteger(L, 3);
    int16_t y2 = luaL_checkinteger(L, 4);
    int col = luaL_optinteger(L, 5, drawstate.pen_color);
    drawstate.pen_color = col;
	    
    gfx_rect(x-drawstate.camera_x, y-drawstate.camera_y, x2-drawstate.camera_x, y2-drawstate.camera_y, col);
    return 0;
}

int _lua_rectfill(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);
    int16_t x2 = luaL_checkinteger(L, 3);
    int16_t y2 = luaL_checkinteger(L, 4);
    int col = luaL_optinteger(L, 5, drawstate.pen_color);
    drawstate.pen_color = col;

    int16_t ax=x-drawstate.camera_x, ay=y-drawstate.camera_y, bx=x2-drawstate.camera_x, by=y2-drawstate.camera_y, tmp; if(ax>bx){tmp=ax;ax=bx;bx=tmp;} if(ay>by){tmp=ay;ay=by;by=tmp;} gfx_rectfill(ax, ay, bx, by, col);
    return 0;
}

int _lua_circ(lua_State* L) {
    int x = luaL_checkinteger(L, 1);
    int y = luaL_checkinteger(L, 2);
    int r = luaL_optinteger(L, 3, 4);
    int col = luaL_optinteger(L, 4, drawstate.pen_color);
    drawstate.pen_color = col;

    gfx_circle(x-drawstate.camera_x, y-drawstate.camera_y, r+1, col);
    return 0;
}

int _lua_oval(lua_State* L) {
    int x0 = luaL_checkinteger(L, 1);
    int y0 = luaL_checkinteger(L, 2);
    int x1 = luaL_checkinteger(L, 3);
    int y1 = luaL_checkinteger(L, 4);
    int col = luaL_optinteger(L, 5, drawstate.pen_color);
    drawstate.pen_color = col;

    gfx_oval(x0-drawstate.camera_x, y0-drawstate.camera_y, x1-drawstate.camera_x, y1-drawstate.camera_y, col);
    return 0;
}
int _lua_ovalfill(lua_State* L) {
    int x0 = luaL_checkinteger(L, 1);
    int y0 = luaL_checkinteger(L, 2);
    int x1 = luaL_checkinteger(L, 3);
    int y1 = luaL_checkinteger(L, 4);
    int col = luaL_optinteger(L, 5, drawstate.pen_color);
    drawstate.pen_color = col;

    gfx_ovalfill(x0-drawstate.camera_x, y0-drawstate.camera_y, x1-drawstate.camera_x, y1-drawstate.camera_y, col);
    return 0;
}

int _lua_circfill(lua_State* L) {
    int x = luaL_checkinteger(L, 1);
    int y = luaL_checkinteger(L, 2);
    int r = luaL_optinteger(L, 3, 4);
    int col = luaL_optinteger(L, 4, drawstate.pen_color);
    drawstate.pen_color = col;

    gfx_circlefill(x-drawstate.camera_x, y-drawstate.camera_y, r, col);
    return 0;
}

int _lua_map(lua_State* L) {
    uint8_t argcount = lua_gettop(L);
    if (argcount == 0) {
        return 0;
    }
    int mapX = luaL_checkinteger(L, 1);
    int mapY = luaL_checkinteger(L, 2);
    int screenX = luaL_checkinteger(L, 3);
    int screenY = luaL_checkinteger(L, 4);
    int cellW = luaL_checkinteger(L, 5);
    int cellH = luaL_checkinteger(L, 6);
    uint32_t layerFlags = luaL_optinteger(L, 7, 0x0);

    cellW = MIN(cellW, 63);
    cellH = MIN(cellH, 63);
    map(mapX, mapY, screenX, screenY, cellW, cellH, layerFlags);
    return 0;
}

uint8_t btn(lua_State* L, uint8_t* _buttons) {
    uint8_t argcount = lua_gettop(L);
    if (argcount == 0) {
	uint8_t bitfield = 0;
	for(uint8_t i=0; i<6; i++) {
	    bitfield |= ((_buttons[i]) << i);
	}
    	return bitfield;
    } else if (argcount == 2) { int i2 = luaL_checkinteger(L, 1); int pl = luaL_checkinteger(L, 2); return (pl == 0 && i2 >= 0 && i2 < 6) ? _buttons[i2] : 0; } else if (argcount == 1) {
    	int idx = luaL_optinteger(L, 1, -1);
	if(idx==-1) return 0;
    	return _buttons[idx];
    } else {
	printf("Unsupported btn/btnp with 2 args\n");
    	return 0;
    }
}
int _lua_btnp(lua_State* L) {
    uint8_t argcount = lua_gettop(L);
    if (argcount == 0) {
        lua_pushinteger(L, btn(L, buttons_frame));
        return 1;
    }
    lua_pushboolean(L, btn(L, buttons_frame));
    return 1;
}
int _lua_btn(lua_State* L) {
    if (lua_gettop(L) == 0) { lua_pushinteger(L, btn(L, buttons)); return 1; } lua_pushboolean(L, btn(L, buttons));
    // printf("Button state for %d is %d\n", idx, buttons[idx]);
    return 1;
}

int _lua_srand(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    srand(x);
    return 0;
}
int _lua_rnd(lua_State* L) {
    if(lua_istable(L, 1)) {
        lua_len(L, 1);  // table len in top of stack
        uint32_t len = luaL_checkinteger(L, 2);
        uint32_t choice = (rand() % len) + 1;
        lua_pushinteger(L, choice);
        lua_gettable(L, 1);
	    return 1;
    }
    float limit = luaL_optnumber(L, 1, 1.0f);
    float x = (float)rand()/(float)(RAND_MAX/limit);
    lua_pushnumber(L, x);
    return 1;
}

inline uint8_t _sget(int16_t x, int16_t y) {
    if (x < 0 || x > 127 || y < 0 || y > 127)
        return 0;
    return spritesheet.sprite_data[y*128+x];
}
int _lua_sset(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);
    int16_t c = luaL_optinteger(L, 3, drawstate.pen_color);
	if(x>=0 && x<128 && y>=0 && y<128) {
		spritesheet.sprite_data[y*128+x] = c;
	}
    return 0;
}
int _lua_sget(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);

    lua_pushinteger(L, _sget(x, y));
    return 1;
}

int _lua_fget(lua_State* L) {
    uint8_t n = luaL_checkinteger(L, 1);
    uint8_t bitfield = luaL_optinteger(L, 2, 0xFF);

    uint8_t p = spritesheet.flags[n];
    if (bitfield == 0xFF) {
        lua_pushinteger(L, p);
    } else {
        bool result = ((1 << bitfield) & p) > 0;
        lua_pushboolean(L, result);
    }
    return 1;
}

int _lua_mset(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);
    uint8_t n = luaL_checkinteger(L, 3);
    map_data[x+y*128] = n;
    return 0;
}

int _lua_mget(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);
    if (x<0 || y<0 || x>127 || y>63) {
    	lua_pushinteger(L, 0);
    	return 1;
    }
    uint16_t p = map_data[y*128+x];
    lua_pushinteger(L, p);
    return 1;
}

int _lua_pget(lua_State* L) {
    uint16_t x = luaL_checkinteger(L, 1);
    uint16_t y = luaL_checkinteger(L, 2);
    uint16_t p;
    if (x>127 || y>127) {
        p = 0;
    } else {
        p = get_pixel(x, y);
    }
    lua_pushinteger(L, p);
    return 1;
}

inline void _pset(int16_t x, int16_t y, int16_t idx) {
    drawstate.pen_color = idx;
    if(drawstate.transparent[idx] == 1)
        return;
    int16_t tx = x-drawstate.camera_x;
    int16_t ty = y-drawstate.camera_y;
    if (tx < 0 || tx >= SCREEN_WIDTH || ty < 0 || ty  >= SCREEN_HEIGHT) return;
    put_pixel(tx, ty, idx);
}

int _lua_pset(lua_State* L) {
    int16_t x = luaL_checkinteger(L, 1);
    int16_t y = luaL_checkinteger(L, 2);
    uint8_t idx = luaL_optinteger(L, 3, drawstate.pen_color);
    _pset(x, y, idx);
    return 0;
}

int _lua_time(lua_State* L) {
    float delta = (float)(now() - bootup_time)/1000.0f;
    lua_pushnumber(L, delta);
    return 1;
}

int _lua_dget(lua_State* L) {
    const uint8_t idx = luaL_checkinteger(L, 1);
    lua_pushinteger(L, cartdata[idx]);
    return 1;
}

static bool cartdata_dirty = false; int _lua_dset(lua_State* L) {
    const uint8_t idx = luaL_checkinteger(L, 1);
    const uint32_t val = luaL_checkinteger(L, 2);
    cartdata[idx] = val; cartdata_dirty = true;
    return 0;
}


int _lua_printh(lua_State* L) {
    const char* val = luaL_checkstring(L, 1);
    printf("> %s\n", val);
    fflush(stdout);
    return 0;
}


int _lua_stat(lua_State* L) {
    uint8_t n = luaL_checkinteger(L, 1);
    if (n >=16 && n<=26) // 16..26 == 46..56
        n += 30;
    switch(n) {
        case 49: // 19 also -- sfx id
            if (channels[3].sfx == NULL) {
                lua_pushinteger(L, -1);
            } else {
                lua_pushinteger(L, channels[3].sfx_id);
            }
            break;
        case 53: // 23 also -- note number
            if (channels[3].sfx == NULL) {
                lua_pushinteger(L, -1);
            } else {
                uint16_t note_id = channels[3].offset / (SAMPLES_PER_DURATION * channels[3].sfx->duration);
                lua_pushinteger(L, note_id);
            }
            break;
        case 0: lua_pushinteger(L, lua_gc(L, LUA_GCCOUNT, 0)); break; case 1: case 2: case 30: case 32: case 33: case 34: case 36: lua_pushinteger(L, 0); break; case 4: case 6: case 31: lua_pushstring(L, ""); break; case 7: case 8: case 9: lua_pushinteger(L, 30); break; case 80 ... 85: case 90 ... 95: { time_t tt = time(NULL); struct tm tmv; gmtime_r(&tt, &tmv); int v = 0; switch (n % 10) { case 0: v = tmv.tm_year + 1900; break; case 1: v = tmv.tm_mon + 1; break; case 2: v = tmv.tm_mday; break; case 3: v = tmv.tm_hour; break; case 4: v = tmv.tm_min; break; case 5: v = tmv.tm_sec; break; } lua_pushinteger(L, v); break; }
        case 102: // bbs information: domain if web; 0 for local
            lua_pushinteger(L, 0);
            break;
        default:
            printf("Warn: got stat(%d) which is not implemented\n", n);
            lua_pushinteger(L, 0);
    }
    return 1;
}

int _lua_sfx(lua_State* L) {
    int16_t n       = luaL_optinteger(L, 1, -1);
    int16_t channel = luaL_optinteger(L, 2, -1);
    int16_t offset  = luaL_optinteger(L, 3, 0);
    int16_t length  = luaL_optinteger(L, 4, 31);
    if(channel == -1) {
        for(uint8_t i=0; i<4; i++) {
            if (channels[i].sfx == NULL) {
                // FIXME: still have to ignore music
                channel = i;
                break;
            }
        }
        if (channel == -1) {
            
            channel = 0;
        }
    }

    if(n==-1) { // NULL SFX
        channels[channel].sfx      = NULL;
        channels[channel].sfx_id   = 0;
        channels[channel].offset   = 0;
        channels[channel].phi      = 0;
        return 0;
    }

    // channels[channel].length = 0; // TODO
    channels[channel].offset    = 0; // TODO
    channels[channel].sfx       = &sfx[n];
    channels[channel].sfx_id    = n;
    channels[channel].phi       = 0;

    return 0;
}
int _lua_stub(lua_State* L) {
	// TODO: implement
    return 0;
}

int _lua_camera(lua_State* L) {
    int32_t x = luaL_optinteger(L, 1, 0);
    int32_t y = luaL_optinteger(L, 2, 0);
    int32_t old_x = drawstate.camera_x;
    int32_t old_y = drawstate.camera_y;

    drawstate.camera_x = x;
    drawstate.camera_y = y;

    lua_pushinteger(L, old_x);
    lua_pushinteger(L, old_y);
    return 2;
}

int _lua_clip(lua_State* L) {
    uint8_t old_x = drawstate.clip_x;
    uint8_t old_y = drawstate.clip_y;
    uint8_t old_w = drawstate.clip_w;
    uint8_t old_h = drawstate.clip_h;

    uint8_t argcount = lua_gettop(L);
    if(argcount == 0) {
        drawstate.clip_x = 0;
        drawstate.clip_y = 0;
        drawstate.clip_w = SCREEN_WIDTH;
        drawstate.clip_h = SCREEN_HEIGHT;
    } else {
        uint8_t x = luaL_checkinteger(L, 1);
        uint8_t y = luaL_checkinteger(L, 2);
        uint8_t w = luaL_checkinteger(L, 3);
        uint8_t h = luaL_checkinteger(L, 4);
        bool previous = lua_toboolean(L, 5);

        if (previous == true) {
            drawstate.clip_x += x;
            drawstate.clip_y += y;
        } else {
            drawstate.clip_x = x;
            drawstate.clip_y = y;
        }

        drawstate.clip_w = w;
        drawstate.clip_h = h;
    }

    lua_pushinteger(L, old_x);
    lua_pushinteger(L, old_y);
    lua_pushinteger(L, old_w);
    lua_pushinteger(L, old_h);
    return 4;
}

int _lua_color(lua_State* L) {
    uint8_t c = luaL_optinteger(L, 1, 6);
    uint8_t old_color = drawstate.pen_color;
    drawstate.pen_color = c;
    lua_pushinteger(L, old_color);
    return 1;
}

static void mem_wr(uint32_t a, uint8_t v);
int _lua_poke(lua_State* L) {
    uint8_t argcount = lua_gettop(L);
    uint16_t addr = luaL_checkinteger(L, 1);
    for(uint8_t arg=0; arg<argcount-1; arg++){
	uint8_t value = luaL_checkinteger(L, 2+arg);
	// printf("Writing %d to %d\n", value, addr+arg);
	mem_wr(addr+arg, value);
    }
    return 0;
}

int _lua_flip(lua_State* L) {
    flip();
    return 0;
}

int _lua_fillp(lua_State* L) {
    if (lua_gettop(L) == 0) { fill_pat = 0; fill_trans = false; return 0; }
    uint32_t fb = (uint32_t)luaL_checknumber(L, 1).bits(); fill_pat = (uint16_t)((fb >> 16) & 0xffff); fill_trans = (fb & 0x1000) != 0;
    return 0;
}
int _lua_cursor(lua_State* L) {
    const int16_t old_cursor_x = drawstate.cursor_x;
    const int16_t old_cursor_y = drawstate.cursor_y;
    const int16_t old_cursor_c = drawstate.pen_color;

	const int16_t x = luaL_optinteger(L, 1, 0);
    const int16_t y = luaL_optinteger(L, 2, 0);
    const int16_t paletteIdx = luaL_optinteger(L, 3, drawstate.pen_color);

	drawstate.cursor_x = x; print_cx = x; print_cy = y;
	drawstate.cursor_y = y;
	drawstate.pen_color = paletteIdx;

    lua_pushnumber(L, old_cursor_x);
    lua_pushnumber(L, old_cursor_y);
    lua_pushnumber(L, old_cursor_c);

    return 3;
}
int _lua_reload(lua_State* L) {
    uint8_t argcount = lua_gettop(L);
    // TODO: implement reload
    if (argcount==0) {
        return 0;
    }
    return 0;
}

int _extcmd(lua_State* L) {
    const char* val = luaL_checkstring(L, 1);
    // TODO: implement
    printf("Got extcmd: %s, ignoring\n", val);
    return 0;
}

static uint8_t mem_rd(uint32_t a);
int _lua_poke4(lua_State* L) {
    int c = lua_gettop(L);
    if (c < 2) return 0;
    uint32_t a = (uint16_t)luaL_checkinteger(L, 1);
    for (int i = 0; i < c - 1; i++) {
        uint32_t v = (uint32_t)luaL_checknumber(L, 2 + i).bits();
        for (int b = 0; b < 4; b++) mem_wr(a + i*4 + b, (v >> (8*b)) & 255);
    }
    return 0;
}
int _lua_peek4(lua_State* L) {
    uint32_t a = (uint16_t)luaL_checkinteger(L, 1);
    int n = luaL_optinteger(L, 2, 1); if (n < 0) n = 0; if (n > 256) n = 256;
    luaL_checkstack(L, n, "peek4");
    for (int i = 0; i < n; i++) {
        uint32_t v = 0;
        for (int b = 0; b < 4; b++) v |= (uint32_t)mem_rd(a + i*4 + b) << (8*b);
        lua_pushnumber(L, z8::fix32::frombits((int32_t)v));
    }
    return n;
}
inline void _fast_render(Spritesheet* s, uint16_t sx, uint16_t sy, int16_t x0, int16_t y0) {
    uint16_t val;

    int16_t ymin = MAX(0, -(y0-drawstate.camera_y));
    int16_t xmin = MAX(0, -(x0-drawstate.camera_x));

    int16_t ymax = 8;
    int16_t xmax = 8;

    ymax = MAX(0, MIN(SCREEN_HEIGHT-(int16_t)(y0-drawstate.camera_y), ymax));
    xmax = MAX(0, MIN(SCREEN_WIDTH -(int16_t)(x0-drawstate.camera_x), xmax));

    xmin = MIN(xmin, xmax);
    ymin = MIN(ymin, ymax);

    if(xmin>=xmax) return;

    for (uint16_t y=ymin; y<ymax; y++) {
        int16_t screen_y = y0+y-drawstate.camera_y;

        for (uint16_t x=xmin; x<xmax; x++) {
            uint16_t screen_x = x0+x-drawstate.camera_x;
            // if (screen_x >= SCREEN_WIDTH) break;
            val = s->sprite_data[(sy+y)*128 + x + sx];
            if (drawstate.transparent[val] == 0) {
                put_pixel(screen_x, screen_y, val);
            }
        }
    }
}

void _render(Spritesheet* s, uint16_t sx, uint16_t sy, int16_t x0, int16_t y0, int paletteIdx, bool flip_x, bool flip_y, z8::fix32 width, z8::fix32 height) {
    palidx_t p;
    uint16_t val;

    int16_t ymin = flip_y ? 0 : MAX(0, -(y0-drawstate.camera_y));
    int16_t xmin = MAX(0, -(x0-drawstate.camera_x));

    int16_t ymax = z8::fix32::ceil(8*height);
    int16_t xmax = z8::fix32::ceil(8*width);

//    ymax = MAX(0, MIN((SCREEN_HEIGHT-1)-(int16_t)(y0-drawstate.camera_y+ymax), ymax));
//    xmax = MAX(0, MIN((SCREEN_WIDTH -1)-(int16_t)(x0-drawstate.camera_x+xmax), xmax));

    xmin = MIN(xmin, xmax);
    ymin = MIN(ymin, ymax);

    if(xmin>=xmax) return;

	for (int16_t y=ymin; y<ymax; y++) {
		int16_t screen_y = flip_y ? y0-drawstate.camera_y-y+ymax-1 : y0+y-drawstate.camera_y;
		//if (screen_y < 0) continue;
		if (screen_y >= SCREEN_HEIGHT) { if (flip_y) continue; return; } if (screen_y < 0) continue;
		if (sy >= 128) return; // TODO: these 128 are spritesheet height

		for (int16_t x=xmin; x<xmax; x++) {
			int16_t screen_x;
			if(flip_x) {
				screen_x = x0-drawstate.camera_x-x+xmax-1;
			} else {
				screen_x = x0+x-drawstate.camera_x;
			}

			if (screen_x >= SCREEN_WIDTH) break;
			val = s->sprite_data[(sy+y)*128 + x + sx];
			if (drawstate.transparent[val] != 0) {
				continue;
			}

			if (paletteIdx != -1) {
				p = paletteIdx;
			} else {
				p = val;
			}

			put_pixel(screen_x, screen_y, p);

		}
	}
}

inline void render_many(Spritesheet* s, uint16_t n, int16_t x0, int16_t y0, int paletteIdx, bool flip_x, bool flip_y, z8::fix32 width, z8::fix32 height) {
    const uint8_t sprite_count = 16;
    const uint8_t xIndex = n % sprite_count;
    const uint8_t yIndex = n / sprite_count;
    _render(s, xIndex*8, yIndex*8, x0, y0, paletteIdx, flip_x, flip_y, width, height);
}

inline void render(Spritesheet* s, uint16_t n, uint16_t x0, uint16_t y0, int paletteIdx, bool flip_x, bool flip_y) {
    const uint8_t sprite_count = 16;
    const uint8_t xIndex = n % sprite_count;
    const uint8_t yIndex = n / sprite_count;
    _render(s, xIndex*8, yIndex*8, x0, y0, paletteIdx, flip_x, flip_y, 1, 1);
}

void render_stretched(Spritesheet* s, uint16_t sx, uint16_t sy, uint16_t sw, uint16_t sh, uint16_t dx, uint16_t dy,
		      uint16_t dw, uint16_t dh) {

    if(dw == sw && dh == sh) return _render(s, sx, sy, dx, dy, -1, sspr_fx, sspr_fy, z8::fix32(dw)/8, z8::fix32(dh)/8);
    if(dx >= SCREEN_WIDTH) return;
    if(dy >= SCREEN_HEIGHT) return;

    // TODO: this does not clip or flip
    uint32_t ratio_x = (sw << 16)/ dw;
    uint32_t ratio_y = (sh << 16)/ dh;
    for (uint16_t y=0; y<dh; y++) {
        int16_t screen_y = dy+y-drawstate.camera_y;
        if (screen_y < 0) continue;
        if (screen_y >= SCREEN_HEIGHT) return;
        uint16_t yoff = ((((sspr_fy ? dh-1-y : y)*ratio_y)>>16)+sy)*128;

        for (uint16_t x=0; x<dw; x++) {
	    //if(dx+x-drawstate.camera_x < 0) continue;
	    //if(dx+x-drawstate.camera_x >= SCREEN_WIDTH) continue;
            uint8_t val = s->sprite_data[(yoff + (((sspr_fx ? dw-1-x : x)*ratio_x) >> 16)+sx)] % 15; // FIXME mod15 is alternate palette..
            if (drawstate.transparent[val] == 0){
                put_pixel(dx+x-drawstate.camera_x, screen_y, val);
            }
        }
    }
}


static uint8_t *xmem_hi = 0, *xmem_sfx = 0; static void xmem_init(void) { if (!xmem_hi) xmem_hi = (uint8_t*)calloc(0x8000, 1); if (!xmem_sfx) xmem_sfx = (uint8_t*)calloc(0x1200, 1); } static uint8_t mem_rd(uint32_t a) { a &= 0xffff; if (a < 0x2000) return (spritesheet.sprite_data[a*2] & 15) | ((spritesheet.sprite_data[a*2+1] & 15) << 4); if (a < 0x3000) return map_data[a-0x2000]; if (a < 0x3100) return spritesheet.flags[a-0x3000]; if (a >= 0x4300 && a < 0x5dff) return ram[a-0x4300]; if (a >= 0x6000 && a < 0x8000) return frontbuffer[a-0x6000]; if (a >= 0x3100 && a < 0x4300) return xmem_sfx ? xmem_sfx[a-0x3100] : 0; if (a >= 0x8000) return xmem_hi ? xmem_hi[a-0x8000] : 0; return 0; }
static void mem_wr(uint32_t a, uint8_t v) { a &= 0xffff; if (a < 0x2000) { spritesheet.sprite_data[a*2] = v & 15; spritesheet.sprite_data[a*2+1] = v >> 4; } else if (a < 0x3000) map_data[a-0x2000] = v; else if (a < 0x3100) spritesheet.flags[a-0x3000] = v; else if (a >= 0x4300 && a < 0x5dff) ram[a-0x4300] = v; else if (a >= 0x6000 && a < 0x8000) frontbuffer[a-0x6000] = v; else if (a >= 0x3100 && a < 0x4300) { xmem_init(); if (xmem_sfx) xmem_sfx[a-0x3100] = v; } else if (a >= 0x8000) { xmem_init(); if (xmem_hi) xmem_hi[a-0x8000] = v; } }
int _lua_peek(lua_State* L) { uint32_t a = luaL_checkinteger(L, 1); int n = luaL_optinteger(L, 2, 1); if (n < 0) n = 0; if (n > 1024) n = 1024; luaL_checkstack(L, n, "peek"); for (int i = 0; i < n; i++) lua_pushinteger(L, mem_rd(a + i)); return n; }
int _lua_peek2(lua_State* L) { uint32_t a = luaL_checkinteger(L, 1); lua_pushinteger(L, (int16_t)(mem_rd(a) | (mem_rd(a + 1) << 8))); return 1; }
int _lua_poke2(lua_State* L) { int c = lua_gettop(L); uint32_t a = luaL_checkinteger(L, 1); for (int i = 0; i < c - 1; i++) { int v = luaL_checkinteger(L, 2 + i); mem_wr(a + i*2, v & 255); mem_wr(a + i*2 + 1, (v >> 8) & 255); } return 0; }
int _lua_memcpy(lua_State* L) { uint32_t d = luaL_checkinteger(L, 1); uint32_t s = luaL_checkinteger(L, 2); int n = luaL_checkinteger(L, 3); if (d < s) { for (int i = 0; i < n; i++) mem_wr(d + i, mem_rd(s + i)); } else { for (int i = n - 1; i >= 0; i--) mem_wr(d + i, mem_rd(s + i)); } return 0; }
int _lua_memset(lua_State* L) { uint32_t d = luaL_checkinteger(L, 1); int v = luaL_checkinteger(L, 2); int n = luaL_checkinteger(L, 3); for (int i = 0; i < n; i++) mem_wr(d + i, v & 255); return 0; }
int _lua_fset(lua_State* L) { int n = luaL_checkinteger(L, 1) & 255; if (lua_gettop(L) < 3) { spritesheet.flags[n] = luaL_checkinteger(L, 2); } else { int f = luaL_checkinteger(L, 2) & 7; if (lua_toboolean(L, 3)) spritesheet.flags[n] |= (1 << f); else spritesheet.flags[n] &= ~(1 << f); } return 0; }
static char cartdata_ns_key[16]; static bool nvs_ready = false; static uint32_t cartdata_last_ms = 0;
static void cartdata_nvs_init() { if (nvs_ready) return; esp_err_t e = nvs_flash_init(); if (e == ESP_ERR_NVS_NO_FREE_PAGES || e == ESP_ERR_NVS_NEW_VERSION_FOUND) { nvs_flash_erase(); nvs_flash_init(); } nvs_ready = true; }
int _lua_cartdata(lua_State* L) { const char* name = luaL_checkstring(L, 1); uint32_t h = 2166136261u; for (const char* p = name; *p; p++) { h = (h ^ (uint8_t)*p) * 16777619u; } snprintf(cartdata_ns_key, sizeof(cartdata_ns_key), "cd%08x", (unsigned)h); cartdata_nvs_init(); nvs_handle_t nh; if (nvs_open("picodata", NVS_READONLY, &nh) == ESP_OK) { size_t len = sizeof(cartdata); nvs_get_blob(nh, cartdata_ns_key, cartdata, &len); nvs_close(nh); } cartdata_dirty = false; return 0; }
void cartdata_flush(bool force) { if (!cartdata_dirty || !cartdata_ns_key[0]) return; uint32_t t = (uint32_t)now(); if (!force && t - cartdata_last_ms < 3000) return; cartdata_last_ms = t; nvs_handle_t nh; if (nvs_open("picodata", NVS_READWRITE, &nh) == ESP_OK) { nvs_set_blob(nh, cartdata_ns_key, cartdata, sizeof(cartdata)); nvs_commit(nh); nvs_close(nh); } cartdata_dirty = false; }
int _lua_tline(lua_State* L) { int x0 = luaL_checkinteger(L, 1), y0 = luaL_checkinteger(L, 2), x1 = luaL_checkinteger(L, 3), y1 = luaL_checkinteger(L, 4); float mx = luaL_checknumber(L, 5).bits() / 65536.0f, my = luaL_checknumber(L, 6).bits() / 65536.0f; float mdx = lua_isnone(L, 7) ? 0.125f : luaL_checknumber(L, 7).bits() / 65536.0f; float mdy = lua_isnone(L, 8) ? 0.0f : luaL_checknumber(L, 8).bits() / 65536.0f; int n = abs(x1 - x0) > abs(y1 - y0) ? abs(x1 - x0) : abs(y1 - y0); for (int i = 0; i <= n; i++) { int sx = n ? x0 + (x1 - x0) * i / n : x0; int sy = n ? y0 + (y1 - y0) * i / n : y0; int tx = (int)floorf(mx), ty = (int)floorf(my); if (tx >= 0 && tx < 128 && ty >= 0 && ty < 32) { int tile = map_data[tx + ty * 128]; int px = (int)((mx - tx) * 8) & 7, py = (int)((my - ty) * 8) & 7; uint8_t val = spritesheet.sprite_data[((tile & 15) * 8 + px) + ((tile >> 4) * 8 + py) * 128] & 15; if (drawstate.transparent[val] == 0) guarded_put_pixel(sx - drawstate.camera_x, sy - drawstate.camera_y, val); } mx += mdx; my += mdy; } return 0; }
void cartParser(const GameCart* parsingCart); static const GameCart* current_cart = 0; static uint8_t reload_snap[0x3100]; int _lua_reload2(lua_State* L) { if (!current_cart) return 0; if (lua_gettop(L) < 3) { cartParser(current_cart); return 0; } uint32_t dest = (uint16_t)luaL_checkinteger(L, 1), src = (uint16_t)luaL_checkinteger(L, 2), len = (uint16_t)luaL_checkinteger(L, 3); if (dest >= 0x3100 || src >= 0x3100) return 0; if (len > 0x3100 - dest) len = 0x3100 - dest; if (len > 0x3100 - src) len = 0x3100 - src; for (uint32_t a = 0; a < 0x3100; a++) reload_snap[a] = mem_rd(a); cartParser(current_cart); uint8_t* tmp = (uint8_t*)malloc(len); if (!tmp) return 0; for (uint32_t i = 0; i < len; i++) tmp[i] = mem_rd(src + i); for (uint32_t a = 0; a < 0x3100; a++) mem_wr(a, reload_snap[a]); for (uint32_t i = 0; i < len; i++) mem_wr(dest + i, tmp[i]); free(tmp); return 0; }

void sfx_raw_set(const uint8_t* line, int n) { if (n < 0 || n > 63) return; uint32_t base = 0x3200 + n * 68; auto hx = [](uint8_t c) -> uint32_t { return c <= '9' ? (uint32_t)(c - '0') : (uint32_t)((c | 32) - 'a' + 10); }; mem_wr(base + 64, (hx(line[0]) << 4) | hx(line[1])); mem_wr(base + 65, (hx(line[2]) << 4) | hx(line[3])); mem_wr(base + 66, (hx(line[4]) << 4) | hx(line[5])); mem_wr(base + 67, (hx(line[6]) << 4) | hx(line[7])); for (int i = 0; i < 32; i++) { const uint8_t* q = line + 8 + i * 5; uint32_t pitch = (hx(q[0]) << 4) | hx(q[1]); uint32_t w = hx(q[2]), v = hx(q[3]), e = hx(q[4]); uint32_t word = (pitch & 63) | ((w & 7) << 6) | ((v & 7) << 9) | ((e & 7) << 12) | (((w >> 3) & 1) << 15); mem_wr(base + i * 2, word & 255); mem_wr(base + i * 2 + 1, word >> 8); } }
