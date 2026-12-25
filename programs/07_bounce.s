# Bounce: a ball that changes colour every time it hits an edge.
.include "hardware.s"

# s0 column   s1 row   s2 column step   s3 row step   s4 colour   s5 next move
start:
    li   a2, 0x0700
    call clear_screen
    li   s0, 10
    li   s1, 5
    li   s2, 1
    li   s3, 1
    li   s4, 9
    li   t0, TIMER
    lw   s5, 0(t0)

next_move:
    slli a1, s4, 8            # draw the ball: a solid block in its colour
    ori  a1, a1, 1
    call draw_ball

    addi s5, s5, 30           # wait until 30 ms after the last move
wait_for_move:
    li   t0, TIMER
    lw   t1, 0(t0)
    sub  t1, t1, s5
    blt  t1, x0, wait_for_move

    li   a1, 0x0020           # rub it out
    call draw_ball
    add  s0, s0, s2
    add  s1, s1, s3

    # At an edge, turn round and change colour. The ball is 4 cells by 2.
    beqz s0, turn_column
    li   t0, 76
    bne  s0, t0, check_row
turn_column:
    sub  s2, x0, s2
    call next_colour
check_row:
    beqz s1, turn_row
    li   t0, 28
    bne  s1, t0, next_move
turn_row:
    sub  s3, x0, s3
    call next_colour
    j    next_move

next_colour:                  # 9 to 15, the bright ones
    addi s4, s4, 1
    li   t0, 16
    bne  s4, t0, colour_ready
    li   s4, 9
colour_ready:
    ret

# Fills the 4 x 2 cells of the ball with a1
draw_ball:
    slli t0, s1, 8
    slli t1, s1, 6
    add  t0, t0, t1
    slli t1, s0, 2
    add  t0, t0, t1
    li   t1, SCREEN
    add  t0, t0, t1
    sw   a1, 0(t0)
    sw   a1, 4(t0)
    sw   a1, 8(t0)
    sw   a1, 12(t0)
    sw   a1, ROW(t0)
    sw   a1, ROW + 4(t0)
    sw   a1, ROW + 8(t0)
    sw   a1, ROW + 12(t0)
    ret

.include "lib.s"
