# RISC-V computer on a Tang Nano 9K

A small computer built from scratch in Verilog: a 32 bit RISC-V processor, a
colour text screen on HDMI, keyboard input from a PC, and a loader that runs new
programs over USB in a second or two. It comes with 11 programs, from hello world to Snake.

| Snake | Mandelbrot | Game of Life |
|---|---|---|
| ![Snake](docs/images/11_snake.png) | ![Mandelbrot](docs/images/09_mandelbrot.png) | ![Game of Life](docs/images/10_life.png) |

These pictures come from the software model, which matches the real screen exactly.

| | |
|---|---|
| Processor | RV32I, 4 or 5 clocks per instruction, 25.2 MHz |
| Memory | 32 KB |
| Screen | 80 x 30 characters, 16 colours, 640 x 480 at 60 Hz |
| FPGA | Gowin GW1NR-9C: 29% of the logic, 23 of 26 memory blocks |

## Quick start

You need a Tang Nano 9K, an HDMI monitor, a USB cable, Windows, the Gowin
Programmer and [PowerShell 7](https://github.com/PowerShell/PowerShell). Nothing has to be built.

1. **Load the computer into the FPGA.** In Gowin Programmer choose the device GW1NR-9C,
   the operation "SRAM Program" and the file `prebuilt/riscv_hdmi.fs`. Prime
   numbers appear on the monitor. This lasts until the board is unplugged.
   The embedded flash operation keeps it, but replaces what is stored there.
2. **Find the serial port.** Device Manager lists it under Ports, for example COM5.
3. **Run a program:**

       pwsh tools/run.ps1 prebuilt/programs/01_hello.load -Port COM5
       pwsh tools/run.ps1 prebuilt/programs/11_snake.load -Port COM5 -Play

   `-Play` sends your key presses to the board until you press Esc.

[All the programs, and how to write your own](programs/README.md)

## What is in each folder

| Folder | Contents |
|---|---|
| `prebuilt/` | Ready to use: the FPGA file and all the programs |
| `programs/` | Source code of the programs |
| `src/` | The hardware, in Verilog |
| `tools/` | Assembler, software model, loader and tests |
| `firmware/` | Font, test programs and the program built into the FPGA file |
| `sim/` | Test benches for the video parts |

| Hardware file | What it does |
|---|---|
| `src/top.v` | Connects everything together |
| `src/computer.v` | The processor with its memory and devices |
| `src/cpu.v` | The RISC-V processor |
| `src/ram.v` | 32 KB of memory |
| `src/loader.v` | Receives new programs, without help from the processor |
| `src/uart_rx.v`, `src/uart_tx.v` | Serial port to and from the PC |
| `src/text_screen.v` | The text screen |
| `src/video_timing.v` | Counts pixels and makes the sync pulses |
| `src/tmds_encoder.v`, `src/hdmi_out.v` | Turn colours into the HDMI signal |
| `src/frame_check.v` | Checksum of each picture, for testing |
| `src/clocks.v` | Makes the video clocks |
| `src/test_pattern.v` | The colour bars this project began with, no longer used |

## Building it yourself

Install the Gowin IDE (V1.9.11.03 Education was used) and Python 3.

    python tools/make_font.py
    python tools/asm.py programs/08_primes.s     the program that runs at power on
    gw_sh build.tcl                              makes impl/pnr/riscv_hdmi.fs

You can also open `riscv_hdmi.gprj` in the IDE.

## Testing

| Command | What it checks |
|---|---|
| `python tools/make_tests.py` | Makes the processor test program and its expected results |
| `python tools/check_tests.py` | The tests notice when an instruction is broken on purpose |
| `pwsh tools/board_test.ps1 -Port COM5` | Every instruction and the screen, on the board |
| `python tools/test_programs.py` | Every program, on the software model |
| `pwsh tools/test_board.ps1 -Port COM5` | Every program, error handling and loading, on the board |

The same programs run on the board and on a software model written in Python, and the
results must match. The board also calculates a checksum of every pixel it sends
to the monitor, so the pictures are tested too.

All of these passed on the board, and `firmware/memory_test.s` (a March C- memory
test) found no errors. That test matters: the tools' own way of joining memory
blocks gave wrong data on this chip, which is why `src/ram.v` is divided by hand.

## Limits

- The official RISC-V test suite has not been run.
- There are no interrupts, and no multiply or divide instructions.
- Programs are written in assembly. C has not been tried.
- HDMI carries a picture but no sound.
- `sim/tb_top.v` has not been run. The other two test benches pass.
- Tested on one board, with Windows 11.

## Licence

[MIT](LICENSE): use it as you like, and keep the copyright notice.
