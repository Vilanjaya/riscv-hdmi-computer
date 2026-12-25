"""Shows what a program should put on the screen, without using the board.

    python tools/preview.py programs/08_primes.s picture.png
"""
import sys
from pathlib import Path

import asm
import model
from screen import Screen

screen = Screen()
file = Path(sys.argv[1])
model.run(asm.assemble(file.read_text(), file.parent), stop=None, limit=8_000_000,
          screen=screen, real_time=True)
screen.save(sys.argv[2])
