idf_component_get_property(main_library main COMPONENT_LIB)
target_sources(${main_library} PRIVATE "${EH_PROJECT_DIR}/main.cpp")

if(DEFINED EH_BOOT_KEY)
    target_sources(${main_library} PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/main/boot_key.c")
    target_compile_definitions(${main_library} PRIVATE BOOT_KEY_GPIO=${EH_BOOT_KEY})
    target_link_options(${main_library} INTERFACE "-Wl,--wrap=app_main")
endif()

set(assets_path "${CMAKE_BINARY_DIR}/assets.bin")
file(DOWNLOAD
    https://files.xiaozhi.me/assets/default/wn9_nihaoxiaozhi_tts-font_puhui_common_30_4-emojis_64.bin
    "${assets_path}"
    EXPECTED_HASH SHA256=5267bc386421a915354655e27224622e3eb854bd3b4322db653c9e31d8a27ddf
    TLS_VERIFY ON)
esptool_py_flash_to_partition(flash assets "${assets_path}")
