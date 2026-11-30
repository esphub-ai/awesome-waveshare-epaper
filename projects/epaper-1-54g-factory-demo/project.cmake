include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-ePaper-1.54G/tar.gz/55eb1278f482c0cfd1e0cba5611a4132022eea48
    URL_HASH SHA256=9cce3eab99de9f62accc4fa3f87af790fbeffe4ab0ec7a8b5c8194a2203c29ff
    PATCH_COMMAND git apply --no-index --unidiff-zero --ignore-space-change "${EH_PROJECT_DIR}/esphub.patch")
FetchContent_Declare(xiaozhi_wifi
    SOURCE_DIR "${CMAKE_BINARY_DIR}/_deps/78__esp-wifi-connect"
    URL "https://components.espressif.com/api/downloads/?object_type=component&object_id=8d3ee27f-0a2a-41fc-b0b7-a93b339552e3"
    URL_HASH SHA256=a0f3cbf3aa64600c6c0c4d394825441c7fa7b0ef441d8dbfdcdfeef7af2bfe42
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${EH_PROJECT_DIR}/wifi.patch")
FetchContent_Declare(miniz
    URL https://codeload.github.com/richgel999/miniz/tar.gz/refs/tags/3.1.0
    URL_HASH SHA256=09569fc19d060ac9f5999ba9356728c2494ebe6a24ac0eb0a6b6ae3d396cfea6)
foreach(dep waveshare_factory xiaozhi_wifi miniz)
    FetchContent_GetProperties(${dep})
    if(NOT ${dep}_POPULATED)
        FetchContent_Populate(${dep})
    endif()
endforeach()
set(ENV{EH_XIAOZHI_WIFI_SOURCE} "${xiaozhi_wifi_SOURCE_DIR}")
set(factory_dir "${waveshare_factory_SOURCE_DIR}/Example/XiaoZhi/01_xiaozhi-esp32")
set(COMPONENT_DIRS
    "$ENV{IDF_PATH}/components"
    "${EH_AGENT_DIR}"
    "${factory_dir}/main"
    "${factory_dir}/components")
add_compile_options(-Wno-missing-field-initializers)
