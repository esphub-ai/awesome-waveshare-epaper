include(FetchContent)
FetchContent_Declare(waveshare_touch_rlcd_upstream
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-RLCD-4.2B/tar.gz/5bcf7dbb50d2325e35572bc71cc2e05e6cf13e0d
    URL_HASH SHA256=75802e5bc57585b2901e6610c7df79a5e35794576fa78870930d88274e34aaca
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_MakeAvailable(waveshare_touch_rlcd_upstream)

set(EH_TOUCH_RLCD_FACTORY_DIR "${waveshare_touch_rlcd_upstream_SOURCE_DIR}/examples/factory")
list(APPEND EXTRA_COMPONENT_DIRS "${EH_TOUCH_RLCD_FACTORY_DIR}/components")
