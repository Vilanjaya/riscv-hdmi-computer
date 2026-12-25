# Fills the screen with information about the computer, then looks for prime
# numbers forever and shows them as they are found.

.equ UART,   0x10000000
.equ SCREEN, 0x30000000
.equ TIMER,  0x50000000
.equ ROW,    4 * 80           # bytes from one row to the next
.equ GRID,   SCREEN + 15 * ROW + 4 * 2
.equ SLOTS,  11 * 13          # prime numbers that fit on the screen

# Colours are background * 16 + text, moved up 8 bits
.equ TITLE,  0x1F00
.equ LABEL,  0x0700
.equ BRIGHT, 0x0E00
.equ HEADER, 0x0B00

# s0 number being tested    s1 primes found      s2 next slot in the grid
# s3 time of next second    s4 seconds so far    s5 colour of the grid

start:
    # Clear the screen, with a coloured bar along the top
    li   t0, SCREEN
    li   t1, SCREEN + ROW
    li   t2, SCREEN + 30 * ROW
    li   t3, TITLE + 32
clear_title:
    sw   t3, 0(t0)
    addi t0, t0, 4
    bne  t0, t1, clear_title
    li   t3, LABEL + 32
clear_rest:
    sw   t3, 0(t0)
    addi t0, t0, 4
    bne  t0, t2, clear_rest

    # Write all the fixed text. Each table entry is: cell, text, colour
    la   s6, texts
next_text:
    lw   a0, 0(s6)
    beqz a0, texts_done
    lw   a1, 4(s6)
    lw   a2, 8(s6)
    call put_string
    addi s6, s6, 12
    j    next_text
texts_done:

    # Show the 16 colours, four solid blocks each
    li   t0, SCREEN + 8 * ROW + 4 * 13
    li   t1, 0x0001           # character 1 is a solid block
    li   t2, 0x1001
next_colour:
    sw   t1, 0(t0)
    sw   t1, 4(t0)
    sw   t1, 8(t0)
    addi t0, t0, 12
    addi t1, t1, 0x100
    bne  t1, t2, next_colour

    li   s0, 2
    li   s1, 0
    li   s2, 0
    li   s4, 0
    li   s5, 0x0A00
    li   t0, TIMER
    lw   s3, 0(t0)
    call show_time

main_loop:
    # Has another second gone by?
    li   t0, TIMER
    lw   t1, 0(t0)
    sub  t1, t1, s3
    li   t2, 1000
    blt  t1, t2, test_number
    add  s3, s3, t2
    addi s4, s4, 1
    call show_time

test_number:
    # Divide by 2, then 3, 5, 7 ... until the divisor squared is too big
    li   s7, 2                # divisor
    li   s8, 4                # divisor squared
try_divisor:
    bltu s0, s8, is_prime
    mv   a1, s0
    mv   a4, s7
    call divide
    beqz a6, next_number      # no remainder, so not a prime
    # (d + 1) squared = d squared + 2d + 1
    slli t0, s7, 1
    add  s8, s8, t0
    addi s8, s8, 1
    addi s7, s7, 1
    andi t0, s7, 1
    bnez t0, try_divisor
    slli t0, s7, 1            # skip even divisors
    add  s8, s8, t0
    addi s8, s8, 1
    addi s7, s7, 1
    j    try_divisor

is_prime:
    addi s1, s1, 1
    li   a0, SCREEN + 11 * ROW + 4 * 13
    mv   a1, s1
    li   a2, BRIGHT
    li   a3, 8
    call put_number
    li   a0, SCREEN + 12 * ROW + 4 * 13
    mv   a1, s0
    call put_number

    # Put it in the grid: 11 columns, each 7 cells wide
    mv   a1, s2
    li   a4, 11
    call divide               # a1 = row, a6 = column
    slli t0, a1, 8            # row * 320
    slli t1, a1, 6
    add  t0, t0, t1
    slli t1, a6, 5            # column * 28
    slli t2, a6, 2
    sub  t1, t1, t2
    li   a0, GRID
    add  a0, a0, t0
    add  a0, a0, t1
    mv   a1, s0
    mv   a2, s5
    li   a3, 6
    call put_number

    # When the grid is full, start again at the top in another colour
    addi s2, s2, 1
    li   t0, SLOTS
    bne  s2, t0, next_number
    li   s2, 0
    addi s5, s5, 0x100
    li   t0, 0x1000
    bne  s5, t0, next_number
    li   s5, 0x0900

next_number:
    addi s0, s0, 1
    li   t0, 1000000          # the grid has room for six digits
    bne  s0, t0, main_loop
    li   s0, 2
    li   s1, 0
    j    main_loop


# Shows s4 seconds as minutes:seconds, and tells the PC
show_time:
    mv   s11, ra
    mv   a1, s4
    li   a4, 60
    call divide               # a1 = minutes, a6 = seconds
    mv   s10, a6
    li   a0, SCREEN + 10 * ROW + 4 * 13
    li   a2, BRIGHT
    li   a3, 5
    call put_number
    li   t0, BRIGHT + 58      # a colon
    sw   t0, 4 * 5(a0)
    mv   a1, s10
    li   a4, 10
    call divide
    addi a1, a1, 48
    or   a1, a1, a2
    sw   a1, 4 * 6(a0)
    addi a6, a6, 48
    or   a6, a6, a2
    sw   a6, 4 * 7(a0)

    li   t0, UART
wait_uart:
    lw   t1, 0(t0)
    bnez t1, wait_uart
    li   t1, 46               # one full stop per second
    sw   t1, 0(t0)
    jalr x0, 0(s11)


# Writes the text at a1 to the screen at a0, in colour a2
put_string:
    lbu  t0, 0(a1)
    beqz t0, string_done
    or   t0, t0, a2
    sw   t0, 0(a0)
    addi a0, a0, 4
    addi a1, a1, 1
    j    put_string
string_done:
    ret


# Writes the number a1 at a0 in colour a2, right aligned in a3 cells
put_number:
    mv   t2, ra
    slli t3, a3, 2            # work from the right hand end
    add  t3, a0, t3
number_digit:
    li   a4, 10
    call divide
    addi t4, a6, 48
    or   t4, t4, a2
    addi t3, t3, -4
    sw   t4, 0(t3)
    beq  t3, a0, number_done
    bnez a1, number_digit
    ori  t4, a2, 32           # fill the rest with spaces
number_blank:
    addi t3, t3, -4
    sw   t4, 0(t3)
    bne  t3, a0, number_blank
number_done:
    jalr x0, 0(t2)


# Divides a1 by a4: the answer goes in a1 and the remainder in a6.
# The processor has no divide instruction, so this is long division in binary.
divide:
    li   a6, 0
    li   t0, 32
divide_bit:
    slli a6, a6, 1            # bring down the next bit
    srli t1, a1, 31
    or   a6, a6, t1
    slli a1, a1, 1
    bltu a6, a4, divide_next
    sub  a6, a6, a4
    ori  a1, a1, 1
divide_next:
    addi t0, t0, -1
    bnez t0, divide_bit
    ret


texts:
    .word SCREEN + 4 * 2, title, TITLE
    .word SCREEN + 2 * ROW + 4 * 2, about, HEADER
    .word SCREEN + 4 * ROW + 4 * 2, cpu_label, LABEL
    .word SCREEN + 4 * ROW + 4 * 13, cpu_text, BRIGHT
    .word SCREEN + 5 * ROW + 4 * 2, memory_label, LABEL
    .word SCREEN + 5 * ROW + 4 * 13, memory_text, BRIGHT
    .word SCREEN + 6 * ROW + 4 * 2, screen_label, LABEL
    .word SCREEN + 6 * ROW + 4 * 13, screen_text, BRIGHT
    .word SCREEN + 8 * ROW + 4 * 2, colours_label, LABEL
    .word SCREEN + 10 * ROW + 4 * 2, time_label, LABEL
    .word SCREEN + 11 * ROW + 4 * 2, found_label, LABEL
    .word SCREEN + 12 * ROW + 4 * 2, newest_label, LABEL
    .word SCREEN + 14 * ROW + 4 * 2, primes_header, HEADER
    .word 0

title:         .asciz "RISC-V computer on a Tang Nano 9K"
about:         .asciz "This computer"
cpu_label:     .asciz "Processor"
cpu_text:      .asciz "32 bit RISC-V (RV32I) at 25.2 MHz"
memory_label:  .asciz "Memory"
memory_text:   .asciz "32 KB"
screen_label:  .asciz "Screen"
screen_text:   .asciz "80 x 30 text, 16 colours, 640 x 480 HDMI"
colours_label: .asciz "Colours"
time_label:    .asciz "Running"
found_label:   .asciz "Primes"
newest_label:  .asciz "Newest"
primes_header: .asciz "Prime numbers, found as you watch"
