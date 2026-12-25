# Useful routines. Add them to the end of a program with: .include "lib.s"
# They change only t and a registers, so keep your own values in s registers.

# Fills the whole screen with spaces in colour a2, and undoes any scrolling
clear_screen:
    li   t0, 0x40000000
    sw   x0, 0(t0)
    li   t0, 0x30000000
    li   t1, 0x30000000 + 4 * 2400
    ori  t2, a2, 32
clear_cell:
    sw   t2, 0(t0)
    addi t0, t0, 4
    bne  t0, t1, clear_cell
    ret


# Waits for a0 milliseconds
wait_ms:
    li   t0, 0x50000000
    lw   t1, 0(t0)
    add  t1, t1, a0
wait_longer:
    lw   t2, 0(t0)
    sub  t2, t2, t1
    blt  t2, x0, wait_longer
    ret


# Multiplies a1 by a4, with the answer in a1. Quickest when a4 is small.
multiply:
    mv   t0, a1
    li   a1, 0
multiply_bit:
    andi t1, a4, 1
    beqz t1, multiply_next
    add  a1, a1, t0
multiply_next:
    slli t0, t0, 1
    srli a4, a4, 1
    bnez a4, multiply_bit
    ret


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


# Divides a1 by a4: the answer goes in a1 and the remainder in a6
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


# Sends the byte in a0 to the PC
send:
    li   t0, 0x10000000
send_wait:
    lw   t1, 0(t0)
    bnez t1, send_wait
    sw   a0, 0(t0)
    ret


# Sends a1 to the PC as four hexadecimal digits and a space
send_hex:
    mv   t2, ra
    li   t3, 12
hex_digit:
    srl  a0, a1, t3
    andi a0, a0, 15
    addi a0, a0, 48
    li   t0, 58
    bltu a0, t0, hex_ready
    addi a0, a0, 39
hex_ready:
    call send
    addi t3, t3, -4
    bge  t3, x0, hex_digit
    li   a0, 32
    call send
    jalr x0, 0(t2)


# Gives the newest byte from the PC in a0, or 0 if there is none
read_key:
    li   t0, 0x10000004
    lw   a0, 0(t0)
    andi a0, a0, 255
    ret


# Waits for a byte from the PC and gives it in a0
get_key:
    li   t0, 0x10000004
get_key_wait:
    lw   a0, 0(t0)
    beqz a0, get_key_wait
    andi a0, a0, 255
    ret
