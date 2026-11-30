idf_component_get_property(main_library main COMPONENT_LIB)
target_sources(${main_library} PRIVATE
    "${EH_PROJECT_DIR}/main.cpp" "${EH_PROJECT_DIR}/packed-assets.cpp" "${miniz_SOURCE_DIR}/miniz_tinfl.c")
file(WRITE "${CMAKE_BINARY_DIR}/miniz_export.h" "#define MINIZ_EXPORT
")
target_include_directories(${main_library} PRIVATE "${EH_PROJECT_DIR}" "${miniz_SOURCE_DIR}" "${CMAKE_BINARY_DIR}")
target_compile_definitions(${main_library} PRIVATE
    MINIZ_NO_ARCHIVE_APIS MINIZ_NO_ZLIB_APIS MINIZ_NO_DEFLATE_APIS)
file(DOWNLOAD
    "https://files.xiaozhi.me/assets/default/wn9_nihaoxiaozhi_tts-font_puhui_common_30_4-emojis_64.bin"
    "${CMAKE_BINARY_DIR}/original-assets.bin"
    EXPECTED_HASH SHA256=5267bc386421a915354655e27224622e3eb854bd3b4322db653c9e31d8a27ddf
    TLS_VERIFY ON)
execute_process(
    COMMAND python3 "${EH_PROJECT_DIR}/pack-assets.py"
        "${CMAKE_BINARY_DIR}/original-assets.bin" "${CMAKE_BINARY_DIR}/assets.bin"
    RESULT_VARIABLE pack_result)
if(NOT pack_result EQUAL 0)
    message(FATAL_ERROR "Could not compress the XiaoZhi assets")
endif()
esptool_py_flash_to_partition(flash assets "${CMAKE_BINARY_DIR}/assets.bin")
