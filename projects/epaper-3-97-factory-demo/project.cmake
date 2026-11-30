include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-ePaper-3.97/tar.gz/b7275c245e490c8534782af95d8943ebc240c7c2
    URL_HASH SHA256=dac94f235651c00ec015874cc37489d5ec9bdff8c5ef50ff5234579e9412a8a1
    PATCH_COMMAND git apply --no-index --unidiff-zero --whitespace=nowarn "${EH_PROJECT_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare_factory)
if(NOT waveshare_factory_POPULATED)
    FetchContent_Populate(waveshare_factory)
endif()
set(factory_dir "${waveshare_factory_SOURCE_DIR}/examples/esp-idf/08_ESP32-S3_e-Paper-3.97")
set(COMPONENT_DIRS
    "$ENV{IDF_PATH}/components"
    "${EH_AGENT_DIR}"
    "${factory_dir}/main"
    "${factory_dir}/components")
