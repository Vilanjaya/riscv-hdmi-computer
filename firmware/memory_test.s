# Tests the RAM with the "March C-" method, which also finds writes that
# disturb a neighbouring word. Each step visits every word, checks the old
# value and writes the opposite one, first upwards and then downwards.
#
# Mistakes are sent as "address wanted got". OK is sent after a clean round.

.equ UART,  0x10000000
.equ FIRST, 0x0400            # the program itself is below this
.equ LAST,  0x7FFC

# s0 address   s1 first address   s2 last address   s3 step (4 or -4)
# s4 mistakes  s5 wanted value    s6 pattern        s7 got
start:
    li   s4, 0
    li   s6, 0
    call march
    li   s6, 0x55555555
    call march
    bnez s4, start
    li   a0, 79
    call send
    li   a0, 75
    call send
    li   a0, 10
    call send
    j    start

march:
    mv   s9, ra
    li   s0, FIRST
    li   s2, LAST + 4
fill:
    sw   s6, 0(s0)
    addi s0, s0, 4
    bne  s0, s2, fill

    mv   s5, s6
    call upwards
    call upwards
    call downwards
    call downwards
    call upwards
    jalr x0, 0(s9)

upwards:
    li   s0, FIRST
    li   s2, LAST
    li   s3, 4
    j    visit
downwards:
    li   s0, LAST
    li   s2, FIRST
    li   s3, -4

# Check for s5 and write the opposite. Afterwards s5 is that opposite value.
visit:
    mv   s8, ra
    xori s1, s5, -1
visit_word:
    lw   s7, 0(s0)
    sw   s1, 0(s0)
    beq  s7, s5, visit_next
    addi s4, s4, 1
    mv   a1, s0
    call print
    mv   a1, s5
    call print
    mv   a1, s7
    call print
    li   a0, 10
    call send
visit_next:
    beq  s0, s2, visit_done
    add  s0, s0, s3
    j    visit_word
visit_done:
    mv   s5, s1
    jalr x0, 0(s8)

# Sends a1 as hexadecimal and then a space
print:
    mv   s11, ra
    li   s10, 28
print_digit:
    srl  a0, a1, s10
    andi a0, a0, 15
    addi a0, a0, 48
    li   t0, 58
    bltu a0, t0, digit_ready
    addi a0, a0, 39
digit_ready:
    call send
    addi s10, s10, -4
    bge  s10, x0, print_digit
    li   a0, 32
    call send
    jalr x0, 0(s11)

send:
    li   t0, UART
wait:
    lw   t1, 0(t0)
    bnez t1, wait
    sw   a0, 0(t0)
    ret
