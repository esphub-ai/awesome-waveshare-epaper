set(factory_main "${EH_TOUCH_RLCD_FACTORY_DIR}/main/main.cpp")
idf_component_register(
    SRCS "${factory_main}"
    PRIV_REQUIRES
        esp32_s3_touch_rlcd_4_2b
        brookesia_core
        DrawingBoard
        Games
        Weather
        Photos
        Sensor
        Settings
        Music
        XiaozhiApp
        ButtonTest
        DisplayTest
        MicTest
        network_service
        rlcd_desktop
        nvs_flash
    PRIV_INCLUDE_DIRS "${EH_TOUCH_RLCD_FACTORY_DIR}/main"
)

target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-missing-field-initializers)

set_source_files_properties("${factory_main}"
    PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_touch_rlcd_factory_main")
