# Mandelbrot: draws the famous fractal. Any key draws it in other colours.
#
# For each cell, z starts at 0 and z = z * z + c is repeated. The colour shows
# how many repeats it takes for z to become large. Numbers are "fixed point":
# 4096 means 1.0, so after multiplying two of them we divide by 4096.
.include "hardware.s"

.equ LEFT,   -9000            # about -2.2
.equ TOP,    -4756            # about -1.16
.equ ACROSS, 164              # 0.04 for each column
.equ DOWN,   328              # 0.08 for each row, because cells are tall
.equ REPEATS, 48

# s0 cell            s1 cx      s2 cy     s3 zx   s4 zy   s5 repeats
# s6 colour change   s7 zx*zx   s8 zy*zy  s9 columns left
start:
    li   a2, 0x0700
    call clear_screen
    li   s6, 0

draw:
    li   s0, SCREEN
    li   s2, TOP
next_row:
    li   s1, LEFT
    li   s9, 80
next_cell:
    li   s3, 0
    li   s4, 0
    li   s5, 0
repeat:
    mv   a0, s3
    call square
    mv   s7, a1
    mv   a0, s4
    call square
    mv   s8, a1
    add  t0, s7, s8           # stop when the distance is over 2 (squared: 4)
    li   t1, 4 * 4096
    blt  t1, t0, escaped

    # zy = 2 * zx * zy + cy, multiplying without signs first
    xor  t5, s3, s4           # negative if just one of them is
    mv   a0, s3
    call size
    mv   a1, a0
    mv   a0, s4
    call size
    mv   a4, a0
    call multiply
    srli a1, a1, 11           # divide by 4096, times 2
    bge  t5, x0, sign_ready
    sub  a1, x0, a1
sign_ready:
    add  s4, a1, s2
    sub  s3, s7, s8           # zx = zx * zx - zy * zy + cx
    add  s3, s3, s1

    addi s5, s5, 1
    li   t0, REPEATS
    bne  s5, t0, repeat
    li   t1, 0x0001           # never became large: black
    j    draw_cell

escaped:
    add  t0, s5, s6
    andi t0, t0, 7            # the bright colours, 8 to 15
    addi t0, t0, 8
    slli t0, t0, 8
    ori  t1, t0, 1
draw_cell:
    sw   t1, 0(s0)
    addi s0, s0, 4
    addi s1, s1, ACROSS
    addi s9, s9, -1
    bnez s9, next_cell
    addi s2, s2, DOWN
    li   t0, SCREEN + 30 * ROW
    bne  s0, t0, next_row

    li   a0, 46               # tell the PC that the picture is finished
    call send
    call get_key
    addi s6, s6, 1
    j    draw


# a0 = a0 without its sign
size:
    bge  a0, x0, size_done
    sub  a0, x0, a0
size_done:
    ret

# a1 = a0 * a0 / 4096
square:
    mv   t6, ra
    call size
    mv   a1, a0
    mv   a4, a0
    call multiply
    srli a1, a1, 12
    jalr x0, 0(t6)

.include "lib.s"
