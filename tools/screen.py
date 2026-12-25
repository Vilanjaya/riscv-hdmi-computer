"""Draws the text screen in software, the same way src/text_screen.v does."""
import re
import struct
import zlib
from pathlib import Path

ROOT = Path(__file__).parent.parent
FONT = [int(line, 16) for line in (ROOT / "firmware/font.hex").read_text().split()]
# Use the same colours as the hardware by reading them from its source
PALETTE = [int(c, 16) for c in re.findall(r"4'd\d+:.*24'h(\w{6})", (ROOT / "src/text_screen.v").read_text())]
assert len(PALETTE) == 16 and len(FONT) == 2048

remembered = {}


class Screen:
    def __init__(self):
        self.cells = [0] * 2400
        self.top_row = 0
        self.leds = []                  # everything written to the LEDs

    def write(self, index, value):
        if index < 2400:
            self.cells[index] = value & 0xFFFF

    def look(self):
        """Called whenever the program reads the timer. Tests can replace it."""

    def text(self):
        """The characters on the screen, as 30 strings."""
        rows = [self.cells[80 * r:80 * r + 80] for r in range(30)]
        rows = rows[self.top_row:] + rows[:self.top_row]
        return ["".join(chr(c & 127) if c & 127 >= 32 else " " for c in row).rstrip() for row in rows]

    def pixels(self):
        out = []
        for y in range(480):
            row = (y // 16 + self.top_row) % 30
            for cell in self.cells[row * 80:row * 80 + 80]:
                line = FONT[(cell & 127) * 16 + y % 16]
                text, back = PALETTE[cell >> 8 & 15], PALETTE[cell >> 12]
                if cell & 128:                  # reverse
                    text, back = back, text
                out += [text if line >> bit & 1 else back for bit in range(7, -1, -1)]
        return out

    def checksum(self):
        key = (tuple(self.cells), self.top_row)
        if key not in remembered:
            total = 0
            for pixel in self.pixels():
                total = ((total << 1 | total >> 31) + pixel) & 0xFFFFFFFF
            remembered[key] = total
        return remembered[key]

    def save(self, path):
        data = b"".join(p.to_bytes(3, "big") for p in self.pixels())
        rows = b"".join(b"\0" + data[i:i + 1920] for i in range(0, len(data), 1920))

        def chunk(kind, body):
            return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body))

        Path(path).write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", 640, 480, 8, 2, 0, 0, 0)) +
                               chunk(b"IDAT", zlib.compress(rows)) + chunk(b"IEND", b""))
