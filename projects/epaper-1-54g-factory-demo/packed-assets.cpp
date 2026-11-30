#include "packed-assets.h"

#include <esp_heap_caps.h>
#include "miniz.h"

char *load_packed_assets(const esp_partition_t *partition, size_t *unpacked_size)
{
    uint32_t sizes[2];
    constexpr size_t header_size = sizeof(sizes);
    if (partition->size < header_size ||
        esp_partition_read(partition, 0, sizes, header_size) != ESP_OK ||
        sizes[0] < 12 || sizes[0] > 3 * 1024 * 1024 ||
        !sizes[1] || sizes[1] > partition->size - header_size) {
        return nullptr;
    }

    const void *packed = nullptr;
    esp_partition_mmap_handle_t mapping;
    if (esp_partition_mmap(partition, header_size, sizes[1], ESP_PARTITION_MMAP_DATA,
                           &packed, &mapping) != ESP_OK) {
        return nullptr;
    }

    auto *output = static_cast<uint8_t *>(heap_caps_malloc(sizes[0], MALLOC_CAP_SPIRAM | MALLOC_CAP_8BIT));
    auto *decoder = static_cast<tinfl_decompressor *>(
        heap_caps_malloc(sizeof(tinfl_decompressor), MALLOC_CAP_SPIRAM | MALLOC_CAP_8BIT));
    size_t consumed = sizes[1];
    size_t produced = sizes[0];
    bool unpacked = false;
    if (output && decoder) {
        tinfl_init(decoder);
        const auto result = tinfl_decompress(decoder, static_cast<const uint8_t *>(packed), &consumed,
            output, output, &produced, TINFL_FLAG_PARSE_ZLIB_HEADER | TINFL_FLAG_USING_NON_WRAPPING_OUTPUT_BUF);
        unpacked = result == TINFL_STATUS_DONE && produced == sizes[0] && consumed == sizes[1];
    }

    heap_caps_free(decoder);
    esp_partition_munmap(mapping);
    if (!unpacked) {
        heap_caps_free(output);
        return nullptr;
    }

    *unpacked_size = produced;
    return reinterpret_cast<char *>(output);
}
