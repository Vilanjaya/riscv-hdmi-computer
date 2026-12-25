# Hello: writes a message on the screen and sends it to the PC.
.include "hardware.s"

start:
    li   a2, 0x1F00           # white text on navy
    call clear_screen

    li   a0, SCREEN + 14 * ROW + 4 * 25
    la   a1, message
    li   a2, 0x1E00           # yellow text on navy
    call put_string

    la   s0, message          # now send it over USB, one letter at a time
next_letter:
    lbu  a0, 0(s0)
    beqz a0, finished
    call send
    addi s0, s0, 1
    j    next_letter
finished:
    li   a0, 10               # new line
    call send

stop:
    j    stop

message: .asciz "Hello from my RISC-V computer!"

.include "lib.s"
