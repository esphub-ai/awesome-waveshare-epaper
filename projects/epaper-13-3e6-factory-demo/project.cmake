include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-ePaper-13.3E6/tar.gz/f8e9456bd1ca520f638786142fc17a74154f4e05
    URL_HASH SHA256=b348e29fbd27914390c5dd5793bee6c54e3c7976927e9afb5455c6cda42f36c8
    PATCH_COMMAND git apply --no-index --unidiff-zero "${EH_PROJECT_DIR}/esphub.patch")
FetchContent_Declare(xiaozhi_wifi
    SOURCE_DIR "${CMAKE_BINARY_DIR}/_deps/78__esp-wifi-connect"
    URL "https://components.espressif.com/api/downloads/?object_type=component&object_id=8d3ee27f-0a2a-41fc-b0b7-a93b339552e3"
    URL_HASH SHA256=a0f3cbf3aa64600c6c0c4d394825441c7fa7b0ef441d8dbfdcdfeef7af2bfe42
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${EH_PROJECT_DIR}/wifi.patch")
foreach(dep waveshare_factory xiaozhi_wifi)
    FetchContent_GetProperties(${dep})
    if(NOT ${dep}_POPULATED)
        FetchContent_Populate(${dep})
    endif()
endforeach()
set(ENV{EH_XIAOZHI_WIFI_SOURCE} "${xiaozhi_wifi_SOURCE_DIR}")
set(factory_dir "${waveshare_factory_SOURCE_DIR}/example/ESP-IDF-5.5.1/06_xiaozhi-esp32")
set(COMPONENT_DIRS
    "$ENV{IDF_PATH}/components"
    "${EH_AGENT_DIR}"
    "${factory_dir}/main"
    "${factory_dir}/components")
add_compile_options(-Wno-missing-field-initializers)
