# Colours: every character and every pair of colours the screen can show.
.include "hardware.s"

start:
    li   a2, 0x0700
    call clear_screen
    li   a0, SCREEN + 2 * ROW + 4 * 4
    la   a1, characters_title
    li   a2, 0x0B00
    call put_string
    li   a0, SCREEN + 2 * ROW + 4 * 44
    la   a1, colours_title
    call put_string

    # 128 characters in rows of 16
    li   s0, 0
next_character:
    srli t0, s0, 4            # row
    slli t1, t0, 9            # two rows down for each: 640 = 512 + 128
    slli t2, t0, 7
    add  t1, t1, t2
    andi t0, s0, 15           # column, two cells for each
    slli t0, t0, 3
    add  t1, t1, t0
    li   t0, SCREEN + 5 * ROW + 4 * 4
    add  t1, t1, t0
    li   t0, 0x0E00
    or   t0, t0, s0
    sw   t0, 0(t1)
    addi s0, s0, 1
    li   t0, 128
    bne  s0, t0, next_character

    # 256 colour pairs: the background changes downwards, the text across
    li   s0, 0
    li   s1, SCREEN + 5 * ROW + 4 * 44
next_colour:
    slli t0, s0, 8
    ori  t1, t0, 65           # A
    sw   t1, 0(s1)
    ori  t1, t0, 97           # a
    sw   t1, 4(s1)
    addi s1, s1, 8
    addi s0, s0, 1
    andi t0, s0, 15
    bnez t0, same_row
    addi s1, s1, ROW - 16 * 8
same_row:
    li   t0, 256
    bne  s0, t0, next_colour

stop:
    j    stop

characters_title: .asciz "All 128 characters"
colours_title:    .asciz "All 256 colour pairs"

.include "lib.s"
