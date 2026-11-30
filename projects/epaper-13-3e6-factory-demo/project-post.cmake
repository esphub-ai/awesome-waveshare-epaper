idf_component_get_property(main_library main COMPONENT_LIB)
target_sources(${main_library} PRIVATE "${EH_PROJECT_DIR}/main.cpp")
file(DOWNLOAD
    "https://files.xiaozhi.me/assets/default/wn9_nihaoxiaozhi_tts-font_puhui_common_30_4-emojis_64.bin"
    "${CMAKE_BINARY_DIR}/assets.bin"
    EXPECTED_HASH SHA256=5267bc386421a915354655e27224622e3eb854bd3b4322db653c9e31d8a27ddf
    TLS_VERIFY ON)
esptool_py_flash_to_partition(flash assets "${CMAKE_BINARY_DIR}/assets.bin")
