include(FetchContent)

FetchContent_Declare(waveshare_photopainter
    URL https://codeload.github.com/waveshareteam/ESP32-S3-PhotoPainter/tar.gz/08e9883be03674ac78965ac3ee614bc80014cb23
    URL_HASH SHA256=c4fc7267ec30d1cd80fe7a2b47483bba77ebdd8082643dc7ed811274bf13f293
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --ignore-space-change --whitespace=nowarn "${EH_PROJECT_DIR}/esphub.patch")
FetchContent_MakeAvailable(waveshare_photopainter)

FetchContent_Declare(photopainter_wifi
    URL "https://components.espressif.com/api/downloads/?object_type=component&object_id=8d3ee27f-0a2a-41fc-b0b7-a93b339552e3"
    URL_HASH SHA256=a0f3cbf3aa64600c6c0c4d394825441c7fa7b0ef441d8dbfdcdfeef7af2bfe42
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    DOWNLOAD_NAME esp-wifi-connect.zip
    SOURCE_DIR "${CMAKE_BINARY_DIR}/_deps/78__esp-wifi-connect"
    SOURCE_SUBDIR unused
    PATCH_COMMAND git apply --no-index --ignore-space-change --whitespace=nowarn "${EH_PROJECT_DIR}/wifi.patch")
FetchContent_MakeAvailable(photopainter_wifi)

set(photopainter_source "${waveshare_photopainter_SOURCE_DIR}/01_Example/xiaozhi-esp32")
set(ENV{EH_PHOTOPAINTER_WIFI_SOURCE} "${photopainter_wifi_SOURCE_DIR}")
set(COMPONENT_DIRS
    "$ENV{IDF_PATH}/components"
    "${EH_AGENT_DIR}"
    "${photopainter_source}/main"
    "${photopainter_source}/components")
add_compile_options(-Wno-missing-field-initializers)
