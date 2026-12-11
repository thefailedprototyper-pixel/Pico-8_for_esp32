#include "lua/fix32.h"
#include "lua/lua.h"
#include <stdbool.h>
#include "engine.c"
#if defined(SDL_BACKEND)
#include "sdl_backend.c"
#elif defined(PICO_BACKEND)
#include "pico_backend.c"
#elif defined(RAWDRAW_BACKEND)
#include "rawdraw_backend.c"
#elif defined(TEST_BACKEND)
#include "test_backend.c"
#elif defined(ESP_BACKEND)
//#include "esp/backend.c"
#elif defined(__3DS__)
#include "3ds_backend.cpp"
#endif


int16_t drawMenu() {
    int8_t highlighted = 0;
    uint8_t cartCount = sizeof(carts)/sizeof(GameCart);
    uint8_t cartsToShow = 3;
    bool changed = true;
    uint8_t first, last = 0;
    delay(10);
    while(!wants_to_quit) {

        if (buttons_frame[BTN_IDX_DOWN]) {
            highlighted = (highlighted + 1) % cartCount;
            changed = true;
        }

        if (buttons_frame[BTN_IDX_UP]) {
             highlighted = highlighted == 0 ? cartCount - 1 : highlighted - 1;
             changed = true;
        }

        if(changed) {
            if (carts[highlighted].label_len) {
                memcpy(&label.sprite_data, carts[highlighted].label, carts[highlighted].label_len);
            } else {
                memset(&label.sprite_data, 0x1f, sizeof(label.sprite_data));
            }
            gfx_cls(original_palette[0]);
            drawHud();
            //render_stretched(&label, 0, 0, 128, 128, 32, 0, 64, 64);
            render_stretched(&label, 0, 0, 127, 127, 16, 0, 96, 96);
            //_render(&label, 0, 0, 0, 0, -1, false, false, 128, 128);
            first = MAX(0, highlighted - cartsToShow/2);
            last = MIN(cartsToShow, cartCount);
            for(uint8_t i=0; i<last; i++) {
                uint8_t idx = i+first;
                if (idx >= cartCount) break;
                _print(carts[idx].name, carts[idx].name_len, 10, 100+i*7, highlighted == idx ? 9 : 7);
            }
            changed = false;
        }

        if (buttons[4] || buttons[5]) {
            return highlighted;
        }

		flip();
    }
    return -1;
}

#ifdef ESP_BACKEND
// Pause menu (Start button): 0 = continue, 1 = pick another game
static int pauseMenu() {
    static palidx_t saved_fb[sizeof(frontbuffer)];
    DrawState saved_state = drawstate;
    uint8_t saved_pal[sizeof(pal_map)]; static color_t saved_screen_pal[sizeof(palette)/sizeof(palette[0])]; memcpy(saved_screen_pal, palette, sizeof(palette)); for (int i = 0; i < 16; i++) palette[i] = original_palette[i];
    memcpy(saved_fb, frontbuffer, sizeof(frontbuffer));
    memcpy(saved_pal, pal_map, sizeof(pal_map));

    // neutral drawing state so the overlay looks right whatever the game did
    memcpy(pal_map, orig_pal_map, sizeof(pal_map));
    drawstate.clip_x = 0; drawstate.clip_y = 0;
    drawstate.clip_w = SCREEN_WIDTH; drawstate.clip_h = SCREEN_HEIGHT;
    drawstate.camera_x = 0; drawstate.camera_y = 0;
    drawstate.bg_color = 0;

    int choice = 0;
    int8_t sel = 0;
    bool changed = true;
    btn_start_frame = false;
    while (!wants_to_quit) {
        if (changed) {
            gfx_rectfill(20, 44, 107, 84, 0);
            gfx_rect(20, 44, 107, 84, 7);
            _print("paused", 6, 52, 49, 7);
            _print("continue", 8, 48, 61, sel == 0 ? 9 : 7);
            _print("pick another game", 17, 30, 71, sel == 1 ? 9 : 7);
            changed = false;
        }
        delay(30);
        flip();
        if (buttons_frame[BTN_IDX_UP] || buttons_frame[BTN_IDX_DOWN]) {
            sel ^= 1;
            changed = true;
        }
        if (btn_start_frame) { choice = 0; break; }
        if (buttons_frame[BTN_IDX_A] || buttons_frame[BTN_IDX_B]) { choice = sel; break; }
    }

    // wait until all buttons are released, so the game doesn't see a held button
    for (int i = 0; i < 100; i++) {
        bool any = false;
        for (int b = 0; b < 6; b++) any = any || buttons[b];
        if (!any) break;
        delay(20);
        flip();
    }

    if (choice == 0) {
        memcpy(frontbuffer, saved_fb, sizeof(frontbuffer));
        memcpy(pal_map, saved_pal, sizeof(pal_map)); memcpy(palette, saved_screen_pal, sizeof(palette));
        drawstate = saved_state;
        flip();
    }
    return choice;
}
#endif

int pico8() {
    bootup_time = now();
    if( !init_video() )
    {
        printf( "Failed to initialize video!\n" );
        return 1;
    }
    uint32_t init_done = now();
    printf("initializing video took %dms\n", init_done-bootup_time);

    if( !init_audio() )
    {
        printf( "Failed to initialize audio!\n" );
        return 1;
    }

    engine_init();
    init_done = now();
    printf("initializing engine took %dms\n", init_done-bootup_time);
    bootup_time = now();


    init_done = now();
    printf("initializing took %dms\n", init_done-bootup_time);


    //int16_t game = 0; // FIXME drawMenu();
    int16_t game = drawMenu();
    if (game < 0) {
        video_close();
        return 1;
    }
    gfx_cls(original_palette[0]);
    memset(buttons, 0, sizeof(buttons));
    delay(10);

    bootup_time = now();
    restart_game: printf("Parsing cart %s\n", carts[game].name);
    cartParser(&carts[game]);

    printf("init lua \n");
    bool lua_ok = init_lua(carts[game].code, carts[game].code_len);
    printf("init done \n");
	if ( !lua_ok ) {
		printf( "Failed to initialize LUA!\n" );
		return 1;
		while (!wants_to_quit) {
			flip();
		}
		return 1;
	}
    init_done = now();
    printf("Parsing took %dms\n", init_done-bootup_time);

    // call _init first, in case _update / _draw are defined then
    if (_lua_fn_exists("_init")) _to_lua_call("_init");

    bool call_update = _lua_fn_exists("_update");
    bool call_update60 = _lua_fn_exists("_update60");
    bool call_draw = _lua_fn_exists("_draw");


    if (call_update) {
	fps = 30;
	ms_delay = 1000 / fps;
    } else if (call_update60) {
	fps = 60;
	ms_delay = 1000 / fps;
    } else {
	fps = 30;
	ms_delay = 1000 / fps;
    }
    uint32_t update_start_time;
    uint32_t draw_start_time;

    uint32_t update_end_time;
    uint32_t draw_end_time;

    bool skip_next_render = false; uint32_t dsum = 0, dcnt = 0;
    uint16_t frame_count = 0;
    suspended = false;
    while (!wants_to_quit) {
		if(suspended) {
			delay(50);
			continue;
		}
        update_start_time = now();
        (void)update_start_time;
        (void)update_end_time; // logging is conditional, this makes the unused warning go away
        if (call_update) _to_lua_call("_update");
        if (call_update60) _to_lua_call("_update60");
        update_end_time = now();

        draw_start_time = now();
        if (call_draw && !skip_next_render) _to_lua_call("_draw");
        draw_end_time = now(); if (call_draw && !skip_next_render) { dsum += draw_end_time - draw_start_time; dcnt++; }

        if (draw_end_time - draw_start_time > ms_delay)
            skip_next_render = true;
        else
            skip_next_render = false;

        { int64_t g0 = esp_timer_get_time(); lua_gc(L, LUA_GCSTEP, 0); gc_us += esp_timer_get_time() - g0; } cartdata_flush(false);

        // printf("FE %d, FS %d, UE %d, US %d, DE %d, DS %d\n",frame_end_time, frame_start_time, update_end_time, update_start_time, draw_end_time, draw_start_time);
        // printf("Frame: %03d [U: %d, D: %03d], Remaining: %d\n", frame_end_time - frame_start_time, update_end_time - update_start_time, draw_end_time - draw_start_time, delta);
        frame_count++;
        if ((frame_count % 30) == 0) { static int fps_t0 = 0; int fps_t = (int)now(); if (fps_t0 && fps_t > fps_t0) { int fps_v = 30000 / (fps_t - fps_t0); printf("FPS %d U%d D%d\n", fps_v, (int)(update_end_time - update_start_time), (int)(dcnt ? dsum / dcnt : 0)); draw_fps(fps_v); } fps_t0 = fps_t; dsum = 0; dcnt = 0; } if ((frame_count % 150) == 0) { prof_report(); // ~5s
            drawHud();
            draw_hud();
        }
	flip();
#ifdef ESP_BACKEND
        if (btn_select_frame) { cartdata_flush(true); lua_close(L); memset(buttons, 0, sizeof(buttons)); memcpy(pal_map, orig_pal_map, sizeof(pal_map)); drawstate.clip_x = 0; drawstate.clip_y = 0; drawstate.clip_w = SCREEN_WIDTH; drawstate.clip_h = SCREEN_HEIGHT; drawstate.camera_x = 0; drawstate.camera_y = 0; for (int i = 0; i < 16; i++) palette[i] = original_palette[i]; gfx_cls(original_palette[0]); goto restart_game; } if (btn_start_frame) {
            cartdata_flush(true); if (pauseMenu() == 1) esp_restart(); // reboot straight into the game menu
        }
#endif
    }

    lua_close(L);
    video_close();
    return 0;
}

