# Pico-8 for ESP32

A PICO-8 player for the ESP32-S3, running on a small handheld with a 1.8" ST7735 screen (160x128, landscape) and 8 buttons.

Based on [PicoPico](https://github.com/DavidVentura/PicoPico) by David Ventura, with ESP32-S3 specific changes and many added PICO-8 API functions.

## Hardware

- ESP32-S3 N16R8 (16 MB flash, 8 MB octal PSRAM)
- 1.8" ST7735 screen, 160x128
- 8 buttons wired GPIO to GND (internal pull-ups)
- IP5306 charge/boost module and Li-ion battery

### Pinout

| Function | GPIO |
|----------|------|
| Screen CS | 9 |
| Screen RESET | 14 |
| Screen A0/DC | 10 |
| Screen SDA/MOSI | 11 |
| Screen SCK | 12 |
| Up / Down | 38 / 39 |
| Left / Right | 40 / 41 |
| O / X | 47 / 42 |
| Start / Select | 18 / 21 |

Screen VCC and LED go to 3V3. Button pins can be changed in `sdkconfig.defaults` (`CONFIG_GPIO_A`, `CONFIG_GPIO_B`, ...).

## Controls

- **Start:** pause menu (continue / pick another game)
- **Select:** restart the current game

## Status

Working carts: Celeste, Awake, Alpine Alpaca, rockets (~20-30 fps), shootingstar-2, terranova (~60 fps in game), Combat Chopper (~10 fps).

Implemented: most of the PICO-8 drawing, memory, math and string API, `fillp`, `tline`, `reload`/`cstore`, partial `stat()`, and `cartdata` saved to flash (NVS).

Not done or partial: audio (not implemented), `menuitem` (stub), `tline` mask register `0x5f38`, `0x5f2c` screen modes, multi-cart games that use `load()`.

## Build

Requires ESP-IDF v6.1. On Windows, `luac` is built under WSL.

1. Set the target (first time, or after changing `sdkconfig.defaults`, delete `sdkconfig` first):

```
idf.py -DBACKEND=ESP32 set-target esp32s3
```

2. Build:

```
idf.py build
```

3. Flash and open the monitor (change `COMx` to your port):

```
idf.py -p COMx flash monitor
```

## Adding carts

All `.p8` text carts in `carts/` are bundled into the firmware. After adding a cart or editing `stdlib/stdlib.lua`, regenerate the data header, then rebuild:

```
wsl bash -c "python3 scripts/to_c.py --emit-stdlib --luac ./luac carts > src/generated/static_game_data.h"
```

## Credits

- [PicoPico](https://github.com/DavidVentura/PicoPico) by David Ventura
- PICO-8 is made by Lexaloffle. Carts remain the property of their authors.

## License

See `LICENSE` (inherited from PicoPico; check its terms before redistributing).
