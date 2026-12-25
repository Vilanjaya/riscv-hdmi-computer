# Typewriter: shows what you type on the PC. Enter and backspace work, and
# the screen scrolls when it is full.
.include "hardware.s"

.equ PAPER,  0x0F00
.equ CURSOR, 0x0A00 + 32 + 128    # a space with its colours swapped

# s0 row   s1 column   s2 row shown at the top
start:
    li   a2, PAPER
    call clear_screen
    li   s0, 0
    li   s1, 0
    li   s2, 0

next_key:
    call cell_address
    li   t0, CURSOR
    sw   t0, 0(a0)
    call get_key
    mv   s3, a0
    call cell_address         # take the cursor away again
    li   t0, PAPER + 32
    sw   t0, 0(a0)

    li   t0, 13
    beq  s3, t0, enter
    li   t0, 10
    beq  s3, t0, enter
    li   t0, 8
    beq  s3, t0, backspace
    li   t0, 127
    beq  s3, t0, backspace
    li   t0, 32               # ignore anything that is not a character
    bltu s3, t0, next_key
    li   t0, 127
    bgeu s3, t0, next_key

    li   t0, PAPER
    or   t0, t0, s3
    sw   t0, 0(a0)
    addi s1, s1, 1
    li   t0, 80
    bne  s1, t0, next_key
    call new_line
    j    next_key

enter:
    call new_line
    j    next_key

backspace:
    beqz s1, next_key
    addi s1, s1, -1
    j    next_key


# Moves to the next row. The screen is a loop of 30 rows, so when the next row
# is the one at the top, show everything one row higher and clear that row.
new_line:
    li   s1, 0
    addi s0, s0, 1
    li   t0, 30
    bne  s0, t0, row_ready
    li   s0, 0
row_ready:
    bne  s0, s2, new_line_done
    addi s2, s2, 1
    bne  s2, t0, top_ready
    li   s2, 0
top_ready:
    li   t0, TOP_ROW
    sw   s2, 0(t0)
    mv   t3, ra
    call cell_address
    mv   ra, t3
    li   t0, PAPER + 32
    addi t1, a0, ROW
clear_row:
    sw   t0, 0(a0)
    addi a0, a0, 4
    bne  a0, t1, clear_row
new_line_done:
    ret

# a0 = address of the cell at row s0, column s1
cell_address:
    slli t0, s0, 8            # row * 320 = row * 256 + row * 64
    slli t1, s0, 6
    add  t0, t0, t1
    slli t1, s1, 2
    add  t0, t0, t1
    li   a0, SCREEN
    add  a0, a0, t0
    ret

.include "lib.s"
