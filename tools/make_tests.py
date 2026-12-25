"""Writes firmware/tests.s, a program that exercises every RV32I instruction.

Each test folds its results into one number and sends it to the PC. The same
program runs on tools/model.py, so the numbers can be compared.
"""
import random
from pathlib import Path

import asm
import model

FOLDER = Path(__file__).parent.parent / "firmware"
VALUES = [0, 1, 2, 5, 31, 32, 0x7F, 0x80, 0xFFFF, 0x8000, 0x7FFFFFFF, 0x80000000,
          0x80000001, 0xFFFFFFFF, 0xDEADBEEF, 0x12345678]
IMMEDIATES = [0, 1, -1, 5, 31, 127, -128, 1365, -1366, 2047, -2048]
MIX = ["slli t5, s0, 5", "srli t6, s0, 27", "or t5, t5, t6", "add s0, t5, a0"]   # adds a0

names, code = [], []
label_count = 0


def new_label():
    global label_count
    label_count += 1
    return f"L{label_count}"


def test(name, lines):
    names.append(name)
    code.extend([f"# {name}", "li s0, 0x12345678", *lines, "call print"])


def for_each_value(body):
    """Runs body with a1 set to every test value."""
    top = new_label()
    return ["la s1, values", "la s2, values_end", f"{top}:", "lw a1, 0(s1)", *body,
            "addi s1, s1, 4", f"bne s1, s2, {top}"]


def for_each_pair(body):
    """Runs body with a1 and a2 set to every pair of test values."""
    top = new_label()
    return for_each_value(["la s3, values", f"{top}:", "lw a2, 0(s3)", *body,
                           "addi s3, s3, 4", f"bne s3, s2, {top}"])


def directed_tests():
    for op in asm.R_TYPE:
        test(op, for_each_pair([f"{op} a0, a1, a2", *MIX]))
    for op in asm.I_TYPE:
        test(op, for_each_value([line for imm in IMMEDIATES
                                 for line in (f"{op} a0, a1, {imm}", *MIX)]))
    for op in asm.SHIFTS:
        test(op, for_each_value([line for n in (0, 1, 7, 8, 16, 30, 31)
                                 for line in (f"{op} a0, a1, {n}", *MIX)]))
    for op in asm.BRANCHES:
        yes = new_label()
        test(op, for_each_pair(["li a0, 1", f"{op} a1, a2, {yes}", "li a0, 2", f"{yes}:", *MIX]))

    for op, size in (("lb", 1), ("lbu", 1), ("lh", 2), ("lhu", 2), ("lw", 4)):
        lines = ["la s1, values_middle"]
        for offset in range(-32, 32, size):
            lines += [f"{op} a0, {offset}(s1)", *MIX]
        test(op, lines)
    for op, size in (("sb", 1), ("sh", 2), ("sw", 4)):
        lines = ["la s1, scratch", "li a1, 0x8badf00d"]
        for offset in range(0, 16, size):
            lines += [f"{op} a1, {offset}(s1)", "addi a1, a1, 0x123"]
            for word in range(0, 16, 4):
                lines += [f"lw a0, {word}(s1)", *MIX]
        test(op, lines)

    test("lui", [line for n in (0, 1, 0x7FFFF, 0x80000, 0xABCDE, 0xFFFFF)
                 for line in (f"lui a0, {n}", *MIX)])
    test("auipc", [line for n in (0, 1, 0x7FFFF, 0x80000, 0xFFFFF)
                   for line in (f"auipc a0, {n}", *MIX)])

    forward, back, done = new_label(), new_label(), new_label()
    test("jal", [f"jal a0, {forward}", "li s0, 0", f"{back}:", *MIX, f"jal a0, {done}", "li s0, 0",
                 f"{forward}:", *MIX, f"jal a0, {back}", "li s0, 0", f"{done}:", *MIX])
    one, two = new_label(), new_label()
    test("jalr", [f"la a1, {one}", "jalr a0, 0(a1)", "li s0, 0", f"{one}:", *MIX,
                  # same source and destination, an offset, and an odd address
                  f"la a0, {two}", "jalr a0, 1(a0)", "li s0, 0", f"{two}:", *MIX])
    test("x0 and fence", ["li x0, 1234", "lui x0, 0xFFFFF", "la a1, values", "lw x0, 4(a1)",
                          "fence", "mv a0, x0", *MIX, "add a0, x0, x0", *MIX])
    # Every register holds a different number at the same time
    test("all registers", [f"li x{i}, {0x01010101 * i ^ 0x5A5A0000}" for i in range(1, 32)] +
         fold_registers(2))


def screen_tests():
    """Fill the screen and read back the checksum of the picture."""
    def picture(name, top_row, change_cells):
        wait = new_label()
        test(name, [*change_cells, f"li t0, {top_row}", "li t1, 0x40000000", "sw t0, 0(t1)",
                    # 50 ms is long enough for one whole new frame
                    "li t1, 0x50000000", "lw t2, 0(t1)", "addi t2, t2, 50",
                    f"{wait}:", "lw t3, 0(t1)", f"bltu t3, t2, {wait}",
                    "li t1, 0x60000000", "lw s0, 0(t1)"])

    def fill(first, step):                     # each cell is the last one plus step
        top = new_label()
        return ["li a1, 0x30000000", f"li a2, {0x30000000 + 4 * 2400}", f"li a3, {first}",
                f"li a4, {step}", f"{top}:", "sw a3, 0(a1)", "add a3, a3, a4",
                "addi a1, a1, 4", f"bne a1, a2, {top}"]

    picture("screen characters", 0, fill(0x0F00, 1))
    picture("screen mixed", 0, fill(0x1234, 0x9E37))
    for row in (1, 17, 29):
        picture(f"screen scroll {row}", row, [])
    corners = [line for cell in (0, 79, 2320, 2399)
               for line in (f"li a1, {0x30000000 + 4 * cell}", "li a0, 0x1E41", "sw a0, 0(a1)")]
    # Rewrite cells next to ones that must not change
    top = new_label()
    picture("screen rewrite", 0, fill(0xA5C3, 0x3D09) +
            [f"li a1, {0x30000000 + 4 * 2399}", "li a2, 0x30000000", "li a3, 0x5A3C", f"{top}:",
             "sw a3, 0(a1)", "xori a3, a3, -1", "sw a3, 0(a1)", "addi a3, a3, 0x111",
             "addi a1, a1, -12", f"bgeu a1, a2, {top}"])
    picture("screen corners", 0, fill(0x0020, 0) + corners)


def fold_registers(base):
    """Saves every register, then mixes them all into s0."""
    top = new_label()
    lines = [f"la x{base}, saved"]
    lines += [f"sw x{i}, {4 * i}(x{base})" for i in range(1, 32) if i != base]
    return lines + ["li s0, 0x12345678", "la s1, saved", "addi s2, s1, 128", f"{top}:",
                    "lw a0, 0(s1)", *MIX, "addi s1, s1, 4", f"bne s1, s2, {top}"]


def random_test(rng, number, length):
    """Random instructions on every register. x2 always points at the scratch area."""
    free = [i for i in range(32) if i != 2]

    def reg():
        return f"x{rng.choice(free)}"

    lines = [f"li x{i}, {rng.choice([rng.getrandbits(32), rng.choice(VALUES)])}" for i in free if i]
    lines.append("la x2, scratch_middle")
    waiting = []                               # labels to place a few lines later
    for _ in range(length):
        waiting = [(label, n - 1) for label, n in waiting]
        lines += [f"{label}:" for label, n in waiting if n == 0]
        waiting = [(label, n) for label, n in waiting if n > 0]
        kind = rng.choices(["reg", "imm", "shift", "load", "store", "branch", "jal", "upper"],
                           [30, 20, 10, 12, 12, 10, 2, 4])[0]
        if kind == "reg":
            lines.append(f"{rng.choice(list(asm.R_TYPE))} {reg()}, {reg()}, {reg()}")
        elif kind == "imm":
            lines.append(f"{rng.choice(list(asm.I_TYPE))} {reg()}, {reg()}, {rng.randint(-2048, 2047)}")
        elif kind == "shift":
            lines.append(f"{rng.choice(list(asm.SHIFTS))} {reg()}, {reg()}, {rng.randint(0, 31)}")
        elif kind in ("load", "store"):
            op = rng.choice(list(asm.LOADS if kind == "load" else asm.STORES))
            size = {"b": 1, "h": 2, "w": 4}[op[1]]
            lines.append(f"{op} {reg()}, {rng.randrange(-64, 64, size)}(x2)")
        elif kind == "upper":
            lines.append(f"{rng.choice(['lui', 'auipc'])} {reg()}, {rng.getrandbits(20)}")
        else:
            label = new_label()
            waiting.append((label, rng.randint(2, 5)))
            lines.append(f"jal {reg()}, {label}" if kind == "jal" else
                         f"{rng.choice(list(asm.BRANCHES))} {reg()}, {reg()}, {label}")
    lines += [f"{label}:" for label, _ in waiting]
    test(f"random {number}", lines + fold_registers(2))


def build():
    names.clear()
    code.clear()
    directed_tests()
    rng = random.Random(2026)                  # same program every time
    for number in range(1, 5):
        random_test(rng, number, 700)
    screen_tests()

    def say(text):
        return [line for c in text.encode() for line in (f"li a0, {c}", "call send")]

    # Clear the scratch area first, so every pass gives the same results
    program = ["start:", "la t0, scratch", "la t1, saved", "clear:", "sw x0, 0(t0)",
               "addi t0, t0, 4", "bne t0, t1, clear", *say("BEGIN\n"), *code, *say("END\n"),
               "la t0, passes            # count finished passes on the LEDs",
               "lw t1, 0(t0)", "addi t1, t1, 1", "sw t1, 0(t0)", "srli t1, t1, 4",
               "li t2, 0x20000000", "sw t1, 0(t2)", "j start",
               "", "send:                    # sends the byte in a0",
               "li t0, 0x10000000", "wait:", "lw t1, 0(t0)", "bnez t1, wait",
               "sw a0, 0(t0)", "ret",
               "", "print:                   # sends s0 as hexadecimal",
               "mv s11, ra", "li s10, 28", "print_digit:", "srl a0, s0, s10", "andi a0, a0, 15",
               "la t0, digits", "add t0, t0, a0", "lbu a0, 0(t0)", "call send",
               "addi s10, s10, -4", "bge s10, x0, print_digit", "li a0, 10", "call send",
               "jalr x0, 0(s11)", "",
               "digits: .word 0x33323130, 0x37363534, 0x62613938, 0x66656463",
               "passes: .word 0",
               "values: .word " + ", ".join(map(hex, VALUES[:8])),
               "values_middle: .word " + ", ".join(map(hex, VALUES[8:])),
               "values_end: .word 0",
               "scratch: .space 64", "scratch_middle: .space 64", "saved: .space 128"]
    return "\n".join(line if line.endswith(":") or ": " in line else "    " + line
                     for line in program) + "\n"


def check_assembler():
    """A few encodings that are widely published."""
    known = {"nop": 0x00000013, "ret": 0x00008067, "addi a0, x0, 5": 0x00500513,
             "addi sp, sp, -16": 0xFF010113, "sw ra, 12(sp)": 0x00112623,
             "lw ra, 12(sp)": 0x00C12083, "add a0, a0, a1": 0x00B50533,
             "lui a0, 0x10000": 0x10000537, "j 0": 0x0000006F, "ebreak": 0x00100073}
    for text, want in known.items():
        assert asm.assemble(text) == [want], text


if __name__ == "__main__":
    check_assembler()
    source = build()
    words = asm.assemble(source)
    output, count, used = model.run(words)
    asm.write_load_file(words, FOLDER / "tests.load")
    (FOLDER / "tests.s").write_text(source)
    (FOLDER / "expected.txt").write_bytes(output)
    (FOLDER / "test_names.txt").write_text("\n".join(names) + "\n")
    print(f"{len(names)} tests, {len(words) * 4} bytes, {count} instructions per pass, "
          f"{len(used)} different instructions used")
