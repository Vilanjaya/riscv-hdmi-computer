# LEDs: moves a light back and forth on the board, and shows it on the screen.
.include "hardware.s"

.equ ON,  0x0C01              # a red block
.equ OFF, 0x0801              # a dark grey block

start:
    li   a2, 0x0700
    call clear_screen
    li   a0, SCREEN + 11 * ROW + 4 * 30
    la   a1, title
    li   a2, 0x0F00
    call put_string

again:
    la   s0, patterns
next_pattern:
    lw   s1, 0(s0)
    beqz s1, again
    li   t0, LEDS
    sw   s1, 0(t0)

    li   t0, SCREEN + 14 * ROW + 4 * 35
    li   t1, 3                # three lamps, one for each bit
lamp:
    andi t2, s1, 1
    li   t3, ON
    bnez t2, draw_lamp
    li   t3, OFF
draw_lamp:
    sw   t3, 0(t0)
    sw   t3, 4(t0)
    srli s1, s1, 1
    addi t0, t0, 16
    addi t1, t1, -1
    bnez t1, lamp

    li   a0, 150
    call wait_ms
    addi s0, s0, 4
    j    next_pattern

title:    .asciz "Watch the board LEDs"
patterns: .word 1, 2, 4, 2, 0     # 0 marks the end

.include "lib.s"
