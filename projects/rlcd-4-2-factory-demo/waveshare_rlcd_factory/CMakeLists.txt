if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_rlcd_upstream
        URL https://codeload.github.com/waveshareteam/ESP32-S3-RLCD-4.2/tar.gz/53d236e9e34da88e90733a863b818aad2f7ced87
        URL_HASH SHA256=424865905c2607b1e85cef8ecf0286cef7bde5510b02ae28635fdd277c1686b1
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_MakeAvailable(waveshare_rlcd_upstream)
    set(factory "${waveshare_rlcd_upstream_SOURCE_DIR}/examples/factory")
    set(components "${factory}/components")
    set(codec "${components}/ExternLib/codec_board")
    set(sensor "${components}/ExternLib/SensorLib/src")

    file(GLOB_RECURSE ui_sources "${components}/ui_bsp/*.c")
    file(GLOB sensor_sources
        "${sensor}/*.cpp" "${sensor}/touch/*.cpp" "${sensor}/platform/*.cpp"
        "${sensor}/bosch/*.c" "${sensor}/bosch/*.cpp" "${sensor}/bosch/BMM150/*.c" "${sensor}/bosch/common/*.c")
    set(sources
        "${factory}/main/main.cpp"
        "${components}/user_app/user_app.cpp"
        "${components}/app_bsp/lvgl_bsp.cpp"
        "${components}/app_bsp/ble_scan_bsp.c"
        "${components}/app_bsp/esp_wifi_bsp.c"
        "${components}/port_bsp/i2c_bsp.cpp"
        "${components}/port_bsp/display_bsp.cpp"
        "${components}/port_bsp/sdcard_bsp.cpp"
        "${components}/port_bsp/src/multi_button/multi_button.c"
        "${components}/port_bsp/button_bsp.c"
        "${components}/port_bsp/codec_bsp.cpp"
        "${components}/port_bsp/i2c_equipment.cpp"
        "${components}/port_bsp/adc_bsp.cpp"
        "${codec}/cfg_parse.c"
        "${codec}/codec_board.c"
        "${codec}/codec_init.c"
        "${codec}/dummy_codec.c"
        "${codec}/lcd_init.c"
        "${codec}/drv/tca9554.c"
        ${ui_sources}
        ${sensor_sources})
    set(private_includes
        "${factory}/main"
        "${components}/user_app"
        "${components}/app_bsp"
        "${components}/port_bsp"
        "${components}/port_bsp/src/multi_button"
        "${components}/ui_bsp/custom"
        "${components}/ui_bsp/generated"
        "${components}/ui_bsp/generated/guider_customer_fonts"
        "${codec}/include" "${codec}/drv"
        "${sensor}" "${sensor}/REG" "${sensor}/touch" "${sensor}/platform"
        "${sensor}/bosch" "${sensor}/bosch/firmware" "${sensor}/bosch/BMM150" "${sensor}/bosch/common")
    set_source_files_properties("${factory}/main/main.cpp"
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_rlcd_factory_main")
endif()

idf_component_register(
    SRCS ${sources}
    PRIV_INCLUDE_DIRS ${private_includes}
    PRIV_REQUIRES eh_agent driver esp_driver_gpio esp_driver_i2c esp_driver_i2s esp_driver_spi
                  esp_driver_sdmmc esp_adc esp_lcd esp_timer fatfs sdmmc bt
                  lvgl__lvgl espressif__esp_codec_dev)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_definitions(${COMPONENT_LIB} PRIVATE LV_LVGL_H_INCLUDE_SIMPLE CONFIG_SENSORLIB_ESP_IDF_NEW_API=1)
    target_add_binary_data(${COMPONENT_LIB} "${codec}/board_cfg.txt" TEXT)
    target_add_binary_data(${COMPONENT_LIB} "${components}/port_bsp/pcm/canon.pcm" BINARY)
endif()
