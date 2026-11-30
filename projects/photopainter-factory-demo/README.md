# Waveshare ESP32-S3 PhotoPainter Factory Demo

This port runs Waveshare's three native ESP-IDF modes on the same 800 × 480 six-color panel. Basic mode plays photos from the SD card, Network mode serves the upload page over local Wi-Fi, and XiaoZhi mode provides voice controls, including selection of photos on the SD card.

Copy the contents of the vendor repository's `02_SDCARD` directory to the root of a FAT-formatted SD card before first boot. It contains the web uploader, sample images and mode configuration. Network mode keeps the vendor AP/STA selection. XiaoZhi can use Wi-Fi networks saved by EspHub, and its provisioning page syncs each saved network back to EspHub.

The release includes the upstream default XiaoZhi voice, font and emoji image in the `assets` partition. The example photos shown in the previews come from the vendor SD card bundle. The previews capture pixels that the simulated firmware sent to the ePaper controller.
