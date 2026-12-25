# Conway's Game of Life. Each cell lives or dies depending on its neighbours:
#   a living cell with 2 or 3 living neighbours stays alive
#   an empty cell with exactly 3 living neighbours comes alive
#
# Keys: Space stops and starts, N moves one step, R fills it at random,
#       G brings back the glider gun it starts with.
.include "hardware.s"

# The world is 80 x 29 with an empty border all round, which means that the
# cells at the edge need no special treatment.
.equ WIDTH, 82
.equ SIZE,  2544                 # 82 * 31, rounded up to whole words
.equ ALIVE, 0x0A01
.equ DEAD,  0x0001

# s0 world now       s1 world being made    s2 generation   s3 1 if running
# s4 next step time  s5 random number
start:
    li   sp, 0x8000           # the stack starts at the end of memory
    li   s3, 1
    li   s5, 0x1234
    li   a2, 0x1F00
    call clear_screen
    li   a0, SCREEN + 4 * 2
    la   a1, title
    call put_string

gun:
    call empty_world
    # Copy the pattern. Each line of it is text, with O for a living cell
    la   t0, pattern
    addi t1, s0, 5 * WIDTH + 5
    mv   t2, t1
copy_letter:
    lbu  t3, 0(t0)
    addi t0, t0, 1
    beqz t3, begin
    li   t4, 47               # a slash ends each line
    bne  t3, t4, same_line
    addi t1, t1, WIDTH
    mv   t2, t1
    j    copy_letter
same_line:
    li   t4, 79
    bne  t3, t4, no_cell
    li   t4, 1
    sb   t4, 0(t2)
no_cell:
    addi t2, t2, 1
    j    copy_letter

random_world:
    call empty_world
    li   t0, TIMER
    lw   t0, 0(t0)
    slli t0, t0, 4
    xor  s5, s5, t0
    ori  s5, s5, 1
    addi t0, s0, WIDTH + 1
    li   t1, 29
random_row:
    li   t2, 80
random_cell:
    slli t3, s5, 13
    xor  s5, s5, t3
    srli t3, s5, 17
    xor  s5, s5, t3
    slli t3, s5, 5
    xor  s5, s5, t3
    andi t3, s5, 3            # one cell in four is alive
    bnez t3, leave_empty
    li   t3, 1
    sb   t3, 0(t0)
leave_empty:
    addi t0, t0, 1
    addi t2, t2, -1
    bnez t2, random_cell
    addi t0, t0, 2
    addi t1, t1, -1
    bnez t1, random_row

begin:
    li   s2, 0
    call draw_world
    li   t0, TIMER
    lw   s4, 0(t0)
    addi s4, s4, 500

loop:
    call read_key
    li   t0, 32
    beq  a0, t0, stop_or_start
    ori  a0, a0, 32
    li   t0, 110              # n
    beq  a0, t0, one_step
    li   t0, 114              # r
    beq  a0, t0, random_world
    li   t0, 103              # g
    beq  a0, t0, gun
    beqz s3, loop
    li   t0, TIMER
    lw   t1, 0(t0)
    sub  t2, t1, s4
    blt  t2, x0, loop
    addi s4, t1, 60
    call step
    j    loop
one_step:
    call step
    j    loop
stop_or_start:
    xori s3, s3, 1
    j    loop


# Works out the next generation in the other world, then swaps them
step:
    addi sp, sp, -4
    sw   ra, 0(sp)
    addi t0, s0, WIDTH + 1
    addi t1, s1, WIDTH + 1
    li   t2, 29
step_row:
    li   t3, 80
step_cell:
    lbu  a0, -83(t0)          # count the eight neighbours
    lbu  a1, -82(t0)
    add  a0, a0, a1
    lbu  a1, -81(t0)
    add  a0, a0, a1
    lbu  a1, -1(t0)
    add  a0, a0, a1
    lbu  a1, 1(t0)
    add  a0, a0, a1
    lbu  a1, 81(t0)
    add  a0, a0, a1
    lbu  a1, 82(t0)
    add  a0, a0, a1
    lbu  a1, 83(t0)
    add  a0, a0, a1
    lbu  a1, 0(t0)
    or   a0, a0, a1           # 3, or 2 with a living cell, both become 3
    xori a0, a0, 3
    sltiu a0, a0, 1           # 1 if it was 3
    sb   a0, 0(t1)
    addi t0, t0, 1
    addi t1, t1, 1
    addi t3, t3, -1
    bnez t3, step_cell
    addi t0, t0, 2            # skip the border
    addi t1, t1, 2
    addi t2, t2, -1
    bnez t2, step_row

    mv   t0, s0
    mv   s0, s1
    mv   s1, t0
    addi s2, s2, 1
    call draw_world
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret


draw_world:
    addi sp, sp, -4
    sw   ra, 0(sp)
    addi t0, s0, WIDTH + 1
    li   t1, SCREEN + ROW
    li   t2, 29
draw_row:
    li   t3, 80
draw_cell:
    lbu  t4, 0(t0)
    li   t5, DEAD
    beqz t4, draw_it
    li   t5, ALIVE
draw_it:
    sw   t5, 0(t1)
    addi t0, t0, 1
    addi t1, t1, 4
    addi t3, t3, -1
    bnez t3, draw_cell
    addi t0, t0, 2
    addi t2, t2, -1
    bnez t2, draw_row
    li   a0, SCREEN + 4 * 72
    mv   a1, s2
    li   a2, 0x1E00
    li   a3, 6
    call put_number
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret


# Clears both worlds, and makes s0 the one in use
empty_world:
    la   s0, world_a
    la   s1, world_b
    mv   t0, s0
    li   t1, 2 * SIZE
    add  t1, t0, t1
empty_cell:
    sb   x0, 0(t0)
    addi t0, t0, 1
    bne  t0, t1, empty_cell
    ret

title:   .asciz "GAME OF LIFE   Space: stop/go  N: step  R: random  G: gun  Generation"

# Gosper's glider gun, the first pattern found that grows for ever
pattern:
    .asciz "........................O.........../......................O.O.........../............OO......OO............OO/...........O...O....OO............OO/OO........O.....O...OO............../OO........O...O.OO....O.O.........../..........O.....O.......O.........../...........O...O..................../............OO......................"

world_a: .space 2544
world_b: .space 2544

.include "lib.s"
