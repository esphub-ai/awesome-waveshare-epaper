"""Write the original asset bundle as bounded zlib-compressed partition data."""
import struct
import sys
import zlib
from pathlib import Path

source, destination = map(Path, sys.argv[1:])
original = source.read_bytes()
compressed = zlib.compress(original, level=9)
destination.write_bytes(struct.pack("<II", len(original), len(compressed)) + compressed)
