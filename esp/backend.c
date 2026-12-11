#include "freertos/queue.h"
//#include "st7789.c"
#include "ili9340.c"
#include "esp_attr.h"
#include "data.h"
#include "engine.c"
#include "esp_timer.h"
#include <time.h>


static uint8_t backbuffer[CONFIG_WIDTH*CONFIG_HEIGHT*2];
static QueueHandle_t q;
uint8_t FLAG = 1;
uint32_t bytesTX = 0;
// static uint16_t backbuffer[SCREEN_WIDTH*SCREEN_HEIGHT];

uint8_t buttons_prev[6] =  {0, 0, 0, 0, 0, 0};
// Start / Select are not PICO-8 buttons; exposed as "pressed this frame" flags
bool btn_start_frame = false;
bool btn_select_frame = false;
static uint8_t start_prev = 0, select_prev = 0;

//static inline void put_pixel(uint8_t x, uint8_t y, const uint8_t* p);
void put_buffer();

void video_close(){
}

void gfx_flip() {
    // memcpy(backbuffer, frontbuffer, sizeof(frontbuffer));
    // Flip endianness
    // put_buffer();

    for(uint8_t y=0; y<SCREEN_HEIGHT; y++)
        for(uint8_t x=0; x<SCREEN_WIDTH; x++) {
            palidx_t p = get_pixel(x, y);
            color_t c = palette[p];
            backbuffer[y*SCREEN_WIDTH*2+x*2  ] = (c >> 8);
            backbuffer[y*SCREEN_WIDTH*2+x*2+1] = c & 0xFF;
        }
    xQueueSendToBack(q, (void*)&FLAG, (TickType_t) 0);
}

void delay(uint16_t ms) {
    TickType_t ticks = ms / portTICK_PERIOD_MS;
    vTaskDelay(ticks ? ticks : 1);
}

bool init_platform() {
    /*
    esp_bluedroid_disable();
    esp_bluedroid_deinit();
    esp_bt_controller_disable();
    esp_bt_controller_deinit();
    */
    return true;
}
bool init_audio() {
    // audio disabled
    return true;
}

void draw_hud() { lcd_lock(); set_window(&dev); lcd_unlock(); return;
    lcd_lock();
    set_window_hud(&dev, SCREEN_WIDTH, HUD_HEIGHT);
    send_buffer(&dev, hud_buffer, sizeof(hud_buffer));
    set_window(&dev);
    lcd_unlock();
}

bool init_video() {
    spi_master_init(&dev, (gpio_num_t)CONFIG_MOSI_GPIO, (gpio_num_t)CONFIG_SCLK_GPIO, (gpio_num_t)CONFIG_CS_GPIO, (gpio_num_t)CONFIG_DC_GPIO, (gpio_num_t)CONFIG_RESET_GPIO, (gpio_num_t)CONFIG_BL_GPIO);
    lcdInit(&dev, 0x7735, CONFIG_WIDTH, CONFIG_HEIGHT, 0, 0);

    gpio_config_t c = {
        .pin_bit_mask = (1ULL << CONFIG_GPIO_LEFT) | (1ULL << CONFIG_GPIO_RIGHT) | (1ULL << CONFIG_GPIO_A) | (1ULL << CONFIG_GPIO_B) | (1ULL << CONFIG_GPIO_UP) | (1ULL << CONFIG_GPIO_DOWN) | (1ULL << CONFIG_GPIO_START) | (1ULL << CONFIG_GPIO_SELECT),
        .mode = GPIO_MODE_INPUT,
        .pull_up_en = GPIO_PULLUP_ENABLE,
        .pull_down_en = GPIO_PULLDOWN_DISABLE,
        .intr_type = GPIO_INTR_DISABLE,
    };
    gpio_config(&c);

    return true;
}

bool handle_input() {
    // buttons connect the pin to GND (internal pull-up), so pressed = 0
    int up = !gpio_get_level((gpio_num_t)CONFIG_GPIO_UP);
    int down = !gpio_get_level((gpio_num_t)CONFIG_GPIO_DOWN);
    int left = !gpio_get_level((gpio_num_t)CONFIG_GPIO_LEFT);
    int right = !gpio_get_level((gpio_num_t)CONFIG_GPIO_RIGHT);
    int a = !gpio_get_level((gpio_num_t)CONFIG_GPIO_A);
    int b = !gpio_get_level((gpio_num_t)CONFIG_GPIO_B);
    int start = !gpio_get_level((gpio_num_t)CONFIG_GPIO_START);
    int select = !gpio_get_level((gpio_num_t)CONFIG_GPIO_SELECT);
    btn_start_frame = start && !start_prev;
    btn_select_frame = select && !select_prev;
    start_prev = start;
    select_prev = select;
    // printf("left %d, right %d, a %d\n", left, right, a);

    buttons_prev[0] = buttons[0];
    buttons_prev[1] = buttons[1];
    buttons_prev[2] = buttons[2];
    buttons_prev[3] = buttons[3];
    buttons_prev[4] = buttons[4];
    buttons_prev[5] = buttons[5];

    buttons[BTN_IDX_LEFT] = left == 1;
    buttons[BTN_IDX_RIGHT] = right == 1;
    buttons[BTN_IDX_UP] = up == 1;
    buttons[BTN_IDX_DOWN] = down == 1;
    buttons[BTN_IDX_A] = a == 1;
    buttons[BTN_IDX_B] = b == 1;

    buttons_frame[0] = (buttons[0] == 1) && (buttons_prev[0] == 0);
    buttons_frame[1] = (buttons[1] == 1) && (buttons_prev[1] == 0);
    buttons_frame[2] = (buttons[2] == 1) && (buttons_prev[2] == 0);
    buttons_frame[3] = (buttons[3] == 1) && (buttons_prev[3] == 0);
    buttons_frame[4] = (buttons[4] == 1) && (buttons_prev[4] == 0);
    buttons_frame[5] = (buttons[5] == 1) && (buttons_prev[5] == 0);

    // TODO
    return false;
}

uint32_t now(){
    return (esp_timer_get_time()/1000) & 0xFFFFFFFF;
    //return (esp_timer_get_time()) & 0xFFFFFFFF;
}

void put_buffer(void *pvParameters)
{
    uint8_t buf[1];
    while (true) {
        xQueueReceive(q, &buf, portMAX_DELAY);

        // uint64_t frame_start_time = now();

        send_buffer(&dev, backbuffer, sizeof(backbuffer));

        // uint64_t frame_end_time = now();
        // int delta = (frame_end_time - frame_start_time);

        //printf("Copying to SPI took: %d\n", delta);
    }
}

uint8_t current_hour() {
    // 0-24h
    time_t rawtime;
    struct tm* timeinfo;

    time(&rawtime);
    timeinfo = localtime ( &rawtime );
    return timeinfo->tm_hour;
}
uint8_t current_minute() {
    // 0-60m
    time_t rawtime;
    struct tm* timeinfo;

    time(&rawtime);
    timeinfo = localtime ( &rawtime );
    return timeinfo->tm_min;
}
uint8_t wifi_strength() {
    return 0;
}
uint8_t battery_left() {
    // arbitrary 0-3 scale
    // 0 = almost empty, 3 = full
    return 3;
}

void lcd_draw_fps(TFT_t* dev, int fps); void draw_fps(int fps) { lcd_draw_fps(&dev, fps); }
