"""Tests every program on the software model.

Each answer is worked out separately in Python. The checksums of the pictures
are saved in build/board_tests.json, so that tools/test_board.ps1 can check
that the real computer shows the same things.
"""
import json
import subprocess
import sys
from multiprocessing import Pool
from pathlib import Path

import asm
import model
from screen import Screen

ROOT = Path(__file__).parent.parent
BUILD = ROOT / "build"


class Keys(list):
    """Key presses that arrive one at a time, not all at once."""
    polls = 0

    def __bool__(self):
        self.polls += 1
        return len(self) > 0 and self.polls % 4 == 0


class Watcher(Screen):
    """Remembers every different picture, in order."""
    def __init__(self):
        super().__init__()
        self.seen = []

    def look(self):
        if not self.seen or self.seen[-1] != self.cells:
            self.seen.append(self.cells[:])


def run(name, keys="", limit=1_000_000, speed=True, screen=None):
    file = ROOT / "programs" / f"{name}.s"
    words = asm.assemble(file.read_text(), file.parent)
    asm.write_load_file(words, BUILD / f"{name}.load")
    screen = screen or Screen()
    out, _, _ = model.run(words, stop=None, limit=limit, screen=screen, real_time=speed, keys=Keys(keys.encode()))
    return out.decode(), screen


def checksum(cells):
    screen = Screen()
    screen.cells = list(cells)
    return screen.checksum()


def step(keys="", wait=300, pictures=(), text=None, samples=1, gap=25):
    return dict(keys=keys, wait=wait, pictures=list(pictures), text=text, samples=samples, gap=gap)


def hello():
    out, screen = run("01_hello")
    assert out == "Hello from my RISC-V computer!\n"
    assert screen.text()[14].strip() == out.strip()
    return [step(text=out, pictures=[screen.checksum()])]


def leds():
    _, screen = run("02_leds", limit=2_000_000, speed=300, screen=Watcher())
    assert len(screen.leds) > 8 and screen.leds[:8] == [1, 2, 4, 2, 1, 2, 4, 2]
    pictures = {tuple(cells) for cells in screen.seen}
    assert len(pictures) == 3
    return [step(pictures=map(checksum, pictures), samples=8)]


def colours():
    _, screen = run("03_colours")
    for n in range(128):
        assert screen.cells[(5 + n // 16 * 2) * 80 + 4 + n % 16 * 2] == 0xE00 + n
    for n in range(256):
        assert screen.cells[(5 + n // 16) * 80 + 44 + n % 16 * 2] == n << 8 | ord("A")
    return [step(pictures=[screen.checksum()])]


def typewriter():
    lines = [f"Line {n}: the quick brown fox jumps over the lazy dog" for n in range(1, 33)]
    keys = "\r".join(lines) + "\rwrongg\b\b\b\b\b\bright\r" + "x" * 85
    _, screen = run("04_typewriter", keys)
    want = (lines + ["right", "x" * 80, "x" * 5])[-30:]
    assert [row.rstrip("\x7f ") for row in screen.text()] == want
    return [step(keys, pictures=[screen.checksum()], gap=2)]


def stopwatch():
    shapes = ["111101101101111", "010110010010111", "111001111100111", "111001111001111", "101101111001001",
              "111100111001111", "111100111101111", "111001001001001", "111101111101111", "111101111001111"]

    def reading(cells):
        digits = ""
        for column in (16, 24, 36, 44, 56):
            digits += str(shapes.index("".join("1" if cells[(9 + 2 * r) * 80 + column + 2 * c] >> 8 & 15 else "0"
                                              for r in range(5) for c in range(3))))
        return digits

    _, screen = run("05_stopwatch", " ", limit=6_000_000, speed=300, screen=Watcher())
    times = [reading(cells) for cells in screen.seen[1:]]
    want = [f"{t // 6000 % 10}{t // 600 % 10}{t // 100 % 6}{t // 10 % 10}{t % 10}" for t in range(len(times))]
    assert len(times) > 100 and times == want, times[:20]
    pictures = [checksum(cells) for cells in screen.seen[1:27]]
    return [step(pictures=pictures[:1]), step(" ", 2000), step(" ", pictures=pictures[18:26]),
            step("r", pictures=pictures[:1])]


def calculator():
    sums = ["12*34", "1+2*3", "100-250", "7-20/2", "1000000/7", "5/0", "0-6*7", "99999*21", "8/3*3", "144/12/12",
            "2+2", "65535*65535", "-5+3", "1-1", "50*2-1"]
    want = ""
    for text in sums:
        total, sign, number = 0, "+", ""
        for letter in text + "+":
            if letter.isdigit():
                number += letter
                continue
            n = int(number or 0)
            if sign == "/" and n == 0:
                total = None
                break
            total = {"+": total + n, "-": total - n, "*": total * n,
                     "/": abs(total) // (n or 1) * (1 if total >= 0 else -1)}[sign]
            total = model.signed(total, 32)
            sign, number = letter, ""
        want += "Cannot divide by zero\n" if total is None else f"={total}\n"
    keys = "".join(text + "\r" for text in sums[:-1]) + "50*3\b2-1\r"
    out, screen = run("06_calculator", keys, limit=3_000_000)
    assert out == want, (out, want)
    return [step(keys, 500, [screen.checksum()], want)]


def bounce():
    _, screen = run("07_bounce", limit=4_000_000, speed=300, screen=Watcher())
    x, y, dx, dy, colour = 10, 5, 1, 1, 9
    pictures = screen.seen[1:]
    assert len(pictures) > 300
    for cells in pictures:
        want = [0x0720] * 2400
        for old in range(2400):
            if cells[old] == 0x0020:           # rubbed out squares are black too
                want[old] = 0x0020
        for r in range(2):
            for c in range(4):
                want[(y + r) * 80 + x + c] = colour << 8 | 1
        assert cells == want, (x, y)
        x, y = x + dx, y + dy
        if x in (0, 76):
            dx, colour = -dx, 9 + (colour - 8) % 7
        if y in (0, 28):
            dy, colour = -dy, 9 + (colour - 8) % 7
    return [step(wait=0, pictures=[checksum(cells) for cells in pictures[:110]], samples=8)]


def primes():
    _, screen = run("08_primes", limit=6_000_000)
    text = screen.text()
    count, newest = int(text[11][13:].split()[0]), int(text[12][13:].split()[0])
    real = [n for n in range(2, 20000) if all(n % d for d in range(2, int(n ** 0.5) + 1))]
    assert count > 300 and real[count - 1] == newest
    shown = sorted(int(n) for row in text[15:28] for n in row.split())
    assert set(shown) <= set(real) and newest in shown
    return [step(wait=3300, text="....")]


def mandelbrot():
    def picture(change):
        cells = []
        for row in range(30):
            for column in range(80):
                cx, cy, zx, zy, n = -9000 + 164 * column, -4756 + 328 * row, 0, 0, 0
                while n < 48 and zx * zx // 4096 + zy * zy // 4096 <= 16384:
                    product = abs(zx) * abs(zy) // 2048
                    zx, zy = (zx * zx // 4096 - zy * zy // 4096 + cx,
                              (product if zx * zy >= 0 else -product) + cy)
                    n += 1
                cells.append(1 if n == 48 else (n + change & 7) + 8 << 8 | 1)
        return cells

    out, screen = run("09_mandelbrot", limit=16_000_000)
    assert out == ".", "the picture was not finished"
    assert screen.cells == picture(0)
    return [step(wait=6000, text=".", pictures=[checksum(picture(0))]),
            step("c", 6000, text="..", pictures=[checksum(picture(1))])]


def life():
    _, screen = run("10_life", " g" + "n" * 40, limit=9_000_000)

    def world(cells):
        return {(r, c) for r in range(29) for c in range(80) if cells[(r + 1) * 80 + c] == 0x0A01}

    _, first = run("10_life", " g", limit=600_000)
    cells = world(first.cells)
    assert len(cells) == 36, "the glider gun has 36 cells"
    for _ in range(40):
        near = {}
        for r, c in cells:
            for a in (-1, 0, 1):
                for b in (-1, 0, 1):
                    if (a or b) and 0 <= r + a < 29 and 0 <= c + b < 80:
                        near[r + a, c + b] = near.get((r + a, c + b), 0) + 1
        cells = {p for p, n in near.items() if n == 3 or n == 2 and p in cells}
    assert world(screen.cells) == cells
    assert screen.text()[0].endswith("    40") and len(cells) > 36
    _, filled = run("10_life", " r", limit=900_000)
    assert 400 < len(world(filled.cells)) < 800
    return [step(" g" + "n" * 40, pictures=[screen.checksum()], gap=45)]


def snake():
    file = ROOT / "programs/11_snake.s"
    asm.write_load_file(asm.assemble(file.read_text(), file.parent), BUILD / "11_snake.load")
    result = subprocess.run([sys.executable, str(ROOT / "tools/play_snake.py"), str(BUILD / "snake.png")],
                            capture_output=True, text=True)
    assert result.returncode == 0, result.stderr[-500:]
    print("   snake:", result.stdout.strip())
    _, screen = run("11_snake", limit=300_000)
    return [step(pictures=[screen.checksum()])]


def errors():
    """Programs that must stop at a mistake: A is sent before it, B after."""
    cases = {"ecall": "ecall", "ebreak": "ebreak", "unknown instruction 0": ".word 0",
             "unknown instruction ffffffff": ".word 0xFFFFFFFF", "multiply instruction": ".word 0x02B50533",
             "lw at odd address": "lw a1, 1(x0)", "lw at half address": "lw a1, 2(x0)", "lh at odd address": "lh a1, 1(x0)",
             "lhu at odd address": "lhu a1, 3(x0)", "sw at half address": "sw x0, 0x102(x0)",
             "sh at odd address": "sh x0, 0x101(x0)", "jalr to half address": "jalr x0, 0x102(x0)"}
    send = "li t0, 0x10000000\n{0}:\nlw t1, 0(t0)\nbnez t1, {0}\nli a0, {1}\nsw a0, 0(t0)\n"
    tests = []
    for number, (name, line) in enumerate(cases.items()):
        words = asm.assemble(send.format("one", 65) + line + "\n" + send.format("two", 66) + "end: j end")
        asm.write_load_file(words, BUILD / f"error{number}.load")
        tests.append(dict(name=name, file=f"error{number}.load", steps=[step(wait=120, text="A")]))
    return tests


TESTS = [("01_hello", hello), ("02_leds", leds), ("03_colours", colours), ("04_typewriter", typewriter),
         ("05_stopwatch", stopwatch), ("06_calculator", calculator), ("07_bounce", bounce), ("08_primes", primes),
         ("09_mandelbrot", mandelbrot), ("10_life", life), ("11_snake", snake)]


def attempt(number):
    name, test = TESTS[number]
    try:
        return name, test(), None
    except Exception as error:
        return name, None, f"{type(error).__name__}: {str(error)[:600]}"


if __name__ == "__main__":
    BUILD.mkdir(exist_ok=True)
    with Pool(4) as pool:
        results = list(pool.imap(attempt, range(len(TESTS)), chunksize=1))
    for name, steps, error in results:
        print(f"{'FAIL' if error else 'pass'}  {name}  {error or ''}")
    if any(error for _, _, error in results):
        raise SystemExit(1)
    tests = [dict(name=name, file=f"{name}.load", steps=steps) for name, steps, _ in results]
    (BUILD / "board_tests.json").write_text(json.dumps(tests + errors(), indent=1))
