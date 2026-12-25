# Snake. Steer with W, A, S and D sent from the PC (tools/run.ps1 -Play also
# turns the arrow keys into these).
#
# The board is 40 squares wide and 28 high, and each square is two cells wide
# so that it looks square. A position is one number: row * 40 + column.

.equ SCREEN, 0x30000000
.equ TIMER,  0x50000000
.equ ROW,    4 * 80
.equ BOARD,  SCREEN + 2 * ROW     # the board starts on the third row
.equ SIZE,   40 * 28

# What is on each square of the grid
.equ EMPTY,  0
.equ SOLID,  1                    # wall or snake
.equ FOOD,   2

# How squares look: colour * 256 + character 1, a solid block
.equ LOOK_EMPTY, 0x0001
.equ LOOK_WALL,  0x0801
.equ LOOK_BODY,  0x0201
.equ LOOK_HEAD,  0x0A01
.equ LOOK_FOOD,  0x0C01

.equ TITLE,   0x1F00
.equ NUMBERS, 0x1E00
.equ HELP,    0x0700
.equ MESSAGE, 0x4F00

# s0 position of the head     s1 best score         s2 direction to go next
# s3 direction last moved     s4 squares to grow    s5 end of the trail (head)
# s6 start of trail (tail)    s7 score              s8 time of the next step
# s9 random number            s10 position of food
#
# A direction is what to add to a position: 1, -1, 40 or -40.
# The trail remembers every square of the snake, in a loop of 1024 entries.

start:
    li   sp, 0x8000
    li   s1, 0
    li   s9, 0x2026
    call new_board
    la   a1, start_text
    call message_and_wait

play:
    call new_board
    call place_food
    li   t0, TIMER
    lw   s8, 0(t0)

next_step:
    # Every point makes it 3 ms faster, down to 60 ms per step
    slli t0, s7, 1
    add  t0, t0, s7
    li   t1, 130
    sub  t1, t1, t0
    li   t2, 60
    bge  t1, t2, speed_ready
    mv   t1, t2
speed_ready:
    add  s8, s8, t1

    # Tell the PC where everything is
    mv   a1, s0
    call send_hex
    mv   a1, s10
    call send_hex
    mv   a1, s7
    call send_hex
    li   a0, 10
    call send

wait_for_step:
    call read_key
    beqz a0, no_key
    call steer
no_key:
    li   t0, TIMER
    lw   t1, 0(t0)
    sub  t1, t1, s8
    blt  t1, x0, wait_for_step

    # Find what is in front of the snake
    mv   s3, s2
    add  s0, s0, s2
    la   t0, grid
    add  t0, t0, s0
    lbu  t1, 0(t0)
    li   t2, FOOD
    bne  t1, t2, not_food
    addi s7, s7, 1
    addi s4, s4, 3
    call show_score
    call move_head
    call place_food
    j    next_step

not_food:
    # Move the tail first, because the head may go where the tail was
    beqz s4, move_tail
    addi s4, s4, -1
    j    check_crash
move_tail:
    mv   a0, s6
    call trail_address
    lhu  a0, 0(a0)
    li   a1, EMPTY
    li   a2, LOOK_EMPTY
    call set_square
    addi s6, s6, 1
check_crash:
    la   t0, grid
    add  t0, t0, s0
    lbu  t1, 0(t0)
    bnez t1, game_over
    call move_head
    j    next_step

game_over:
    bgeu s1, s7, no_record
    mv   s1, s7
    call show_score
no_record:
    # Wait a moment, so that a late key press does not start a new game
    li   t0, TIMER
    lw   t1, 0(t0)
    addi t1, t1, 700
game_over_pause:
    lw   t2, 0(t0)
    bltu t2, t1, game_over_pause
    call read_key
    la   a1, over_text
    call message_and_wait
    j    play


# Changes direction for the key in a0, unless the snake would turn back on itself
steer:
    ori  a0, a0, 32               # makes capital letters small
    li   t1, 1
    li   t0, 100                  # d
    beq  a0, t0, steer_known
    li   t1, -1
    li   t0, 97                   # a
    beq  a0, t0, steer_known
    li   t1, 40
    li   t0, 115                  # s
    beq  a0, t0, steer_known
    li   t1, -40
    li   t0, 119                  # w
    beq  a0, t0, steer_known
    ret
steer_known:
    add  t2, t1, s3               # opposite directions add up to zero
    beqz t2, steer_done
    mv   s2, t1
steer_done:
    ret


# Draws the head at s0, and turns the old head into body
move_head:
    addi sp, sp, -4
    sw   ra, 0(sp)
    sub  a0, s0, s3
    li   a1, SOLID
    li   a2, LOOK_BODY
    call set_square
    call add_head
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret

# Draws the head at s0 and adds it to the trail
add_head:
    addi sp, sp, -4
    sw   ra, 0(sp)
    mv   a0, s5
    call trail_address
    sh   s0, 0(a0)
    addi s5, s5, 1
    mv   a0, s0
    li   a1, SOLID
    li   a2, LOOK_HEAD
    call set_square
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret

# Turns the trail entry number in a0 into its address
trail_address:
    andi a0, a0, 1023
    slli a0, a0, 1
    la   t0, trail
    add  a0, a0, t0
    ret


# Puts food on a random empty square
place_food:
    addi sp, sp, -4
    sw   ra, 0(sp)
try_square:
    slli t0, s9, 13               # xorshift random numbers
    xor  s9, s9, t0
    srli t0, s9, 17
    xor  s9, s9, t0
    slli t0, s9, 5
    xor  s9, s9, t0
    srli s10, s9, 21              # 0 to 2047
    li   t0, SIZE
    bgeu s10, t0, try_square
    la   t0, grid
    add  t0, t0, s10
    lbu  t0, 0(t0)
    bnez t0, try_square
    mv   a0, s10
    li   a1, FOOD
    li   a2, LOOK_FOOD
    call set_square
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret


# Sets the square at position a0 to a1 in the grid, and draws it as a2
set_square:
    la   t0, grid
    add  t0, t0, a0
    sb   a1, 0(t0)
    slli t0, a0, 3                # two cells of four bytes each
    li   t1, BOARD
    add  t0, t0, t1
    sw   a2, 0(t0)
    sw   a2, 4(t0)
    ret


# Draws an empty board with a short snake, ready to play
new_board:
    addi sp, sp, -8
    sw   ra, 0(sp)
    sw   s0, 4(sp)

    li   t0, SCREEN               # title bar and help line
    li   t1, SCREEN + ROW
    li   t2, SCREEN + 2 * ROW
    li   t3, TITLE + 32
clear_title:
    sw   t3, 0(t0)
    addi t0, t0, 4
    bne  t0, t1, clear_title
    li   t3, HELP + 32
clear_help:
    sw   t3, 0(t0)
    addi t0, t0, 4
    bne  t0, t2, clear_help
    li   a0, SCREEN + 4 * 2
    la   a1, title_text
    li   a2, TITLE
    call put_string
    li   a0, SCREEN + ROW + 4 * 2
    la   a1, help_text
    li   a2, HELP
    call put_string

    li   s0, 0                    # empty every square
empty_square:
    mv   a0, s0
    li   a1, EMPTY
    li   a2, LOOK_EMPTY
    call set_square
    addi s0, s0, 1
    li   t0, SIZE
    bne  s0, t0, empty_square

    li   s0, 0                    # top and bottom walls
wall_across:
    mv   a0, s0
    li   a1, SOLID
    li   a2, LOOK_WALL
    call set_square
    li   t0, SIZE - 40
    add  a0, s0, t0
    call set_square
    addi s0, s0, 1
    li   t0, 40
    bne  s0, t0, wall_across

    li   s0, 0                    # left and right walls
wall_down:
    mv   a0, s0
    li   a1, SOLID
    li   a2, LOOK_WALL
    call set_square
    addi a0, s0, 39
    call set_square
    addi s0, s0, 40
    li   t0, SIZE
    bne  s0, t0, wall_down

    li   s0, 14 * 40 + 8
    li   s2, 1
    li   s3, 1
    li   s4, 4
    li   s5, 0
    li   s6, 0
    li   s7, 0
    call show_score
    call add_head
    lw   ra, 0(sp)
    addi sp, sp, 8
    ret


show_score:
    addi sp, sp, -4
    sw   ra, 0(sp)
    li   a0, SCREEN + 4 * 58
    mv   a1, s7
    li   a2, NUMBERS
    li   a3, 4
    call put_number
    li   a0, SCREEN + 4 * 73
    mv   a1, s1
    call put_number
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret


# Shows the text at a1 in the middle of the board and waits for a key
message_and_wait:
    addi sp, sp, -4
    sw   ra, 0(sp)
    li   a0, SCREEN + 10 * ROW + 4 * 21
    li   a2, MESSAGE
    call put_string
wait_key:
    call read_key
    beqz a0, wait_key
    # How long the player took makes the game different every time
    li   t0, TIMER
    lw   t1, 0(t0)
    slli t1, t1, 8
    xor  s9, s9, t1
    bnez s9, random_ready
    li   s9, 1
random_ready:
    lw   ra, 0(sp)
    addi sp, sp, 4
    ret


.include "lib.s"

title_text: .asciz "SNAKE on a home made RISC-V computer              Score          Best"
help_text:  .asciz "Steer with the arrow keys or W A S D"
start_text: .asciz "        Press any key to start        "
over_text:  .asciz "  Game over!  Press any key to play   "

grid:  .space 1120
trail: .space 2048
