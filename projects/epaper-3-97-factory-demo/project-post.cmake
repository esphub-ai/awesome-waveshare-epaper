idf_component_get_property(main_library main COMPONENT_LIB)
target_sources(${main_library} PRIVATE "${EH_PROJECT_DIR}/main.cpp")
if(DEFINED EH_BOOT_KEY)
    target_sources(${main_library} PRIVATE "${CMAKE_SOURCE_DIR}/main/boot_key.c")
    target_compile_definitions(${main_library} PRIVATE BOOT_KEY_GPIO=${EH_BOOT_KEY})
    target_link_options(${main_library} INTERFACE "-Wl,--wrap=app_main")
endif()

set(font_dir "${factory_dir}/components/epaper_lib/Fonts/Font24")
execute_process(
    COMMAND python3 "${EH_PROJECT_DIR}/pack-fonts.py" "${font_dir}" "${CMAKE_BINARY_DIR}"
    RESULT_VARIABLE font_pack_result)
if(NOT font_pack_result EQUAL 0)
    message(FATAL_ERROR "Could not pack factory font partition")
endif()
idf_component_get_property(font_library epaper_lib COMPONENT_LIB)
target_include_directories(${font_library} PRIVATE "${CMAKE_BINARY_DIR}")
esptool_py_flash_to_partition(flash fonts "${CMAKE_BINARY_DIR}/fonts.bin")
