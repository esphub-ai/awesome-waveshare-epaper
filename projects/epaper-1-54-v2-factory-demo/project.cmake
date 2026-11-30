include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-ePaper-1.54/tar.gz/2f287c01d763e44b4307c48af95044acee5c891e
    URL_HASH SHA256=1a2871cbdde5c76f22401e886c1c927f03512d8cc1155dca4a07cdc7dcc54db5
    PATCH_COMMAND git apply --unidiff-zero --no-index --whitespace=nowarn "${EH_PROJECT_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare_factory)
if(NOT waveshare_factory_POPULATED)
    FetchContent_Populate(waveshare_factory)
endif()
set(factory_dir "${waveshare_factory_SOURCE_DIR}/02_Example/ESP-IDF/V2/11_FactoryProgram")
list(APPEND EXTRA_COMPONENT_DIRS
    "${factory_dir}/components"
    "${factory_dir}/components/externlib")
