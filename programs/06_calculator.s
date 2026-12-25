# Calculator: type a sum such as 12*34+5 and press Enter.
# It works from left to right, like a pocket calculator, with whole numbers.
# The answers are also sent to the PC.
.include "hardware.s"

.equ TYPED,  0x0F00
.equ ANSWER, 0x0A00
.equ LIMIT,  60               # longest sum

# s0 cell for the next character    s1 row
# s2 letters typed so far           s3 total      s4 sign to use next
# s5 number being read              s6 place in the text
start:
    li   a2, 0x0700
    call clear_screen
    li   a0, SCREEN + 4 * 2
    la   a1, title
    li   a2, 0x0B00
    call put_string
    li   s1, 2

new_sum:
    li   t0, 29               # start again at the top when the screen is full
    bge  s1, t0, start
    call start_of_row
    li   a0, 62               # >
    li   a2, 0x0700
    call show
    addi s0, s0, 4
    li   s2, 0

next_key:
    li   t0, TYPED + 32 + 128 # cursor
    sw   t0, 0(s0)
    call get_key
    li   t0, TYPED + 32
    sw   t0, 0(s0)
    li   t0, 13
    beq  a0, t0, work_out
    li   t0, 10
    beq  a0, t0, work_out
    li   t0, 8
    beq  a0, t0, backspace
    li   t0, 127
    beq  a0, t0, backspace

    # Accept only digits and + - * /
    li   t0, LIMIT
    beq  s2, t0, next_key
    addi t0, a0, -48
    li   t1, 10
    bltu t0, t1, accept
    li   t0, 43
    beq  a0, t0, accept
    li   t0, 45
    beq  a0, t0, accept
    li   t0, 42
    beq  a0, t0, accept
    li   t0, 47
    bne  a0, t0, next_key
accept:
    la   t0, text
    add  t0, t0, s2
    sb   a0, 0(t0)
    addi s2, s2, 1
    li   a2, TYPED
    call show
    j    next_key

backspace:
    beqz s2, next_key
    addi s2, s2, -1
    addi s0, s0, -4
    j    next_key


work_out:
    beqz s2, next_key
    la   s6, text             # mark the end of the text with a zero
    add  t0, s6, s2
    sb   x0, 0(t0)
    li   s3, 0
    li   s4, 43               # begin with 0 + the first number
    li   s5, 0
read_text:
    lbu  t0, 0(s6)
    addi s6, s6, 1
    addi t1, t0, -48
    li   t2, 10
    bgeu t1, t2, use_number
    slli t2, s5, 3            # number * 10 + digit
    slli s5, s5, 1
    add  s5, s5, t2
    add  s5, s5, t1
    j    read_text

use_number:
    mv   s7, t0               # the sign after this number
    mv   a1, s3
    mv   a4, s5
    li   t0, 43
    beq  s4, t0, do_add
    li   t0, 45
    beq  s4, t0, do_subtract
    li   t0, 42
    beq  s4, t0, do_multiply
    beqz s5, divide_by_zero
    # Divide without signs, then put the sign back. a4 is never negative
    # unless the number was too large.
    bge  a1, x0, do_divide
    sub  a1, x0, a1
    call divide
    sub  a1, x0, a1
    j    sum_ready
do_divide:
    call divide
    j    sum_ready
do_multiply:
    call multiply
    j    sum_ready
do_add:
    add  a1, a1, a4
    j    sum_ready
do_subtract:
    sub  a1, a1, a4
sum_ready:
    mv   s3, a1
    mv   s4, s7
    li   s5, 0
    bnez s7, read_text

    # Show the answer on the next row
    addi s1, s1, 1
    call start_of_row
    li   a0, 61               # =
    call answer
    addi s0, s0, 4
    bge  s3, x0, positive
    li   a0, 45
    call answer
    sub  s3, x0, s3
positive:
    # Digits come out in the wrong order, so keep them in the text buffer
    li   s2, 0
next_digit:
    mv   a1, s3
    li   a4, 10
    call divide
    mv   s3, a1
    la   t0, text
    add  t0, t0, s2
    sb   a6, 0(t0)
    addi s2, s2, 1
    bnez s3, next_digit
show_digit:
    addi s2, s2, -1
    la   t0, text
    add  t0, t0, s2
    lbu  a0, 0(t0)
    addi a0, a0, 48
    call answer
    bnez s2, show_digit
end_of_answer:
    li   a0, 10
    call send
    addi s1, s1, 2
    j    new_sum

divide_by_zero:
    addi s1, s1, 1
    call start_of_row
    la   s6, zero_text
zero_letter:
    lbu  a0, 0(s6)
    beqz a0, end_of_answer
    call answer
    addi s6, s6, 1
    j    zero_letter


# s0 = the cell at column 2 of row s1
start_of_row:
    slli t0, s1, 8
    slli t1, s1, 6
    add  t0, t0, t1
    li   s0, SCREEN + 4 * 2
    add  s0, s0, t0
    ret

# Shows the character a0 in colour a2 and moves along
show:
    or   t0, a0, a2
    sw   t0, 0(s0)
    addi s0, s0, 4
    ret

# Shows one character of the answer and sends it to the PC
answer:
    mv   t5, ra
    li   a2, ANSWER
    call show
    call send
    jalr x0, 0(t5)

title:     .asciz "Calculator: type a sum with + - * / and press Enter"
zero_text: .asciz "Cannot divide by zero"
text:      .space 64

.include "lib.s"
