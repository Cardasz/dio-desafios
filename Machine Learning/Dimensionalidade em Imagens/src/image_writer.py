import os
import struct
import zlib


def write_pgm(filepath, width, height, pixels, max_val=255):
    directory = os.path.dirname(filepath)
    if directory:
        os.makedirs(directory, exist_ok=True)

    with open(filepath, "w", encoding="utf-8") as file:
        file.write("P2\n")
        file.write(f"{width} {height}\n")
        file.write(f"{max_val}\n")

        for row in pixels:
            line = " ".join(str(pixel) for pixel in row)
            file.write(f"{line}\n")


def _make_png_chunk(chunk_type, data):
    length = struct.pack("!I", len(data))
    crc = struct.pack("!I", zlib.crc32(chunk_type + data) & 0xFFFFFFFF)
    return length + chunk_type + data + crc


def write_png(filepath, width, height, pixels, is_rgb=False):

    directory = os.path.dirname(filepath)
    if directory:
        os.makedirs(directory, exist_ok=True)

    png_signature = b"\x89PNG\r\n\x1a\n"

    color_type = 2 if is_rgb else 0
    bit_depth = 8

    # Cabeçalho IHDR
    ihdr_data = struct.pack("!IIBBBBB", width, height, bit_depth, color_type, 0, 0, 0)
    ihdr_chunk = _make_png_chunk(b"IHDR", ihdr_data)

    raw_data = bytearray()
    for row in pixels:
        raw_data.append(0)
        if is_rgb:
            for r, g, b in row:
                raw_data.extend((r, g, b))
        else:
            raw_data.extend(row)

    compressed_data = zlib.compress(bytes(raw_data), level=6)
    idat_chunk = _make_png_chunk(b"IDAT", compressed_data)

    iend_chunk = _make_png_chunk(b"IEND", b"")

    with open(filepath, "wb") as file:
        file.write(png_signature)
        file.write(ihdr_chunk)
        file.write(idat_chunk)
        file.write(iend_chunk)