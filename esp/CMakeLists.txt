set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(srcs "hello_world_main.cpp" "../src/generated/static_game_data.h")
idf_component_register(SRCS ${srcs}
        INCLUDE_DIRS "lua" ".." "../src"
        REQUIRES esp_timer esp_driver_gpio esp_driver_spi esp_hw_support esp_system freertos log nvs_flash)

add_subdirectory(lua)
target_link_libraries(${COMPONENT_LIB} PUBLIC my_lua_lib)
target_compile_options(my_lua_lib PRIVATE -Wno-error -Wno-implicit-fallthrough)
target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-error)
