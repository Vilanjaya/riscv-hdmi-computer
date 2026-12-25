"""A small RV32I assembler.

    python tools/asm.py program.s                builds it into the FPGA design
    python tools/asm.py program.s program.load   makes a file to send over USB
"""
import re
import sys
from pathlib import Path

NAMES = ("zero ra sp gp tp t0 t1 t2 s0 s1 a0 a1 a2 a3 a4 a5 a6 a7 "
         "s2 s3 s4 s5 s6 s7 s8 s9 s10 s11 t3 t4 t5 t6").split()
REGS = {name: i for i, name in enumerate(NAMES)}
REGS.update({f"x{i}": i for i in range(32)})
REGS["fp"] = 8

# name: (funct3, funct7)
R_TYPE = {"add": (0, 0), "sub": (0, 32), "sll": (1, 0), "slt": (2, 0), "sltu": (3, 0),
          "xor": (4, 0), "srl": (5, 0), "sra": (5, 32), "or": (6, 0), "and": (7, 0)}
I_TYPE = {"addi": 0, "slti": 2, "sltiu": 3, "xori": 4, "ori": 6, "andi": 7}
SHIFTS = {"slli": (1, 0), "srli": (5, 0), "srai": (5, 32)}
LOADS = {"lb": 0, "lh": 1, "lw": 2, "lbu": 4, "lhu": 5}
STORES = {"sb": 0, "sh": 1, "sw": 2}
BRANCHES = {"beq": 0, "bne": 1, "blt": 4, "bge": 5, "bltu": 6, "bgeu": 7}


def check(value, low, high, what):
    if not low <= value <= high:
        raise ValueError(f"{what} {value} is out of range")
    return value


def i_format(imm, rs1, funct3, rd, opcode):
    check(imm, -2048, 2047, "immediate")
    return (imm & 0xFFF) << 20 | rs1 << 15 | funct3 << 12 | rd << 7 | opcode


def calculate(text, symbols):
    """Works out numbers and sums such as SCREEN + 4 * 80."""
    return int(eval(text, {"__builtins__": {}}, symbols))


def expand(op, args, constants):
    """Turn shorthand such as li and j into real instructions."""
    if op == "nop":
        return [("addi", ["x0", "x0", "0"])]
    if op == "mv":
        return [("addi", [args[0], args[1], "0"])]
    if op == "j":
        return [("jal", ["x0", args[0]])]
    if op == "call":
        return [("jal", ["ra", args[0]])]
    if op == "ret":
        return [("jalr", ["x0", "0(ra)"])]
    if op == "beqz":
        return [("beq", [args[0], "x0", args[1]])]
    if op == "bnez":
        return [("bne", [args[0], "x0", args[1]])]
    if op == "la":
        return [("lui", [args[0], f"%hi({args[1]})"]),
                ("addi", [args[0], args[0], f"%lo({args[1]})"])]
    if op == "li":
        value = calculate(args[1], constants) & 0xFFFFFFFF
        signed = value - (1 << 32) if value >> 31 else value
        if -2048 <= signed <= 2047:
            return [("addi", [args[0], "x0", str(signed)])]
        return [("lui", [args[0], f"%hi({value})"]),
                ("addi", [args[0], args[0], f"%lo({value})"])]
    return [(op, args)]


def encode(op, args, pc, labels):
    def reg(text):
        return REGS[text]

    def value(text):
        part = re.fullmatch(r"%(hi|lo)\((.+)\)", text)
        if part:
            number = value(part[2]) & 0xFFFFFFFF
            low = (number & 0xFFF) - (0x1000 if number & 0x800 else 0)
            return low if part[1] == "lo" else ((number - low) >> 12) & 0xFFFFF
        return calculate(text, labels)

    def memory(text):                       # "8(sp)" -> 8, 2
        offset, base = re.fullmatch(r"(.*)\((\w+)\)", text).groups()
        return value(offset or "0"), reg(base)

    if op in R_TYPE:
        funct3, funct7 = R_TYPE[op]
        rd, rs1, rs2 = map(reg, args)
        return funct7 << 25 | rs2 << 20 | rs1 << 15 | funct3 << 12 | rd << 7 | 0x33
    if op in I_TYPE:
        return i_format(value(args[2]), reg(args[1]), I_TYPE[op], reg(args[0]), 0x13)
    if op in SHIFTS:
        funct3, funct7 = SHIFTS[op]
        amount = check(value(args[2]), 0, 31, "shift")
        return funct7 << 25 | amount << 20 | reg(args[1]) << 15 | funct3 << 12 | reg(args[0]) << 7 | 0x13
    if op in LOADS:
        offset, base = memory(args[1])
        return i_format(offset, base, LOADS[op], reg(args[0]), 0x03)
    if op == "jalr":
        offset, base = memory(args[1])
        return i_format(offset, base, 0, reg(args[0]), 0x67)
    if op in STORES:
        offset, base = memory(args[1])
        offset = check(offset, -2048, 2047, "offset") & 0xFFF
        return (offset >> 5) << 25 | reg(args[0]) << 20 | base << 15 | STORES[op] << 12 | (offset & 31) << 7 | 0x23
    if op in BRANCHES:
        d = check(value(args[2]) - pc, -4096, 4094, "branch distance")
        return ((d >> 12 & 1) << 31 | (d >> 5 & 63) << 25 | reg(args[1]) << 20 | reg(args[0]) << 15 |
                BRANCHES[op] << 12 | (d >> 1 & 15) << 8 | (d >> 11 & 1) << 7 | 0x63)
    if op == "jal":
        d = check(value(args[1]) - pc, -(1 << 20), (1 << 20) - 2, "jump distance")
        return ((d >> 20 & 1) << 31 | (d >> 1 & 1023) << 21 | (d >> 11 & 1) << 20 |
                (d >> 12 & 255) << 12 | reg(args[0]) << 7 | 0x6F)
    if op in ("lui", "auipc"):
        return check(value(args[1]), 0, 0xFFFFF, "immediate") << 12 | reg(args[0]) << 7 | (0x37 if op == "lui" else 0x17)
    if op == ".word":
        return value(args[0]) & 0xFFFFFFFF
    fixed = {"fence": 0x0FF0000F, "ecall": 0x73, "ebreak": 0x00100073}
    if op in fixed:
        return fixed[op]
    raise ValueError(f"unknown instruction {op}")


def assemble(source, folder=None):
    """Returns the program as a list of 32 bit words."""
    if folder:                              # .include "file.s"
        source = re.sub(r'^\s*\.include "(.+)"', lambda m: Path(folder, m[1]).read_text(), source, flags=re.M)
    labels, constants, items, pc = {}, {}, [], 0
    for number, line in enumerate(source.splitlines(), 1):
        line = line.split("#")[0].strip()
        found = re.match(r"(\w+):\s*(.*)", line)
        if found:
            if found[1] in labels:
                raise SystemExit(f"line {number}: the label {found[1]} is used twice")
            labels[found[1]] = pc
            line = found[2]
        if not line:
            continue
        op, _, rest = line.partition(" ")
        args = [a.strip() for a in rest.split(",")] if rest.strip() else []
        if op == ".equ":                    # .equ NAME, value
            constants[args[0]] = calculate(args[1], constants)
            continue
        if op == ".asciz":                  # text ending in a zero byte
            data = rest.strip().strip('"').encode() + b"\0"
            data += b"\0" * (-len(data) % 4)
            parts = [(".word", [str(int.from_bytes(data[i:i + 4], "little"))])
                     for i in range(0, len(data), 4)]
        elif op == ".space":
            parts = [(".word", ["0"])] * (int(args[0], 0) // 4)
        elif op == ".word":
            parts = [(".word", [a]) for a in args]
        else:
            parts = expand(op, args, constants)
        for part in parts:
            items.append((number, pc, *part))
            pc += 4
    labels.update(constants)
    words = []
    for number, pc, op, args in items:
        try:
            words.append(encode(op, args, pc, labels))
        except (ValueError, NameError, SyntaxError, KeyError, AttributeError, IndexError, TypeError) as error:
            raise SystemExit(f"line {number}: {op} {', '.join(args)}: {error}")
    return words


def write_hex(words, folder):
    if len(words) > 8192:
        raise SystemExit(f"program is {len(words) * 4} bytes, the limit is 32768")
    words = words + [0] * (8192 - len(words))
    for bank in range(4):
        part = words[2048 * bank:2048 * bank + 2048]
        for byte in range(4):
            text = "\n".join(f"{word >> (8 * byte) & 255:02x}" for word in part)
            Path(folder, f"ram{bank}{byte}.hex").write_text(text + "\n")


def write_load_file(words, path):
    """The bytes that src/loader.v expects."""
    if len(words) > 8192:
        raise SystemExit(f"program is {len(words) * 4} bytes, the limit is 32768")
    checksum = 0
    for word in words:
        checksum = ((checksum << 1 | checksum >> 31) + word) & 0xFFFFFFFF
    data = b"".join(word.to_bytes(4, "little") for word in [*words, checksum])
    Path(path).write_bytes(bytes([0xA5, 0x5A, 0xC3, 0x3C]) + len(words).to_bytes(2, "little") + data)


if __name__ == "__main__":
    file = Path(sys.argv[1])
    program = assemble(file.read_text(), file.parent)
    if len(sys.argv) > 2:
        write_load_file(program, sys.argv[2])
    else:
        write_hex(program, Path(__file__).parent.parent / "firmware")
    print(f"{len(program) * 4} bytes")
