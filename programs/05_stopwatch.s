# Stopwatch with large digits. Space starts and stops it, R sets it to zero.
.include "hardware.s"

.equ LIT,   0x0A01            # a lime block
.equ UNLIT, 0x0001            # a black block
.equ PLACE, SCREEN + 9 * ROW + 4 * 16

# s0 1 if running    s1 milliseconds measured   s2 time when last looked
# s3 tenths of a second on the screen           s4 what is left to show
start:
    li   a2, 0x0700
    call clear_screen
    li   a0, SCREEN + 4 * ROW + 4 * 35
    la   a1, title
    li   a2, 0x0F00
    call put_string
    li   a0, SCREEN + 23 * ROW + 4 * 25
    la   a1, help
    li   a2, 0x0700
    call put_string

    li   t0, LIT              # the colon and the dot never change
    li   t1, PLACE
    sw   t0, 2 * ROW + 4 * 17(t1)
    sw   t0, 2 * ROW + 4 * 18(t1)
    sw   t0, 4 * ROW + 4 * 17(t1)
    sw   t0, 4 * ROW + 4 * 18(t1)
    li   t1, PLACE + 9 * ROW
    sw   t0, 4 * 37(t1)
    sw   t0, 4 * 38(t1)

    li   s0, 0
    li   s1, 0
    li   s3, -1               # so that the first time is always drawn
    li   t0, TIMER
    lw   s2, 0(t0)

loop:
    li   t0, TIMER
    lw   t1, 0(t0)
    beqz s0, not_running
    sub  t2, t1, s2
    add  s1, s1, t2
not_running:
    mv   s2, t1

    mv   a1, s1
    li   a4, 100
    call divide
    beq  a1, s3, check_keys
    mv   s3, a1

    # Show the digits from right to left, dividing by 10 (or 6 for tens of seconds)
    li   a4, 10
    li   a0, PLACE + 4 * 40
    call next_digit
    li   a4, 10
    li   a0, PLACE + 4 * 28
    call next_digit
    li   a4, 6
    li   a0, PLACE + 4 * 20
    call next_digit
    li   a4, 10
    li   a0, PLACE + 4 * 8
    call next_digit
    li   a4, 10
    li   a0, PLACE
    call next_digit

check_keys:
    call read_key
    li   t0, 32
    beq  a0, t0, start_or_stop
    ori  a0, a0, 32           # small letters and capitals both work
    li   t0, 114
    bne  a0, t0, loop
    li   s1, 0
    j    loop
start_or_stop:
    xori s0, s0, 1
    j    loop


# Divides a1 by a4 and draws the remainder as a large digit at a0.
# Each digit is 3 x 5 squares, and each square is two cells wide and high.
next_digit:
    mv   t5, ra
    call divide
    mv   ra, t5
    la   t0, digits
    slli t1, a6, 2
    add  t0, t0, t1
    lw   t0, 0(t0)
    slli t0, t0, 17           # put the first square in the top bit
    li   t1, 5
digit_row:
    li   t2, 3
digit_square:
    li   t3, LIT
    blt  t0, x0, square_ready
    li   t3, UNLIT
square_ready:
    sw   t3, 0(a0)
    sw   t3, 4(a0)
    sw   t3, ROW(a0)
    sw   t3, ROW + 4(a0)
    slli t0, t0, 1
    addi a0, a0, 8
    addi t2, t2, -1
    bnez t2, digit_square
    addi a0, a0, 2 * ROW - 24
    addi t1, t1, -1
    bnez t1, digit_row
    ret

# 15 squares for each digit, from the top left to the bottom right
digits: .word 0x7B6F, 0x2C97, 0x73E7, 0x73CF, 0x5BC9
        .word 0x79CF, 0x79EF, 0x7249, 0x7BEF, 0x7BCF

title: .asciz "Stopwatch"
help:  .asciz "Space: start or stop   R: zero"

.include "lib.s"
