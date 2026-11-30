"""Pack the original 24px font tables and emit their offsets for the lookup code."""
from pathlib import Path
import sys

FILES = {'font24EN': 'font24EN.FON', 'font24CH_utf': 'UTF_font24CH.FON', 'font24CH_gbk': 'GBK_font24CH.FON', 'font24CH_ASICC_utf': 'UTF_font24CH_ASICC.FON', 'font24CH_ASICC_gbk': 'GBK_font24CH_ASICC.FON'}

directory, output = map(Path, sys.argv[1:])
header = ["#pragma once"]
with (output / "fonts.bin").open("wb") as image:
    for symbol, filename in FILES.items():
        font = (directory / filename).read_bytes()
        header.append(f"#define {symbol}_offset {image.tell()}")
        header.append(f"#define {symbol}_size {len(font)}")
        image.write(font)
    header.append(f"#define WAVESHARE_FONT_IMAGE_SIZE {image.tell()}")

(output / "font-partition.h").write_text("\n".join(header) + "\n")
