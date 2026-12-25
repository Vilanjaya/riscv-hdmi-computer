"""A simple software RISC-V, used to work out what the real one should print."""
from screen import Screen


def signed(value, bits=32):
    value &= (1 << bits) - 1
    return value - (1 << bits) if value >> (bits - 1) else value


ALU = {
    "add":  lambda a, b: a + b,
    "sub":  lambda a, b: a - b,
    "sll":  lambda a, b: a << (b & 31),
    "slt":  lambda a, b: int(signed(a) < signed(b)),
    "sltu": lambda a, b: int(a < b),
    "xor":  lambda a, b: a ^ b,
    "srl":  lambda a, b: a >> (b & 31),
    "sra":  lambda a, b: signed(a) >> (b & 31),
    "or":   lambda a, b: a | b,
    "and":  lambda a, b: a & b,
}
ALU_NAMES = ["add", "sll", "slt", "sltu", "xor", "srl", "or", "and"]
COMPARE = {
    "beq":  lambda a, b: a == b,
    "bne":  lambda a, b: a != b,
    "blt":  lambda a, b: signed(a) < signed(b),
    "bge":  lambda a, b: signed(a) >= signed(b),
    "bltu": lambda a, b: a < b,
    "bgeu": lambda a, b: a >= b,
}
BRANCH_NAMES = {0: "beq", 1: "bne", 4: "blt", 5: "bge", 6: "bltu", 7: "bgeu"}
LOAD = {0: ("lb", 1, True), 1: ("lh", 2, True), 2: ("lw", 4, True),
        4: ("lbu", 1, False), 5: ("lhu", 2, False)}
STORE = {0: ("sb", 1), 1: ("sh", 2), 2: ("sw", 4)}


def run(words, stop=b"END\n", limit=3_000_000, broken=None, screen=None, real_time=False, keys=None):
    """Run until the program prints `stop`. Returns (output, instructions, names).

    `broken` names one instruction to get wrong on purpose.
    With stop=None it runs for `limit` instructions instead.
    The timer normally moves on every time it is read, so that waiting is quick.
    `keys` is a list of bytes from the PC, which can grow while running.
    `real_time` makes it follow the speed of the real processor. It can also be
    the number of instructions per millisecond, to make time pass faster.
    """
    ram = bytearray(32768)
    for i, word in enumerate(words):
        ram[4 * i:4 * i + 4] = word.to_bytes(4, "little")
    x, pc, out, used = [0] * 32, 0, bytearray(), set()
    screen = screen or Screen()
    timer = 0
    per_ms = 5900 if real_time is True else real_time

    for count in range(1, limit):
        ins = int.from_bytes(ram[pc:pc + 4], "little")
        opcode, rd, f3 = ins & 127, ins >> 7 & 31, ins >> 12 & 7
        a, b = x[ins >> 15 & 31], x[ins >> 20 & 31]
        imm = signed(ins >> 20, 12)
        next_pc, value, name = pc + 4, None, None

        if opcode in (0x33, 0x13):
            alt = ins >> 30 & 1
            name = ALU_NAMES[f3]
            if alt and f3 == 5:
                name = "sra"
            if alt and f3 == 0 and opcode == 0x33:
                name = "sub"
            value = ALU[name](a, b if opcode == 0x33 else imm & 0xFFFFFFFF)
            if opcode == 0x13:
                name += "i"
        elif opcode == 0x37:
            name, value = "lui", ins & 0xFFFFF000
        elif opcode == 0x17:
            name, value = "auipc", pc + (ins & 0xFFFFF000)
        elif opcode == 0x6F:
            offset = (ins >> 31) << 20 | (ins >> 12 & 255) << 12 | (ins >> 20 & 1) << 11 | (ins >> 21 & 1023) << 1
            name, value, next_pc = "jal", pc + 4, pc + signed(offset, 21)
        elif opcode == 0x67:
            name, value, next_pc = "jalr", pc + 4, (a + imm) & 0xFFFFFFFE
        elif opcode == 0x63:
            offset = (ins >> 31) << 12 | (ins >> 7 & 1) << 11 | (ins >> 25 & 63) << 5 | (ins >> 8 & 15) << 1
            name = BRANCH_NAMES[f3]
            if COMPARE[name](a, b) != (name == broken):
                next_pc = pc + signed(offset, 13)
        elif opcode == 0x03:
            name, size, is_signed = LOAD[f3]
            address = (a + imm) & 0xFFFFFFFF
            if address % size:
                raise RuntimeError(f"misaligned load at {pc:#x}")
            device = address >> 28
            if device == 5:
                timer = count // per_ms if real_time else timer + 1
                value = timer
                screen.look()
            elif device == 6:
                value = screen.checksum()
            elif device == 1 and address & 4:
                value = 256 + keys.pop(0) if keys else 0
            elif device:
                value = 0                       # the serial port is never busy
            else:
                value = int.from_bytes(ram[address:address + size], "little")
                value = signed(value, 8 * size) if is_signed else value
        elif opcode == 0x23:
            name, size = STORE[f3]
            address = (a + signed((ins >> 25) << 5 | rd, 12)) & 0xFFFFFFFF
            if address % size:
                raise RuntimeError(f"misaligned store at {pc:#x}")
            if address >> 28 == 1:
                out.append(b & 255)
                if stop and out.endswith(stop):
                    return bytes(out), count, used
            elif address >> 28 == 3:
                screen.write((address & 0x3FFF) >> 2, b ^ (name == broken))
            elif address >> 28 == 2:
                screen.leds.append(b & 7)
            elif address >> 28 == 4:
                screen.top_row = b & 31
            elif address >> 28 == 0:
                data = b ^ (name == broken)
                ram[address:address + size] = (data & (1 << 8 * size) - 1).to_bytes(size, "little")
        elif opcode == 0x0F:
            name = "fence"
        else:
            raise RuntimeError(f"unknown instruction {ins:08x} at {pc:#x}")

        used.add(name)
        if value is not None and rd:
            x[rd] = (value ^ (name == broken)) & 0xFFFFFFFF
        pc = next_pc
    if stop is None:
        return bytes(out), count, used
    raise RuntimeError("the program never finished")
