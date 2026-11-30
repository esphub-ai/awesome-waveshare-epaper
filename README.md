# awesome-waveshare-epaper

EspHub projects and firmware examples for the **Waveshare ESP32-S3 e-Paper and RLCD** series.

## Supported Boards

| Board ID | Model | SoC | Flash | PSRAM |
|---|---|---|---|---|
| `waveshare/esp32-s3-epaper-1-54-v2` | Waveshare ESP32-S3-ePaper-1.54 V2 | `esp32s3` | 8 MB (Quad) | Octal |
| `waveshare/esp32-s3-epaper-1-54g` | Waveshare ESP32-S3-ePaper-1.54G | `esp32s3` | 8 MB (Quad) | Octal |
| `waveshare/esp32-s3-epaper-3-97` | Waveshare ESP32-S3-ePaper-3.97 | `esp32s3` | 16 MB (Quad) | Octal |
| `waveshare/esp32-s3-epaper-13-3e6` | Waveshare ESP32-S3-ePaper-13.3E6 | `esp32s3` | 32 MB (Octal) | Octal |
| `waveshare/esp32-s3-photopainter` | Waveshare ESP32-S3-PhotoPainter | `esp32s3` | 16 MB (Quad) | Octal |
| `waveshare/esp32-s3-rlcd-4-2` | Waveshare ESP32-S3-RLCD-4.2 | `esp32s3` | 16 MB (Quad) | Octal |
| `waveshare/esp32-s3-touch-rlcd-4-2b` | Waveshare ESP32-S3-Touch-RLCD-4.2B | `esp32s3` | 16 MB (Quad) | Octal |

## Projects

| Slug | Name | Boards | EspHub Project ID |
|---|---|---|---|
| `blink` | ESP32-S3-PhotoPainter Blink | `waveshare/esp32-s3-photopainter` | `2f98e9be-5e72-4c82-bb1f-e6e97f670822` |
| `epaper-color-bars` | ESP32-S3-ePaper-13.3E6 Color Bars | `waveshare/esp32-s3-epaper-13-3e6` | `8272c695-f8c2-4e74-8c90-5c92056f8f91` |
| `epaper-pattern` | ESP32-S3-ePaper-3.97 Pattern | `waveshare/esp32-s3-epaper-3-97` | `90dcaed0-5aae-4705-a2c2-792dcccd4a10` |
| `reflective-display` | ESP32-S3-RLCD-4.2 Reflective Display | `waveshare/esp32-s3-rlcd-4-2`, `waveshare/esp32-s3-touch-rlcd-4-2b` | `b8d0f760-3d0f-4e64-9e95-b9a8b97b2b6e` |
| `rgb-blink` | ESP32-S3-ePaper-1.54G RGB Blink | `waveshare/esp32-s3-epaper-1-54g` | `ba94f888-c59d-428f-9e81-e9447b390f06` |
| `rtc-clock` | ESP32-S3-ePaper-1.54 V2 RTC Clock | `waveshare/esp32-s3-epaper-1-54-v2` | `4374d0b3-2272-4868-81ef-ed3a96d19718` |

## Local Validation & Build

```bash
npm run validate
npm test
python3 scripts/build.py --all --out dist
```

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `waveshare/esp32-s3-epaper-3-97` | Rotary PRESS / Function |
| `waveshare/esp32-s3-photopainter` | KEY |
| `waveshare/esp32-s3-rlcd-4-2` | KEY |
| `waveshare/esp32-s3-touch-rlcd-4-2b` | USER KEY |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
