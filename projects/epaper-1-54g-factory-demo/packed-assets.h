#pragma once

#include <esp_partition.h>

char *load_packed_assets(const esp_partition_t *partition, size_t *unpacked_size);
