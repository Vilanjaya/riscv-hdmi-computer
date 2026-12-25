start:
    la t0, scratch
    la t1, saved
clear:
    sw x0, 0(t0)
    addi t0, t0, 4
    bne t0, t1, clear
    li a0, 66
    call send
    li a0, 69
    call send
    li a0, 71
    call send
    li a0, 73
    call send
    li a0, 78
    call send
    li a0, 10
    call send
    # add
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L2:
    lw a1, 0(s1)
    la s3, values
L1:
    lw a2, 0(s3)
    add a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L1
    addi s1, s1, 4
    bne s1, s2, L2
    call print
    # sub
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L4:
    lw a1, 0(s1)
    la s3, values
L3:
    lw a2, 0(s3)
    sub a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L3
    addi s1, s1, 4
    bne s1, s2, L4
    call print
    # sll
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L6:
    lw a1, 0(s1)
    la s3, values
L5:
    lw a2, 0(s3)
    sll a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L5
    addi s1, s1, 4
    bne s1, s2, L6
    call print
    # slt
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L8:
    lw a1, 0(s1)
    la s3, values
L7:
    lw a2, 0(s3)
    slt a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L7
    addi s1, s1, 4
    bne s1, s2, L8
    call print
    # sltu
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L10:
    lw a1, 0(s1)
    la s3, values
L9:
    lw a2, 0(s3)
    sltu a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L9
    addi s1, s1, 4
    bne s1, s2, L10
    call print
    # xor
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L12:
    lw a1, 0(s1)
    la s3, values
L11:
    lw a2, 0(s3)
    xor a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L11
    addi s1, s1, 4
    bne s1, s2, L12
    call print
    # srl
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L14:
    lw a1, 0(s1)
    la s3, values
L13:
    lw a2, 0(s3)
    srl a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L13
    addi s1, s1, 4
    bne s1, s2, L14
    call print
    # sra
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L16:
    lw a1, 0(s1)
    la s3, values
L15:
    lw a2, 0(s3)
    sra a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L15
    addi s1, s1, 4
    bne s1, s2, L16
    call print
    # or
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L18:
    lw a1, 0(s1)
    la s3, values
L17:
    lw a2, 0(s3)
    or a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L17
    addi s1, s1, 4
    bne s1, s2, L18
    call print
    # and
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L20:
    lw a1, 0(s1)
    la s3, values
L19:
    lw a2, 0(s3)
    and a0, a1, a2
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L19
    addi s1, s1, 4
    bne s1, s2, L20
    call print
    # addi
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L21:
    lw a1, 0(s1)
    addi a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, -1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, 5
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, 127
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, -128
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, 1365
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, -1366
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, 2047
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi a0, a1, -2048
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L21
    call print
    # slti
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L22:
    lw a1, 0(s1)
    slti a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, -1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, 5
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, 127
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, -128
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, 1365
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, -1366
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, 2047
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slti a0, a1, -2048
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L22
    call print
    # sltiu
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L23:
    lw a1, 0(s1)
    sltiu a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, -1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, 5
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, 127
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, -128
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, 1365
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, -1366
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, 2047
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sltiu a0, a1, -2048
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L23
    call print
    # xori
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L24:
    lw a1, 0(s1)
    xori a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, -1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, 5
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, 127
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, -128
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, 1365
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, -1366
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, 2047
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    xori a0, a1, -2048
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L24
    call print
    # ori
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L25:
    lw a1, 0(s1)
    ori a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, -1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, 5
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, 127
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, -128
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, 1365
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, -1366
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, 2047
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    ori a0, a1, -2048
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L25
    call print
    # andi
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L26:
    lw a1, 0(s1)
    andi a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, -1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, 5
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, 127
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, -128
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, 1365
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, -1366
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, 2047
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    andi a0, a1, -2048
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L26
    call print
    # slli
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L27:
    lw a1, 0(s1)
    slli a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slli a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slli a0, a1, 7
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slli a0, a1, 8
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slli a0, a1, 16
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slli a0, a1, 30
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    slli a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L27
    call print
    # srli
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L28:
    lw a1, 0(s1)
    srli a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srli a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srli a0, a1, 7
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srli a0, a1, 8
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srli a0, a1, 16
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srli a0, a1, 30
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srli a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L28
    call print
    # srai
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L29:
    lw a1, 0(s1)
    srai a0, a1, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srai a0, a1, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srai a0, a1, 7
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srai a0, a1, 8
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srai a0, a1, 16
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srai a0, a1, 30
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    srai a0, a1, 31
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L29
    call print
    # beq
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L32:
    lw a1, 0(s1)
    la s3, values
L31:
    lw a2, 0(s3)
    li a0, 1
    beq a1, a2, L30
    li a0, 2
L30:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L31
    addi s1, s1, 4
    bne s1, s2, L32
    call print
    # bne
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L35:
    lw a1, 0(s1)
    la s3, values
L34:
    lw a2, 0(s3)
    li a0, 1
    bne a1, a2, L33
    li a0, 2
L33:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L34
    addi s1, s1, 4
    bne s1, s2, L35
    call print
    # blt
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L38:
    lw a1, 0(s1)
    la s3, values
L37:
    lw a2, 0(s3)
    li a0, 1
    blt a1, a2, L36
    li a0, 2
L36:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L37
    addi s1, s1, 4
    bne s1, s2, L38
    call print
    # bge
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L41:
    lw a1, 0(s1)
    la s3, values
L40:
    lw a2, 0(s3)
    li a0, 1
    bge a1, a2, L39
    li a0, 2
L39:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L40
    addi s1, s1, 4
    bne s1, s2, L41
    call print
    # bltu
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L44:
    lw a1, 0(s1)
    la s3, values
L43:
    lw a2, 0(s3)
    li a0, 1
    bltu a1, a2, L42
    li a0, 2
L42:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L43
    addi s1, s1, 4
    bne s1, s2, L44
    call print
    # bgeu
    li s0, 0x12345678
    la s1, values
    la s2, values_end
L47:
    lw a1, 0(s1)
    la s3, values
L46:
    lw a2, 0(s3)
    li a0, 1
    bgeu a1, a2, L45
    li a0, 2
L45:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s3, s3, 4
    bne s3, s2, L46
    addi s1, s1, 4
    bne s1, s2, L47
    call print
    # lb
    li s0, 0x12345678
    la s1, values_middle
    lb a0, -32(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -31(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -29(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -27(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -25(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -23(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -21(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -19(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -17(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -15(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -13(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -11(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -9(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -7(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -5(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -3(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, -1(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 1(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 3(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 5(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 7(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 9(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 11(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 13(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 15(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 17(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 19(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 21(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 23(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 25(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 27(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 29(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lb a0, 31(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # lbu
    li s0, 0x12345678
    la s1, values_middle
    lbu a0, -32(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -31(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -29(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -27(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -25(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -23(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -21(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -19(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -17(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -15(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -13(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -11(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -9(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -7(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -5(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -3(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, -1(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 1(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 3(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 5(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 7(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 9(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 11(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 13(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 15(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 17(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 19(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 21(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 23(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 25(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 27(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 29(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lbu a0, 31(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # lh
    li s0, 0x12345678
    la s1, values_middle
    lh a0, -32(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, -2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lh a0, 30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # lhu
    li s0, 0x12345678
    la s1, values_middle
    lhu a0, -32(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, -2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 2(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 6(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 10(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 14(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 18(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 22(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 26(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lhu a0, 30(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # lw
    li s0, 0x12345678
    la s1, values_middle
    lw a0, -32(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, -4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 16(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 20(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 24(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 28(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # sb
    li s0, 0x12345678
    la s1, scratch
    li a1, 0x8badf00d
    sb a1, 0(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 1(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 2(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 3(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 4(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 5(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 6(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 7(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 8(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 9(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 10(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 11(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 12(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 13(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 14(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sb a1, 15(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # sh
    li s0, 0x12345678
    la s1, scratch
    li a1, 0x8badf00d
    sh a1, 0(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 2(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 4(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 6(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 8(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 10(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 12(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sh a1, 14(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # sw
    li s0, 0x12345678
    la s1, scratch
    li a1, 0x8badf00d
    sw a1, 0(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sw a1, 4(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sw a1, 8(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    sw a1, 12(s1)
    addi a1, a1, 0x123
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 4(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 8(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lw a0, 12(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # lui
    li s0, 0x12345678
    lui a0, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lui a0, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lui a0, 524287
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lui a0, 524288
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lui a0, 703710
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    lui a0, 1048575
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # auipc
    li s0, 0x12345678
    auipc a0, 0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    auipc a0, 1
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    auipc a0, 524287
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    auipc a0, 524288
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    auipc a0, 1048575
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # jal
    li s0, 0x12345678
    jal a0, L48
    li s0, 0
L49:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    jal a0, L50
    li s0, 0
L48:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    jal a0, L49
    li s0, 0
L50:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # jalr
    li s0, 0x12345678
    la a1, L51
    jalr a0, 0(a1)
    li s0, 0
L51:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    la a0, L52
    jalr a0, 1(a0)
    li s0, 0
L52:
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # x0 and fence
    li s0, 0x12345678
    li x0, 1234
    lui x0, 0xFFFFF
    la a1, values
    lw x0, 4(a1)
    fence
    mv a0, x0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    add a0, x0, x0
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    call print
    # all registers
    li s0, 0x12345678
    li x1, 1532690689
    li x2, 1482162690
    li x3, 1499005699
    li x4, 1583219716
    li x5, 1600062725
    li x6, 1549534726
    li x7, 1566377735
    li x8, 1381107720
    li x9, 1397950729
    li x10, 1347422730
    li x11, 1364265739
    li x12, 1448479756
    li x13, 1465322765
    li x14, 1414794766
    li x15, 1431637775
    li x16, 1246367760
    li x17, 1263210769
    li x18, 1212682770
    li x19, 1229525779
    li x20, 1313739796
    li x21, 1330582805
    li x22, 1280054806
    li x23, 1296897815
    li x24, 1111627800
    li x25, 1128470809
    li x26, 1077942810
    li x27, 1094785819
    li x28, 1178999836
    li x29, 1195842845
    li x30, 1145314846
    li x31, 1162157855
    la x2, saved
    sw x1, 4(x2)
    sw x3, 12(x2)
    sw x4, 16(x2)
    sw x5, 20(x2)
    sw x6, 24(x2)
    sw x7, 28(x2)
    sw x8, 32(x2)
    sw x9, 36(x2)
    sw x10, 40(x2)
    sw x11, 44(x2)
    sw x12, 48(x2)
    sw x13, 52(x2)
    sw x14, 56(x2)
    sw x15, 60(x2)
    sw x16, 64(x2)
    sw x17, 68(x2)
    sw x18, 72(x2)
    sw x19, 76(x2)
    sw x20, 80(x2)
    sw x21, 84(x2)
    sw x22, 88(x2)
    sw x23, 92(x2)
    sw x24, 96(x2)
    sw x25, 100(x2)
    sw x26, 104(x2)
    sw x27, 108(x2)
    sw x28, 112(x2)
    sw x29, 116(x2)
    sw x30, 120(x2)
    sw x31, 124(x2)
    li s0, 0x12345678
    la s1, saved
    addi s2, s1, 128
L53:
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L53
    call print
    # random 1
    li s0, 0x12345678
    li x1, 511616025
    li x3, 128
    li x4, 305419896
    li x5, 1030509027
    li x6, 475609845
    li x7, 0
    li x8, 2917953297
    li x9, 65535
    li x10, 2147483648
    li x11, 2
    li x12, 32768
    li x13, 31
    li x14, 2147483648
    li x15, 1980291394
    li x16, 1712718375
    li x17, 305419896
    li x18, 65535
    li x19, 2422362083
    li x20, 2471823424
    li x21, 3513851069
    li x22, 4294967295
    li x23, 611657276
    li x24, 5
    li x25, 305419896
    li x26, 2147483649
    li x27, 305419896
    li x28, 127
    li x29, 3572734190
    li x30, 31
    li x31, 305419896
    la x2, scratch_middle
    bgeu x16, x15, L54
    srli x26, x14, 2
    sh x15, -40(x2)
    andi x26, x31, 72
L54:
    slti x31, x14, 1877
    jal x29, L55
    addi x7, x24, 1321
    add x3, x0, x15
    slli x20, x26, 12
L55:
    and x1, x25, x18
    jal x5, L56
    and x19, x25, x30
    jal x23, L57
    sb x18, -7(x2)
L56:
    slti x31, x20, 333
    sll x30, x5, x26
    sw x10, 40(x2)
L57:
    slti x17, x26, -437
    addi x13, x29, -1447
    xor x21, x12, x30
    sb x0, 57(x2)
    sltiu x15, x11, -1054
    xori x19, x20, -650
    or x7, x14, x20
    ori x8, x22, -1479
    slli x7, x21, 11
    or x30, x27, x1
    andi x7, x16, -1881
    or x7, x26, x29
    slli x6, x22, 11
    xori x18, x14, -1404
    slti x12, x6, 110
    xori x10, x15, -599
    xori x15, x4, 195
    sb x8, -63(x2)
    jal x21, L58
    ori x26, x27, -554
    auipc x28, 164373
    andi x19, x26, -275
    sltu x18, x25, x19
L58:
    sw x10, 4(x2)
    lh x4, 2(x2)
    srl x6, x4, x22
    xor x24, x26, x6
    lb x17, 16(x2)
    sub x10, x30, x11
    sltu x3, x0, x14
    bge x31, x0, L59
    slt x0, x10, x4
    or x19, x30, x28
    xori x20, x21, -1737
L59:
    bltu x7, x20, L60
    andi x29, x4, 1017
    bge x10, x31, L61
    sb x24, 47(x2)
L60:
    bgeu x11, x10, L62
    sb x10, 42(x2)
L61:
    addi x18, x31, 757
    add x24, x4, x6
L62:
    lb x1, -32(x2)
    srai x21, x21, 19
    and x5, x12, x14
    slti x25, x14, -250
    sb x18, -57(x2)
    lhu x22, 36(x2)
    bne x0, x0, L63
    sra x14, x9, x31
    andi x19, x3, -580
L63:
    srai x28, x31, 16
    ori x25, x24, 552
    add x21, x8, x16
    slt x22, x17, x28
    srl x23, x12, x31
    sw x27, 4(x2)
    slti x12, x12, 1714
    lhu x26, 56(x2)
    bne x6, x21, L64
    xori x29, x0, 855
    sw x23, 40(x2)
    sw x6, -44(x2)
L64:
    or x24, x9, x5
    lb x29, -60(x2)
    srai x19, x10, 2
    jal x18, L65
    lui x31, 533475
    sll x24, x13, x11
    srli x1, x24, 12
    sltu x10, x18, x10
L65:
    xori x7, x24, -1971
    bge x12, x26, L66
    sw x6, -60(x2)
    or x5, x6, x0
    blt x3, x12, L67
    ori x5, x20, -16
L66:
L67:
    xor x16, x4, x28
    sb x13, 3(x2)
    lb x12, 57(x2)
    bltu x17, x8, L68
    sw x27, 52(x2)
L68:
    beq x3, x25, L69
    auipc x25, 327183
    slt x6, x11, x14
    srli x11, x30, 31
L69:
    slti x7, x26, 1744
    xor x25, x26, x12
    ori x13, x7, -784
    ori x22, x24, -1003
    sltiu x27, x4, 573
    sra x9, x5, x18
    lh x11, -28(x2)
    slli x9, x10, 29
    lbu x0, 20(x2)
    lw x4, 60(x2)
    bge x12, x21, L70
    xori x24, x6, -1962
    sltu x5, x11, x19
L70:
    lbu x27, 57(x2)
    blt x0, x1, L71
    sw x4, 4(x2)
    slti x26, x15, 220
    lw x3, -16(x2)
    slli x4, x5, 21
L71:
    auipc x7, 635523
    lw x3, 40(x2)
    lhu x18, -30(x2)
    sltu x31, x14, x1
    or x8, x31, x30
    andi x11, x11, 798
    xori x9, x16, 631
    sb x21, 61(x2)
    sra x26, x12, x9
    sh x7, 30(x2)
    srl x10, x7, x19
    srl x28, x3, x24
    sw x17, 12(x2)
    lui x28, 534390
    auipc x16, 333379
    lw x6, -48(x2)
    lui x25, 269997
    auipc x21, 111530
    beq x15, x8, L72
    or x28, x17, x5
    srli x25, x28, 31
L72:
    xor x12, x21, x13
    srai x18, x7, 9
    lh x24, -28(x2)
    and x1, x26, x22
    blt x31, x27, L73
    sltu x31, x18, x23
    xori x6, x6, -1609
    sw x5, 40(x2)
L73:
    lbu x30, -57(x2)
    ori x12, x29, -1295
    andi x14, x5, 610
    or x1, x16, x0
    xor x19, x28, x23
    lw x11, -60(x2)
    slt x28, x27, x3
    xori x7, x27, -650
    sra x7, x12, x6
    srli x24, x14, 29
    blt x21, x24, L74
    ori x20, x16, -1297
    bgeu x7, x4, L75
L74:
    sh x23, -24(x2)
    slt x21, x14, x7
L75:
    beq x18, x5, L76
    lw x10, 28(x2)
    xori x17, x15, 189
    bne x4, x26, L77
    slt x12, x15, x13
L76:
    lhu x1, 18(x2)
    sw x3, 52(x2)
    ori x27, x26, -1243
L77:
    sh x1, -44(x2)
    slli x17, x30, 28
    srli x26, x21, 29
    lhu x0, -26(x2)
    beq x4, x13, L78
    or x28, x9, x0
    lui x25, 631198
L78:
    srai x31, x28, 21
    lw x31, 56(x2)
    sra x23, x8, x13
    xor x14, x1, x16
    sll x15, x7, x25
    sra x19, x13, x16
    srli x31, x7, 24
    sw x15, -32(x2)
    or x11, x9, x25
    andi x19, x0, 847
    lhu x6, -34(x2)
    slli x19, x3, 10
    addi x26, x4, 1359
    addi x8, x7, -1630
    sll x17, x9, x30
    sltiu x6, x30, -1751
    or x4, x29, x15
    slli x12, x31, 29
    bne x21, x21, L79
    lui x10, 95514
L79:
    sub x9, x7, x0
    add x16, x30, x9
    or x6, x18, x21
    srai x8, x16, 3
    slli x18, x13, 29
    add x0, x14, x13
    srli x22, x20, 11
    sll x18, x7, x17
    sh x9, -22(x2)
    addi x12, x3, -981
    lui x27, 857816
    andi x5, x22, 593
    or x4, x5, x0
    sb x31, 63(x2)
    lhu x11, 26(x2)
    and x0, x21, x9
    srl x29, x8, x31
    andi x19, x22, -577
    ori x0, x0, 758
    bgeu x15, x19, L80
    sra x25, x31, x6
    lhu x30, 58(x2)
L80:
    sll x0, x20, x17
    xori x31, x9, -1882
    sltiu x31, x5, 1074
    lb x15, -33(x2)
    xor x15, x26, x3
    bge x25, x15, L81
    sh x9, 50(x2)
    sh x16, 10(x2)
    beq x20, x18, L82
L81:
    slt x23, x10, x23
    auipc x8, 909775
L82:
    lw x6, -40(x2)
    sll x20, x11, x21
    slli x20, x18, 19
    bgeu x9, x12, L83
    bne x6, x17, L84
    andi x20, x27, -448
    xori x22, x19, -1024
    xori x21, x16, -1564
L83:
    lb x26, 22(x2)
L84:
    srli x8, x23, 18
    sw x17, 24(x2)
    sh x25, 34(x2)
    slli x14, x17, 27
    sltiu x28, x31, -50
    srli x12, x28, 1
    slt x6, x16, x20
    slti x14, x17, -496
    ori x3, x4, -1091
    sub x15, x20, x12
    lb x14, -4(x2)
    addi x4, x29, -1505
    sw x5, 52(x2)
    lb x21, -37(x2)
    sb x28, 60(x2)
    slti x4, x3, 789
    sra x15, x31, x28
    bne x3, x0, L85
    lbu x29, -48(x2)
    addi x15, x16, 831
    sb x14, -18(x2)
    addi x9, x23, -16
L85:
    sltiu x31, x6, -1959
    blt x25, x26, L86
    addi x23, x8, 941
    bge x29, x21, L87
    and x9, x11, x14
L86:
L87:
    bne x24, x27, L88
    lh x17, 42(x2)
    or x20, x9, x17
    xori x24, x28, 86
L88:
    and x15, x6, x12
    sh x31, 2(x2)
    ori x8, x0, -426
    lw x23, 16(x2)
    sw x4, 20(x2)
    xori x20, x15, 1034
    lw x28, 44(x2)
    sh x19, 18(x2)
    srli x0, x25, 22
    sltiu x26, x9, 1882
    srl x15, x1, x20
    sltu x18, x18, x26
    xor x14, x9, x13
    andi x9, x0, -359
    sub x8, x6, x1
    lhu x18, 52(x2)
    and x18, x17, x21
    lw x5, -40(x2)
    beq x23, x3, L89
    bltu x28, x24, L90
    sb x5, 48(x2)
L89:
L90:
    lui x25, 807841
    blt x18, x22, L91
    sh x7, -52(x2)
    slti x9, x21, -697
    lb x3, 52(x2)
    auipc x27, 501208
L91:
    andi x5, x26, -2042
    sub x26, x5, x14
    sra x17, x20, x5
    sll x25, x26, x23
    sub x7, x15, x13
    srl x31, x3, x28
    auipc x19, 702571
    or x8, x7, x11
    sltu x18, x18, x4
    sb x23, -7(x2)
    sltiu x26, x26, -921
    slt x18, x9, x22
    sltu x19, x21, x16
    slti x25, x6, 898
    andi x20, x5, 302
    sw x1, 24(x2)
    bgeu x9, x16, L92
    lb x30, 14(x2)
    sra x13, x29, x26
L92:
    jal x7, L93
    sltiu x31, x22, 1346
L93:
    xor x10, x10, x5
    lui x30, 71240
    srl x3, x29, x7
    lhu x0, -58(x2)
    lui x0, 656514
    blt x16, x17, L94
    sw x11, -8(x2)
L94:
    and x23, x16, x30
    lbu x1, 23(x2)
    bltu x31, x9, L95
    srai x12, x26, 25
    slli x21, x21, 1
L95:
    andi x1, x21, -1725
    andi x16, x13, -1063
    lw x31, -36(x2)
    slt x14, x8, x21
    slt x15, x31, x22
    add x24, x17, x16
    xori x29, x26, -965
    sw x20, 12(x2)
    srl x10, x14, x27
    xori x7, x3, 1200
    sltiu x28, x7, 1963
    xor x23, x8, x24
    bltu x3, x28, L96
    sltu x6, x3, x15
    slt x30, x10, x20
    xori x1, x31, 197
L96:
    bgeu x3, x21, L97
    sra x11, x23, x26
    srl x29, x17, x17
    sltiu x14, x3, -1068
L97:
    lw x4, -52(x2)
    slli x8, x31, 20
    sh x31, -8(x2)
    sltu x0, x22, x10
    bge x9, x15, L98
    lui x25, 576215
    sltu x13, x0, x6
    addi x20, x12, 1260
L98:
    sw x0, -64(x2)
    add x23, x1, x21
    slti x0, x0, 1962
    add x19, x31, x4
    addi x7, x25, -772
    slti x1, x12, 1662
    add x10, x17, x17
    andi x17, x23, -1259
    beq x29, x4, L99
    slti x12, x3, -1392
    add x8, x17, x8
    jal x28, L100
    andi x7, x0, -1991
L99:
L100:
    xori x7, x25, 1581
    auipc x16, 103370
    sltiu x6, x27, -43
    bne x14, x15, L101
    sub x26, x5, x25
L101:
    lbu x16, -59(x2)
    bltu x24, x6, L102
    srai x6, x7, 4
    sb x7, 61(x2)
    sll x16, x22, x28
    srl x4, x12, x18
L102:
    bltu x28, x29, L103
    slli x30, x10, 31
    bge x27, x11, L104
L103:
    ori x29, x11, -1585
    slti x27, x11, -1259
    xori x26, x27, -848
    auipc x19, 486368
L104:
    or x24, x3, x5
    sra x29, x29, x22
    lui x13, 278478
    srl x13, x26, x5
    slli x19, x0, 11
    sll x23, x24, x10
    sll x0, x24, x10
    sll x17, x8, x31
    addi x26, x29, 940
    add x29, x21, x4
    srai x19, x22, 28
    sub x11, x4, x15
    beq x8, x8, L105
    sb x11, -19(x2)
L105:
    sltiu x29, x24, 1532
    sb x21, 56(x2)
    slli x30, x15, 25
    lhu x5, -40(x2)
    lhu x13, -38(x2)
    slt x17, x31, x12
    xori x1, x0, -685
    or x13, x25, x23
    srai x29, x11, 13
    sll x16, x10, x25
    sltiu x28, x11, -1770
    xor x4, x1, x24
    lb x14, -15(x2)
    beq x24, x23, L106
    beq x31, x21, L107
    sltu x8, x8, x21
    xori x11, x18, 959
    or x21, x14, x18
L106:
    sub x11, x9, x7
L107:
    sub x1, x7, x30
    lb x5, -19(x2)
    slti x4, x12, -751
    sub x3, x9, x18
    beq x26, x17, L108
    auipc x4, 594962
    or x5, x26, x7
    auipc x24, 667489
L108:
    slt x12, x26, x5
    sw x5, -20(x2)
    slt x23, x26, x26
    srai x23, x13, 13
    ori x15, x16, 1193
    add x12, x10, x30
    srl x17, x23, x11
    sll x9, x5, x25
    sltiu x27, x29, -1471
    lh x20, 60(x2)
    andi x21, x15, 1260
    sltiu x27, x30, 1777
    and x8, x13, x24
    xor x11, x0, x10
    srli x31, x15, 0
    slli x11, x14, 16
    lh x7, 54(x2)
    bge x18, x28, L109
    addi x0, x20, 1239
    sltu x13, x27, x20
L109:
    addi x29, x8, 1716
    xor x14, x18, x8
    sb x27, 43(x2)
    andi x30, x0, 1862
    ori x19, x31, 1079
    xori x24, x10, -1572
    ori x6, x1, -10
    slli x26, x6, 2
    srai x29, x15, 26
    slli x24, x30, 31
    add x0, x25, x19
    srli x14, x22, 1
    or x26, x5, x6
    beq x31, x3, L110
    lbu x31, -27(x2)
    auipc x10, 195347
    lui x1, 736056
    slti x9, x28, 134
L110:
    sra x25, x15, x9
    xori x9, x7, -692
    lb x14, 57(x2)
    bltu x6, x3, L111
    xor x27, x31, x7
    blt x15, x21, L112
    sw x13, 48(x2)
    xor x28, x6, x3
L111:
    srai x19, x1, 13
L112:
    sub x5, x24, x14
    lhu x14, -24(x2)
    lui x15, 875844
    or x7, x31, x25
    and x9, x24, x30
    sltiu x22, x0, -1008
    lhu x12, -26(x2)
    lb x16, 11(x2)
    srl x31, x11, x16
    slli x16, x4, 31
    lh x10, 18(x2)
    add x23, x14, x29
    lw x0, -48(x2)
    xor x20, x31, x25
    add x27, x29, x19
    sltiu x27, x21, 281
    addi x0, x15, 150
    lw x4, 8(x2)
    slli x4, x7, 15
    xor x14, x1, x9
    sb x18, -14(x2)
    bltu x11, x27, L113
    lhu x14, -48(x2)
L113:
    beq x1, x4, L114
    srli x23, x29, 18
L114:
    bge x3, x12, L115
    xor x30, x16, x12
    sb x20, -30(x2)
    sb x22, -21(x2)
L115:
    ori x28, x24, -1729
    bgeu x27, x3, L116
    srai x20, x27, 3
    and x11, x8, x29
L116:
    sltu x6, x8, x16
    lh x21, 32(x2)
    lbu x19, 17(x2)
    bge x17, x11, L117
    bne x9, x15, L118
L117:
    andi x17, x0, 682
    srai x17, x1, 24
    ori x28, x12, 1534
L118:
    sb x25, 19(x2)
    sltu x11, x25, x14
    or x26, x14, x23
    add x21, x12, x13
    xor x16, x26, x12
    and x23, x10, x6
    xori x21, x20, -1060
    lh x8, -46(x2)
    addi x30, x9, -232
    lbu x9, 53(x2)
    xori x7, x22, 1263
    lb x18, -62(x2)
    andi x9, x3, 1482
    sb x21, 0(x2)
    srl x20, x21, x11
    slti x4, x9, -505
    sw x28, 28(x2)
    jal x25, L119
    add x24, x15, x30
    sh x15, -36(x2)
    bgeu x9, x23, L120
    sltiu x3, x6, -847
L119:
    lui x6, 524337
L120:
    sw x11, -32(x2)
    lw x27, -60(x2)
    sw x12, 52(x2)
    sw x15, -48(x2)
    sh x17, 62(x2)
    srai x19, x19, 25
    sb x16, 53(x2)
    srai x12, x11, 31
    xori x0, x24, 1000
    sltiu x21, x17, -484
    bge x1, x18, L121
    srli x17, x11, 12
    sll x9, x25, x10
    beq x16, x15, L122
    slt x14, x21, x9
L121:
    slt x5, x0, x3
    srli x6, x27, 8
    lh x25, 18(x2)
L122:
    addi x11, x17, -1701
    xori x15, x17, 719
    lw x16, -44(x2)
    srl x19, x29, x19
    and x7, x24, x24
    lui x5, 467594
    sra x28, x30, x9
    addi x24, x9, -315
    addi x4, x11, -343
    ori x15, x7, 1262
    andi x10, x16, -1429
    xori x7, x5, -213
    sltu x12, x5, x31
    sw x29, 60(x2)
    slti x6, x24, 1619
    add x10, x8, x27
    srl x9, x6, x17
    slt x27, x4, x31
    slt x7, x11, x19
    or x29, x25, x7
    bgeu x10, x23, L123
    lw x26, 56(x2)
L123:
    sltu x3, x26, x26
    ori x13, x13, -661
    beq x5, x12, L124
    lh x0, 12(x2)
    lbu x12, -47(x2)
    srl x6, x13, x29
    sh x18, -4(x2)
L124:
    andi x20, x30, -1563
    sub x1, x23, x12
    srl x12, x24, x19
    addi x11, x12, -1284
    lui x1, 18497
    lui x15, 71592
    xori x11, x28, 940
    auipc x25, 187257
    lh x28, 4(x2)
    srai x30, x8, 3
    bne x13, x23, L125
    ori x26, x1, -646
    or x26, x9, x7
L125:
    xor x28, x26, x19
    lb x23, 44(x2)
    and x5, x5, x26
    sltiu x8, x28, 651
    slti x26, x9, 273
    sltiu x22, x12, -1395
    lhu x11, 28(x2)
    lh x24, -22(x2)
    srai x3, x15, 2
    sb x23, 40(x2)
    slt x23, x18, x15
    slt x15, x12, x5
    bltu x0, x11, L126
    xori x1, x11, -1118
    lui x25, 785401
    bge x4, x5, L127
    ori x26, x18, -536
L126:
    sh x11, -4(x2)
    andi x24, x16, -474
    add x19, x1, x18
L127:
    slti x15, x15, -195
    sltu x27, x9, x11
    sltu x8, x14, x21
    slli x9, x7, 7
    sub x16, x6, x13
    sll x6, x11, x31
    auipc x5, 938261
    xor x16, x13, x15
    sh x22, -26(x2)
    jal x12, L128
    srai x3, x17, 22
L128:
    srai x25, x7, 14
    sw x20, -60(x2)
    auipc x16, 38969
    lh x31, -42(x2)
    xori x0, x31, 1136
    srl x20, x13, x29
    xori x10, x29, 148
    bltu x8, x16, L129
    ori x22, x25, -1074
    xori x23, x14, -1537
    sltu x29, x5, x7
    andi x19, x14, 1055
L129:
    srl x22, x18, x8
    blt x24, x15, L130
    xor x10, x16, x16
    lh x21, -16(x2)
    andi x25, x8, 1409
L130:
    jal x22, L131
    sb x31, 14(x2)
    sub x18, x30, x3
    or x27, x27, x8
    sra x18, x6, x29
L131:
    sltu x0, x22, x24
    bltu x4, x12, L132
    sub x14, x22, x17
    xori x17, x23, 306
    slt x27, x21, x24
L132:
    slt x14, x25, x16
    slti x29, x25, 2019
    lw x12, 16(x2)
    sw x14, 16(x2)
    sltu x25, x16, x5
    sb x1, -43(x2)
    sll x13, x13, x31
    and x15, x7, x14
    xori x13, x29, 1448
    lb x31, 32(x2)
    srli x25, x7, 4
    ori x19, x26, -1234
    srai x9, x30, 1
    lhu x7, 56(x2)
    srli x10, x20, 24
    blt x12, x24, L133
    lb x1, 0(x2)
    ori x10, x21, -1802
L133:
    ori x6, x14, 782
    jal x10, L134
    sra x29, x28, x9
L134:
    sll x12, x6, x4
    slli x16, x14, 15
    srli x11, x7, 22
    and x29, x1, x10
    ori x26, x29, 1634
    lui x24, 246378
    addi x9, x31, 1949
    lhu x4, 36(x2)
    sll x31, x13, x23
    and x6, x4, x22
    andi x0, x15, 2007
    sltu x19, x22, x27
    sltu x23, x11, x5
    xor x30, x0, x21
    slt x25, x11, x3
    bge x27, x1, L135
L135:
    la x2, saved
    sw x1, 4(x2)
    sw x3, 12(x2)
    sw x4, 16(x2)
    sw x5, 20(x2)
    sw x6, 24(x2)
    sw x7, 28(x2)
    sw x8, 32(x2)
    sw x9, 36(x2)
    sw x10, 40(x2)
    sw x11, 44(x2)
    sw x12, 48(x2)
    sw x13, 52(x2)
    sw x14, 56(x2)
    sw x15, 60(x2)
    sw x16, 64(x2)
    sw x17, 68(x2)
    sw x18, 72(x2)
    sw x19, 76(x2)
    sw x20, 80(x2)
    sw x21, 84(x2)
    sw x22, 88(x2)
    sw x23, 92(x2)
    sw x24, 96(x2)
    sw x25, 100(x2)
    sw x26, 104(x2)
    sw x27, 108(x2)
    sw x28, 112(x2)
    sw x29, 116(x2)
    sw x30, 120(x2)
    sw x31, 124(x2)
    li s0, 0x12345678
    la s1, saved
    addi s2, s1, 128
L136:
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L136
    call print
    # random 2
    li s0, 0x12345678
    li x1, 127
    li x3, 2
    li x4, 2
    li x5, 127
    li x6, 5
    li x7, 4175540968
    li x8, 0
    li x9, 2175290173
    li x10, 1012902257
    li x11, 305419896
    li x12, 1573351515
    li x13, 141841171
    li x14, 305419896
    li x15, 2147483648
    li x16, 1319573843
    li x17, 155419364
    li x18, 2167768355
    li x19, 577591708
    li x20, 135746701
    li x21, 2147483648
    li x22, 305419896
    li x23, 350165556
    li x24, 2133795676
    li x25, 3781622048
    li x26, 65535
    li x27, 3677801795
    li x28, 2
    li x29, 5
    li x30, 3345393574
    li x31, 3735928559
    la x2, scratch_middle
    sb x1, -41(x2)
    bne x31, x21, L137
    srl x13, x29, x14
L137:
    add x21, x11, x11
    bgeu x5, x18, L138
    add x16, x22, x24
    sb x9, 40(x2)
L138:
    xori x3, x5, 1437
    slti x9, x19, -1316
    or x4, x4, x9
    lbu x22, -20(x2)
    sll x26, x30, x11
    sw x25, -4(x2)
    lbu x4, 32(x2)
    lui x7, 896655
    srai x11, x4, 2
    lui x19, 308485
    sb x10, 13(x2)
    sub x29, x9, x8
    slt x11, x31, x16
    sb x4, -61(x2)
    jal x29, L139
    lw x15, 36(x2)
    and x28, x23, x11
L139:
    and x28, x11, x12
    sub x29, x21, x4
    sb x14, 60(x2)
    lhu x21, 18(x2)
    sub x23, x11, x29
    slti x4, x28, 1419
    beq x28, x6, L140
    lb x29, 36(x2)
L140:
    srli x12, x12, 16
    lhu x11, 60(x2)
    slt x9, x27, x0
    lh x24, 12(x2)
    and x10, x30, x20
    sub x19, x0, x16
    sltu x16, x18, x9
    srai x21, x5, 2
    jal x28, L141
    sltu x24, x23, x19
    or x0, x12, x22
    bgeu x1, x3, L142
L141:
    srai x26, x13, 20
    add x8, x21, x10
    sltiu x5, x0, -396
L142:
    xori x13, x10, -1234
    sltiu x19, x16, 1671
    slt x8, x13, x11
    andi x25, x23, -1545
    sub x0, x18, x28
    slti x1, x16, -1951
    sb x23, -35(x2)
    slti x16, x20, -1248
    sra x5, x29, x16
    sra x6, x5, x10
    sw x26, 8(x2)
    slli x9, x12, 9
    slli x21, x3, 12
    and x0, x0, x23
    lh x14, 4(x2)
    sb x21, -35(x2)
    srai x11, x21, 13
    xori x28, x13, -1086
    sltu x20, x24, x31
    sw x12, 40(x2)
    lbu x19, 28(x2)
    lbu x19, 6(x2)
    slti x30, x5, -1140
    sh x27, 54(x2)
    lui x23, 872999
    xori x11, x26, 945
    lui x20, 61211
    or x8, x1, x30
    xor x9, x19, x8
    ori x29, x31, 1615
    lui x16, 490915
    ori x9, x9, -1908
    sltiu x24, x7, -1205
    xori x9, x31, -1432
    sltu x24, x1, x16
    slti x5, x29, -1826
    srli x31, x28, 27
    lhu x28, -50(x2)
    srl x28, x8, x10
    sh x14, -26(x2)
    lhu x31, 22(x2)
    sw x23, 52(x2)
    slt x1, x12, x4
    andi x25, x4, 1286
    sltiu x0, x11, -864
    addi x24, x15, -1601
    srl x19, x22, x20
    lw x7, 36(x2)
    slti x7, x16, 1428
    srai x24, x28, 13
    sll x27, x16, x11
    sh x13, -54(x2)
    sb x25, 0(x2)
    srai x1, x30, 10
    sll x24, x31, x23
    lb x8, -38(x2)
    sltiu x21, x16, -1421
    bne x9, x20, L143
    or x9, x16, x17
    andi x6, x26, -927
    sh x30, -16(x2)
L143:
    lhu x17, -14(x2)
    bne x29, x13, L144
    lh x4, -52(x2)
    lb x22, -47(x2)
L144:
    addi x23, x5, 1678
    sltiu x30, x28, -892
    srl x6, x3, x9
    beq x8, x9, L145
    sb x23, 17(x2)
    lbu x11, 1(x2)
    sh x5, -56(x2)
    sltiu x18, x19, 601
L145:
    blt x21, x5, L146
    or x13, x4, x14
    lh x11, 32(x2)
    sh x24, 16(x2)
    sh x30, -46(x2)
L146:
    slt x24, x10, x19
    sh x26, 38(x2)
    sra x23, x29, x18
    bge x10, x4, L147
    andi x31, x12, 1477
L147:
    sltiu x5, x13, -1052
    lhu x24, -44(x2)
    srl x22, x9, x3
    lb x25, -38(x2)
    xor x23, x5, x29
    sw x0, -56(x2)
    addi x9, x24, -776
    lb x21, -19(x2)
    beq x18, x0, L148
    sltiu x16, x25, 269
L148:
    or x13, x0, x16
    jal x19, L149
    xori x15, x27, -196
L149:
    sltu x12, x8, x24
    lb x9, 18(x2)
    add x5, x11, x10
    sll x3, x26, x4
    sltiu x0, x12, 563
    or x19, x5, x26
    sll x22, x1, x9
    xori x31, x20, -1929
    sub x5, x11, x4
    lw x16, 52(x2)
    lhu x22, 2(x2)
    srli x1, x6, 25
    ori x25, x23, 1360
    auipc x3, 670641
    ori x31, x28, 1012
    lhu x24, -58(x2)
    sra x9, x17, x20
    lhu x16, 22(x2)
    add x24, x12, x9
    ori x29, x18, 1261
    bgeu x23, x13, L150
    xor x16, x7, x26
    sub x7, x5, x15
    srli x7, x18, 7
L150:
    sw x13, -4(x2)
    srl x21, x20, x18
    sltiu x1, x23, -1100
    sh x29, 40(x2)
    sw x6, 4(x2)
    sb x12, 55(x2)
    or x31, x31, x23
    lb x7, -18(x2)
    sh x1, 40(x2)
    lh x9, -36(x2)
    lh x24, -20(x2)
    addi x19, x5, 1842
    sltu x26, x8, x28
    lhu x27, 36(x2)
    sw x21, 40(x2)
    slti x21, x26, 1126
    sra x1, x12, x16
    blt x0, x18, L151
    and x23, x11, x30
    slt x20, x25, x6
    slli x8, x19, 7
L151:
    sub x16, x27, x1
    sw x1, 24(x2)
    sltiu x27, x21, 1925
    bgeu x14, x18, L152
    sltu x19, x21, x23
    slli x20, x30, 13
    sll x29, x7, x0
    xor x10, x3, x17
L152:
    andi x8, x12, -665
    srai x10, x14, 13
    sub x26, x5, x15
    lbu x19, -19(x2)
    xori x1, x3, -1350
    andi x22, x27, 212
    xor x4, x6, x23
    sll x12, x24, x16
    lhu x3, 54(x2)
    srl x6, x3, x17
    sub x29, x25, x31
    auipc x26, 960563
    ori x23, x23, 1464
    or x0, x21, x31
    bgeu x6, x26, L153
    jal x7, L154
    sltu x11, x29, x14
L153:
    addi x11, x9, -243
L154:
    sh x5, 18(x2)
    sll x0, x4, x23
    addi x5, x19, 189
    sub x25, x10, x9
    xori x11, x7, -510
    lui x7, 662847
    sb x17, -8(x2)
    sltiu x26, x31, 1023
    sub x6, x6, x17
    sll x28, x17, x10
    slli x15, x26, 13
    srl x25, x21, x11
    and x1, x25, x7
    addi x25, x18, 746
    sltiu x15, x19, -1683
    sh x12, 0(x2)
    or x21, x8, x20
    slli x17, x26, 19
    srl x10, x29, x26
    auipc x3, 749130
    sll x0, x15, x14
    slti x13, x9, 1175
    or x17, x19, x23
    addi x16, x27, 114
    sltu x29, x3, x20
    auipc x1, 966850
    sltiu x5, x14, -1355
    lh x12, -4(x2)
    srl x25, x4, x25
    sltiu x19, x4, -1063
    beq x21, x25, L155
    slti x3, x29, -253
    sub x4, x31, x9
    ori x27, x10, 614
L155:
    sw x22, 60(x2)
    sub x14, x10, x15
    lui x0, 842647
    srai x29, x9, 13
    or x10, x9, x9
    andi x8, x16, -2009
    addi x27, x28, 1086
    add x4, x7, x19
    sb x10, -39(x2)
    slt x5, x21, x12
    bgeu x30, x29, L156
    lui x21, 159815
L156:
    bgeu x24, x8, L157
    auipc x18, 860997
    andi x13, x24, 499
    bge x26, x13, L158
    sw x3, -4(x2)
L157:
L158:
    beq x16, x28, L159
    andi x26, x19, 101
    srl x12, x11, x16
L159:
    xor x9, x16, x13
    bgeu x16, x15, L160
    slti x9, x31, 101
    slli x0, x6, 13
    slli x12, x25, 4
    lbu x8, 31(x2)
L160:
    bge x9, x9, L161
    bne x6, x19, L162
    slt x24, x0, x8
    and x30, x29, x10
L161:
L162:
    bne x27, x12, L163
    beq x30, x16, L164
    sub x21, x7, x13
    lui x16, 1961
L164:
    bgeu x30, x10, L165
L163:
    addi x24, x25, 1438
L165:
    sltiu x3, x11, 812
    sb x24, 41(x2)
    sw x7, 20(x2)
    slti x14, x10, -1753
    srli x6, x28, 6
    lw x26, 12(x2)
    xori x24, x4, -904
    lw x13, -28(x2)
    sub x1, x6, x29
    and x25, x17, x28
    ori x31, x18, 827
    or x18, x5, x18
    xor x26, x19, x31
    or x20, x8, x22
    blt x19, x4, L166
    andi x12, x5, 669
    lui x6, 263494
    sh x8, -48(x2)
L166:
    srli x25, x23, 30
    sw x22, 0(x2)
    and x3, x11, x25
    srai x23, x3, 4
    lui x23, 416717
    sra x31, x22, x16
    sra x5, x20, x23
    lw x5, 28(x2)
    sltiu x30, x20, -206
    sltu x12, x12, x21
    beq x25, x25, L167
    jal x28, L168
    lui x15, 267996
L167:
    ori x5, x30, 1433
L168:
    and x29, x8, x27
    xor x18, x7, x18
    blt x7, x9, L169
    bltu x14, x9, L170
L169:
    lw x26, -24(x2)
    bne x19, x29, L171
L170:
    bne x28, x8, L172
    srli x14, x6, 0
    bltu x6, x24, L173
L171:
    sll x20, x20, x16
    slli x11, x10, 30
L172:
L173:
    slli x23, x10, 10
    add x27, x25, x7
    ori x12, x19, 1827
    sll x24, x28, x15
    add x26, x30, x28
    sub x22, x15, x4
    sw x10, 40(x2)
    slli x29, x12, 2
    andi x14, x3, 1726
    sll x9, x0, x14
    lbu x8, -62(x2)
    sltu x24, x18, x9
    ori x3, x0, 939
    slli x7, x10, 4
    slti x28, x3, -266
    slti x10, x20, -192
    and x13, x25, x0
    or x22, x24, x24
    sh x13, -8(x2)
    sra x12, x12, x27
    ori x16, x0, -832
    srai x21, x5, 17
    sb x5, 5(x2)
    srli x31, x1, 29
    slli x10, x30, 8
    sltiu x25, x9, 1472
    slli x15, x17, 11
    sltiu x1, x12, -148
    xori x28, x30, 102
    add x5, x10, x1
    bgeu x10, x29, L174
    sra x9, x4, x3
    sra x31, x10, x3
    addi x31, x21, 538
L174:
    bge x21, x3, L175
    andi x15, x14, 690
L175:
    lui x27, 97302
    and x10, x6, x11
    andi x29, x22, 1280
    lw x4, 40(x2)
    slli x24, x15, 3
    sw x8, 44(x2)
    andi x27, x24, -878
    srai x30, x21, 28
    auipc x30, 556330
    sra x22, x1, x25
    srl x11, x10, x8
    sh x11, -40(x2)
    xori x31, x13, -1556
    and x13, x9, x28
    bge x28, x30, L176
    lb x12, -46(x2)
    srai x16, x23, 17
    slti x16, x15, 794
    lhu x30, -8(x2)
L176:
    srl x20, x29, x12
    or x25, x8, x12
    sltu x16, x26, x26
    slt x17, x15, x8
    lh x27, 30(x2)
    slti x10, x7, -1034
    xor x11, x22, x28
    lb x6, -31(x2)
    sra x16, x22, x29
    xori x13, x11, 1275
    bgeu x12, x10, L177
    slti x6, x22, 851
    xori x5, x3, 1597
    srli x28, x0, 4
L177:
    beq x31, x5, L178
    bgeu x24, x7, L179
    auipc x4, 463019
    ori x15, x10, 920
L178:
L179:
    lbu x11, -58(x2)
    or x12, x7, x19
    ori x24, x20, -1320
    sb x19, -43(x2)
    lb x23, -19(x2)
    ori x7, x3, 737
    sub x7, x1, x12
    bge x18, x14, L180
    andi x23, x13, -1107
L180:
    srl x14, x6, x30
    sb x27, 8(x2)
    addi x27, x6, 1659
    sb x7, -58(x2)
    bne x11, x25, L181
    ori x28, x30, 1641
    sb x16, 0(x2)
L181:
    or x23, x31, x16
    sll x28, x18, x26
    xori x5, x7, 1971
    sub x5, x3, x20
    addi x3, x7, 173
    xor x16, x13, x12
    ori x29, x12, 150
    sb x21, 33(x2)
    ori x0, x12, 1701
    sltiu x4, x18, -1678
    lui x10, 628456
    sh x30, 46(x2)
    sb x24, 28(x2)
    ori x31, x4, 782
    xor x0, x23, x15
    auipc x6, 128713
    slti x29, x10, -386
    sw x13, 52(x2)
    slt x16, x1, x22
    srli x6, x18, 8
    sra x6, x17, x3
    xori x23, x0, -293
    srai x22, x31, 31
    srl x7, x15, x27
    xori x8, x15, 517
    sltu x31, x6, x16
    addi x19, x21, -556
    srl x24, x9, x4
    bgeu x11, x3, L182
    addi x10, x7, 837
    ori x8, x17, -967
L182:
    add x3, x21, x27
    sll x12, x31, x29
    add x14, x24, x12
    add x31, x18, x5
    srai x17, x13, 18
    sub x12, x5, x31
    slti x26, x23, 518
    sw x30, -4(x2)
    or x1, x13, x19
    beq x16, x8, L183
    slti x1, x13, -1272
    xori x15, x22, 1001
    xor x19, x1, x14
L183:
    srl x9, x24, x3
    xor x16, x16, x27
    slti x23, x24, -1252
    auipc x12, 696983
    srl x5, x30, x24
    lbu x11, -5(x2)
    sra x31, x20, x29
    slti x19, x27, -1951
    bge x16, x24, L184
    slti x18, x17, 56
    srl x6, x1, x11
    xor x28, x9, x15
    sub x4, x21, x3
L184:
    sra x8, x27, x13
    slt x27, x26, x12
    lui x3, 153559
    add x23, x28, x18
    slt x31, x5, x8
    srl x25, x16, x1
    sltiu x28, x9, -1697
    auipc x18, 1014670
    xori x0, x29, -689
    sw x22, 4(x2)
    and x10, x30, x28
    sb x23, -6(x2)
    sw x20, 52(x2)
    jal x15, L185
    sltiu x1, x14, -1822
    lui x13, 290487
    srli x22, x26, 8
    srli x20, x0, 3
L185:
    slti x31, x11, 1490
    addi x17, x12, -772
    srai x10, x25, 7
    lw x7, 52(x2)
    or x31, x22, x28
    sub x31, x31, x1
    and x8, x6, x0
    beq x14, x13, L186
    sltu x15, x6, x14
L186:
    slti x20, x10, -1819
    ori x30, x0, 11
    lb x29, -6(x2)
    or x5, x16, x29
    ori x3, x25, 17
    ori x8, x29, 368
    xor x28, x21, x13
    xori x13, x19, 990
    lw x1, -12(x2)
    addi x28, x13, -1190
    sw x31, 16(x2)
    lbu x17, -35(x2)
    or x12, x23, x14
    sll x30, x5, x12
    add x9, x28, x25
    lui x14, 714624
    lw x9, 20(x2)
    addi x10, x23, 845
    xor x9, x19, x7
    slt x0, x24, x25
    lh x29, -12(x2)
    srl x23, x20, x15
    bltu x16, x21, L187
    and x23, x4, x4
    xor x5, x4, x16
    srl x12, x13, x21
    and x9, x19, x4
L187:
    auipc x20, 79920
    ori x20, x25, -286
    sltiu x14, x15, -618
    lh x28, 4(x2)
    lw x0, 56(x2)
    add x29, x3, x4
    or x26, x25, x8
    sb x10, -55(x2)
    slti x8, x22, 1426
    srl x23, x10, x10
    sh x22, -44(x2)
    slti x8, x21, -800
    sltiu x16, x9, 433
    ori x29, x14, -1552
    lw x13, -24(x2)
    srli x6, x4, 18
    or x14, x3, x12
    or x14, x4, x15
    sltu x21, x19, x14
    sh x10, -52(x2)
    sh x21, -18(x2)
    sub x27, x6, x24
    addi x21, x8, -1628
    lb x6, 22(x2)
    slli x10, x18, 20
    add x17, x27, x11
    bltu x20, x12, L188
    lb x29, -17(x2)
    bltu x16, x21, L189
L188:
    lw x20, 44(x2)
L189:
    bgeu x27, x11, L190
    xori x11, x18, 302
    sh x21, -52(x2)
L190:
    auipc x11, 292205
    sw x14, -32(x2)
    lh x10, 26(x2)
    slti x4, x9, 2040
    bne x4, x8, L191
    and x26, x24, x20
    srli x3, x5, 5
    slt x21, x21, x4
L191:
    auipc x4, 381727
    srai x19, x19, 6
    srl x19, x22, x31
    sub x7, x29, x10
    sub x14, x21, x10
    add x3, x30, x31
    xor x19, x27, x18
    sltu x0, x27, x20
    lb x5, 18(x2)
    slli x11, x13, 20
    add x22, x11, x11
    srl x25, x25, x25
    xor x12, x18, x18
    blt x29, x4, L192
    lb x12, 17(x2)
    sltiu x6, x26, -206
L192:
    lh x12, 36(x2)
    addi x9, x22, -818
    add x12, x27, x6
    xori x22, x30, 113
    jal x17, L193
    andi x28, x21, 128
    xori x13, x28, -1721
    slli x22, x23, 2
L193:
    lb x14, 25(x2)
    or x13, x0, x12
    add x1, x5, x10
    lbu x4, 12(x2)
    beq x21, x7, L194
    xor x9, x1, x15
    sh x7, -26(x2)
    blt x17, x19, L195
L194:
    lh x16, 16(x2)
    sb x6, -31(x2)
L195:
    sub x1, x9, x26
    bgeu x23, x31, L196
    lhu x0, 26(x2)
    xori x29, x30, 890
    addi x7, x26, 141
    lbu x30, -37(x2)
L196:
    sb x16, -31(x2)
    addi x4, x30, -1285
    sw x0, 40(x2)
    and x15, x8, x6
    and x10, x9, x30
    lui x16, 1023998
    addi x13, x27, -1035
    ori x14, x21, -1258
    sw x15, -60(x2)
    sb x10, 49(x2)
    xor x19, x28, x27
    xori x30, x3, -1690
    srai x26, x27, 5
    srli x5, x26, 9
    xor x10, x7, x22
    sub x24, x8, x22
    bge x12, x12, L197
    sltiu x30, x7, 1055
    ori x20, x24, -1034
L197:
    sltu x13, x31, x4
    lb x20, 34(x2)
    jal x6, L198
    xori x0, x1, -1036
    ori x13, x3, 2019
    lui x15, 377665
    bgeu x24, x17, L199
L198:
    lui x31, 466080
    sltu x18, x4, x25
    sw x22, -64(x2)
L199:
    blt x6, x5, L200
    bne x23, x22, L201
    auipc x28, 392592
L200:
    and x12, x23, x9
    sra x3, x0, x19
L201:
    lh x19, 18(x2)
    lb x31, 3(x2)
    lw x25, -48(x2)
    sb x31, 27(x2)
    srai x18, x31, 3
    sw x9, -16(x2)
    sra x15, x9, x23
    and x17, x29, x25
    srli x16, x25, 10
    sb x21, -14(x2)
    xori x9, x22, -1641
    sh x25, -8(x2)
    sw x14, 36(x2)
    bgeu x14, x6, L202
    sub x17, x17, x30
    addi x19, x0, -1915
    sh x15, -28(x2)
L202:
    xor x27, x25, x6
    sub x8, x13, x16
    sh x12, -36(x2)
    xor x17, x1, x31
    sw x25, 20(x2)
    add x9, x18, x24
    jal x20, L203
    sltu x10, x21, x24
L203:
    lhu x0, -24(x2)
    add x26, x17, x14
    add x5, x30, x8
    sll x25, x9, x5
    lui x1, 940142
    lb x6, 22(x2)
    ori x18, x21, 586
    sb x17, 57(x2)
    beq x16, x31, L204
    slti x27, x3, -1529
    xor x7, x28, x19
    slt x28, x0, x3
    slli x26, x30, 2
L204:
    xori x21, x8, -270
    addi x29, x3, -284
    lh x29, 30(x2)
    bgeu x22, x31, L205
    lhu x26, 56(x2)
    slti x22, x29, 1118
L205:
    xori x17, x27, 1782
    andi x12, x29, -1871
    srl x11, x5, x3
    srl x11, x1, x29
    bge x5, x17, L206
    sh x10, -16(x2)
L206:
    addi x27, x28, 201
    srli x25, x18, 8
    and x14, x20, x5
    srli x25, x22, 12
    ori x20, x22, 1204
    slt x24, x21, x19
    slt x28, x6, x5
    sb x8, -30(x2)
    la x2, saved
    sw x1, 4(x2)
    sw x3, 12(x2)
    sw x4, 16(x2)
    sw x5, 20(x2)
    sw x6, 24(x2)
    sw x7, 28(x2)
    sw x8, 32(x2)
    sw x9, 36(x2)
    sw x10, 40(x2)
    sw x11, 44(x2)
    sw x12, 48(x2)
    sw x13, 52(x2)
    sw x14, 56(x2)
    sw x15, 60(x2)
    sw x16, 64(x2)
    sw x17, 68(x2)
    sw x18, 72(x2)
    sw x19, 76(x2)
    sw x20, 80(x2)
    sw x21, 84(x2)
    sw x22, 88(x2)
    sw x23, 92(x2)
    sw x24, 96(x2)
    sw x25, 100(x2)
    sw x26, 104(x2)
    sw x27, 108(x2)
    sw x28, 112(x2)
    sw x29, 116(x2)
    sw x30, 120(x2)
    sw x31, 124(x2)
    li s0, 0x12345678
    la s1, saved
    addi s2, s1, 128
L207:
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L207
    call print
    # random 3
    li s0, 0x12345678
    li x1, 1
    li x3, 857483667
    li x4, 128
    li x5, 2503001923
    li x6, 127
    li x7, 4227655711
    li x8, 1540379289
    li x9, 3897233800
    li x10, 2028729854
    li x11, 1188749080
    li x12, 3080340051
    li x13, 2276676143
    li x14, 2147483647
    li x15, 2147483648
    li x16, 2147483648
    li x17, 3805047151
    li x18, 2136797131
    li x19, 4276676700
    li x20, 1
    li x21, 2603005278
    li x22, 1712922995
    li x23, 1
    li x24, 3735928559
    li x25, 3246622446
    li x26, 0
    li x27, 128
    li x28, 31
    li x29, 3692385268
    li x30, 31
    li x31, 3526739378
    la x2, scratch_middle
    sra x3, x5, x5
    slli x15, x22, 1
    xori x23, x29, -929
    srl x27, x18, x8
    blt x28, x0, L208
    slt x24, x22, x25
    bge x29, x26, L209
    sw x26, -64(x2)
    srl x15, x8, x0
L208:
L209:
    sh x19, 18(x2)
    xori x10, x20, -1775
    bge x20, x31, L210
    lw x11, -4(x2)
L210:
    xor x28, x8, x19
    sub x1, x9, x11
    sltiu x13, x0, 1955
    lw x9, -40(x2)
    slli x31, x3, 9
    sltiu x8, x12, 291
    sh x4, 36(x2)
    andi x17, x22, -1867
    bne x28, x11, L211
    sra x31, x22, x6
L211:
    lh x12, -44(x2)
    xori x27, x19, 1298
    sb x7, 47(x2)
    addi x31, x28, 1258
    slt x6, x1, x15
    addi x15, x30, -496
    lh x25, -48(x2)
    xori x5, x24, -260
    xori x15, x13, 990
    and x10, x6, x22
    sh x7, -56(x2)
    ori x28, x6, 1052
    sh x14, 38(x2)
    srl x27, x21, x27
    srl x26, x19, x30
    lui x16, 38217
    xori x10, x29, -1093
    sb x12, -58(x2)
    srai x19, x25, 31
    lb x27, -30(x2)
    andi x29, x15, -665
    sh x28, 12(x2)
    sb x31, 12(x2)
    auipc x12, 899368
    ori x31, x14, 211
    ori x20, x0, -407
    sh x5, 22(x2)
    srai x11, x10, 10
    xor x5, x6, x14
    lui x22, 153791
    sh x23, -34(x2)
    srli x12, x6, 11
    lui x0, 925169
    xor x7, x23, x30
    addi x18, x7, -1797
    bne x16, x15, L212
    sra x7, x26, x11
L212:
    addi x25, x11, 1029
    sh x6, 0(x2)
    lbu x27, -9(x2)
    bne x5, x0, L213
    srai x9, x28, 29
L213:
    bltu x25, x30, L214
    bltu x7, x4, L215
L214:
    sw x13, -60(x2)
    sltiu x4, x15, 563
    andi x11, x0, 1246
    sw x12, -48(x2)
L215:
    lb x7, 24(x2)
    sw x17, -20(x2)
    addi x31, x26, -1945
    lw x7, 60(x2)
    srl x31, x21, x5
    slli x11, x25, 13
    sb x12, -55(x2)
    sra x14, x23, x12
    andi x30, x27, -239
    sra x5, x12, x12
    sub x21, x29, x18
    bltu x19, x11, L216
    xori x10, x20, -636
    sub x31, x3, x19
    bgeu x9, x6, L217
L216:
    xor x12, x23, x18
    bgeu x15, x28, L218
    beq x15, x3, L219
    slli x22, x1, 27
L217:
L218:
    xor x11, x8, x9
    sh x8, 4(x2)
L219:
    lbu x27, -9(x2)
    bltu x18, x26, L220
    xori x12, x0, -151
    andi x4, x26, -1600
L220:
    lbu x23, 5(x2)
    lw x27, 36(x2)
    slt x17, x14, x9
    sb x30, -52(x2)
    lbu x31, -2(x2)
    blt x25, x26, L221
    addi x0, x26, 2031
L221:
    xori x13, x20, -999
    slli x12, x11, 22
    sw x12, 40(x2)
    add x23, x11, x8
    sub x28, x15, x29
    sub x31, x18, x21
    sub x7, x5, x15
    or x31, x19, x10
    lh x17, -42(x2)
    andi x4, x30, -1164
    lbu x4, 7(x2)
    sw x6, 52(x2)
    srli x30, x8, 20
    slt x12, x30, x30
    xori x13, x15, 351
    or x6, x6, x29
    sb x24, -7(x2)
    lhu x8, -6(x2)
    bne x22, x6, L222
    sb x5, -57(x2)
    sb x15, -15(x2)
L222:
    sw x21, -28(x2)
    slt x17, x15, x20
    slti x29, x11, -1313
    slli x29, x8, 9
    sltu x7, x17, x6
    xor x19, x3, x16
    sh x1, 12(x2)
    slli x7, x15, 1
    xori x14, x25, -1864
    sltiu x13, x20, 1431
    sltiu x29, x7, -1800
    lui x25, 576305
    and x3, x20, x28
    srai x20, x3, 23
    and x20, x17, x13
    sra x17, x20, x10
    sub x18, x25, x9
    sra x22, x8, x15
    sh x19, 22(x2)
    addi x13, x28, -1056
    sltu x18, x23, x25
    addi x29, x9, 28
    srl x24, x12, x18
    lw x11, 8(x2)
    sltiu x11, x16, -804
    blt x24, x24, L223
    sh x24, -12(x2)
    xori x10, x25, 591
L223:
    sub x29, x26, x17
    xori x3, x10, -731
    sh x14, -30(x2)
    andi x23, x24, -623
    slt x25, x19, x12
    sub x25, x23, x23
    and x12, x4, x7
    auipc x23, 926573
    lb x6, 33(x2)
    auipc x20, 111562
    addi x11, x25, 98
    xori x24, x14, 1012
    sb x18, -55(x2)
    ori x29, x3, -1026
    xor x13, x9, x8
    auipc x15, 494539
    andi x26, x22, -1286
    beq x4, x4, L224
    and x6, x19, x0
    addi x16, x19, -1482
L224:
    slt x12, x9, x14
    srai x1, x8, 17
    srl x7, x17, x15
    sw x10, -24(x2)
    srai x3, x9, 30
    slti x4, x10, 1890
    lh x1, -34(x2)
    sll x22, x23, x10
    slti x12, x6, 979
    ori x11, x7, 1216
    sb x26, 55(x2)
    sh x12, -10(x2)
    xori x4, x4, 203
    andi x28, x25, -1158
    srl x29, x29, x17
    lh x3, -22(x2)
    bgeu x17, x17, L225
    addi x9, x21, -1221
    addi x4, x21, 342
L225:
    lh x7, 20(x2)
    lbu x19, -49(x2)
    sltiu x4, x23, -884
    bge x25, x20, L226
    sub x21, x16, x14
    jal x27, L227
L226:
    and x18, x27, x10
L227:
    lw x27, -60(x2)
    auipc x12, 670438
    sltu x16, x14, x8
    lbu x13, -2(x2)
    sll x30, x0, x8
    sltu x21, x9, x13
    addi x0, x24, 220
    addi x5, x31, 929
    lhu x28, 58(x2)
    lbu x18, -35(x2)
    sub x21, x14, x13
    jal x22, L228
    srli x26, x21, 4
L228:
    and x18, x6, x27
    sltiu x17, x13, 1416
    add x29, x12, x4
    sll x26, x21, x10
    slli x1, x24, 27
    sh x16, -48(x2)
    sub x22, x31, x11
    andi x19, x13, -738
    slti x6, x4, 498
    sb x22, 26(x2)
    srl x22, x8, x26
    lbu x8, -29(x2)
    jal x4, L229
    slti x21, x19, 1365
    sb x8, -32(x2)
    lw x27, -4(x2)
L229:
    or x27, x27, x30
    xor x22, x12, x7
    bne x19, x11, L230
    slti x18, x0, 1067
    bne x7, x6, L231
    bltu x3, x11, L232
L230:
L231:
    xor x1, x18, x6
    and x12, x4, x16
    jal x16, L233
    sh x16, 24(x2)
L232:
    sh x10, 2(x2)
    sh x0, -32(x2)
    srli x1, x6, 22
L233:
    sll x31, x9, x20
    add x20, x1, x8
    sw x24, 32(x2)
    sub x3, x18, x10
    sh x27, 48(x2)
    addi x11, x22, 5
    addi x16, x14, 1090
    lbu x21, 62(x2)
    srli x18, x9, 20
    xor x28, x19, x12
    srl x7, x9, x15
    andi x23, x6, -1980
    lw x5, -56(x2)
    sub x28, x25, x21
    lw x0, -56(x2)
    addi x12, x5, 454
    srl x17, x23, x0
    jal x6, L234
    addi x21, x25, 899
    slti x27, x0, 1976
    xor x8, x11, x19
L234:
    bne x31, x14, L235
    sltiu x31, x5, 168
    and x30, x31, x3
    sw x7, -56(x2)
    addi x13, x24, -840
L235:
    andi x3, x5, 491
    auipc x12, 839943
    bgeu x20, x12, L236
    lbu x21, -14(x2)
    sb x3, 35(x2)
    sltu x28, x10, x8
    sltu x0, x30, x11
L236:
    ori x15, x24, -911
    xori x22, x21, -1700
    sub x28, x18, x15
    bgeu x13, x24, L237
    or x19, x10, x8
L237:
    slli x26, x12, 8
    auipc x8, 372849
    beq x13, x3, L238
    bltu x28, x24, L239
    bge x19, x25, L240
L238:
    sw x5, -44(x2)
    xori x19, x4, -345
    ori x16, x12, -1570
L239:
    sra x0, x12, x15
L240:
    add x6, x7, x18
    sra x4, x16, x26
    and x1, x29, x29
    lh x24, -52(x2)
    lbu x30, -64(x2)
    srl x11, x31, x31
    bgeu x8, x4, L241
    auipc x17, 308565
    srai x24, x21, 14
L241:
    lb x31, -19(x2)
    sll x31, x23, x28
    srli x17, x11, 0
    sltiu x13, x30, 446
    xor x14, x17, x6
    sra x6, x0, x18
    xor x3, x11, x12
    bne x21, x13, L242
    or x18, x23, x10
    sh x12, 4(x2)
L242:
    bgeu x19, x11, L243
    xor x25, x16, x15
L243:
    sll x9, x25, x3
    sltiu x6, x9, 1096
    sltiu x3, x8, 367
    lhu x15, -2(x2)
    slti x12, x15, 1498
    add x26, x12, x23
    bgeu x17, x18, L244
    sub x17, x15, x19
    sltu x16, x6, x23
    lh x29, -30(x2)
    xori x31, x27, 44
L244:
    lw x18, 48(x2)
    addi x16, x3, -920
    lui x9, 661092
    slti x26, x1, 1331
    bgeu x10, x11, L245
    sb x18, -18(x2)
    sltiu x26, x20, 803
    sra x15, x30, x24
L245:
    bne x20, x5, L246
    lbu x6, 19(x2)
L246:
    sltiu x19, x3, 303
    beq x29, x29, L247
    and x0, x8, x21
    and x25, x7, x30
    lbu x10, 51(x2)
L247:
    bne x7, x12, L248
    sll x7, x13, x27
L248:
    xori x18, x23, -266
    sra x3, x20, x8
    sltiu x14, x28, 1619
    slt x10, x20, x7
    bne x19, x1, L249
    sw x21, 12(x2)
    slt x31, x6, x5
    sub x15, x29, x26
    sb x25, -61(x2)
L249:
    sltu x13, x22, x11
    xor x12, x1, x1
    jal x31, L250
    sh x27, -26(x2)
    lhu x14, -24(x2)
    ori x21, x27, 917
L250:
    sra x19, x18, x0
    sb x31, -49(x2)
    sltu x0, x11, x4
    lw x12, -44(x2)
    and x31, x7, x25
    slli x25, x19, 18
    srli x1, x11, 3
    srli x9, x21, 5
    sub x13, x19, x10
    sra x15, x26, x24
    lh x28, -58(x2)
    lw x17, -16(x2)
    sll x21, x7, x26
    sb x10, -64(x2)
    sll x10, x11, x23
    lw x15, -20(x2)
    sra x13, x12, x13
    srl x21, x1, x25
    sub x1, x7, x24
    slt x28, x28, x12
    sb x3, 2(x2)
    sub x22, x30, x29
    sub x15, x31, x22
    addi x14, x31, -81
    add x6, x24, x13
    bne x10, x0, L251
    xori x0, x16, 1189
    slli x7, x4, 9
    sltiu x1, x26, 1499
L251:
    slt x18, x17, x13
    andi x13, x18, 449
    slti x21, x6, -1888
    lui x7, 716924
    ori x23, x21, -1932
    sb x6, 18(x2)
    add x3, x6, x9
    sra x22, x17, x21
    xor x25, x12, x24
    bge x10, x22, L252
    and x5, x19, x10
    xori x15, x27, -1476
    slli x7, x11, 18
L252:
    bltu x6, x31, L253
    sw x1, 36(x2)
    sra x28, x28, x5
    or x3, x23, x4
    andi x21, x21, -415
L253:
    srl x24, x4, x3
    slli x6, x21, 10
    xori x24, x14, -662
    srai x18, x12, 19
    bge x27, x4, L254
    ori x28, x27, -926
L254:
    slli x24, x21, 26
    sra x27, x21, x14
    srai x17, x3, 1
    sh x28, 6(x2)
    srl x22, x21, x20
    sltiu x8, x30, 1180
    srai x23, x7, 26
    andi x28, x31, -408
    xori x3, x5, -57
    and x3, x6, x12
    jal x25, L255
    addi x31, x18, -1591
    or x16, x21, x0
    or x28, x30, x13
    srai x18, x6, 5
L255:
    blt x23, x18, L256
    lui x16, 290486
L256:
    lb x30, 46(x2)
    bgeu x0, x26, L257
    lbu x0, 29(x2)
    sw x24, -32(x2)
    sw x4, -24(x2)
    add x6, x20, x0
L257:
    sll x0, x12, x13
    auipc x27, 527286
    sll x9, x0, x12
    blt x5, x27, L258
    auipc x16, 453326
    xor x16, x13, x31
    sltiu x25, x13, 1667
    slti x4, x11, 1852
L258:
    sw x7, -16(x2)
    ori x28, x22, -598
    lbu x16, -53(x2)
    blt x0, x20, L259
    srai x13, x17, 2
L259:
    bltu x18, x16, L260
    add x31, x9, x3
    sb x28, -8(x2)
L260:
    xor x12, x25, x22
    sub x18, x28, x12
    slli x26, x13, 23
    lbu x30, -33(x2)
    or x27, x3, x12
    lb x13, -56(x2)
    jal x15, L261
    bne x0, x26, L262
    ori x21, x13, -71
    and x24, x4, x26
L261:
    sw x5, 36(x2)
    sb x27, 33(x2)
L262:
    xori x9, x7, 2031
    slt x16, x20, x27
    jal x0, L263
    lw x4, 56(x2)
L263:
    add x6, x23, x16
    bge x21, x7, L264
    add x26, x27, x31
    or x17, x15, x4
    xor x16, x26, x0
    bltu x28, x3, L265
L264:
    andi x18, x19, -1508
L265:
    srli x13, x26, 12
    sltiu x30, x3, 115
    sw x5, 12(x2)
    sltu x25, x6, x13
    sltu x28, x12, x17
    sh x12, -8(x2)
    lb x8, -2(x2)
    sw x28, 4(x2)
    and x10, x18, x9
    sh x20, -26(x2)
    xori x18, x0, -1519
    slt x6, x27, x15
    lw x12, 40(x2)
    srli x26, x11, 14
    beq x27, x26, L266
    bge x25, x25, L267
    or x25, x22, x29
    andi x24, x13, -1030
    ori x29, x22, 246
L266:
L267:
    bge x22, x4, L268
    jal x29, L269
    lw x25, -48(x2)
    lui x5, 793377
L268:
    andi x11, x27, 1796
    lb x30, 24(x2)
L269:
    lb x29, 55(x2)
    bge x25, x30, L270
    sub x3, x28, x24
    beq x20, x7, L271
L270:
    and x1, x20, x11
    srai x10, x1, 2
L271:
    andi x19, x10, 1112
    xori x12, x23, 311
    sb x15, -12(x2)
    srli x20, x5, 28
    andi x31, x27, 1112
    bge x31, x9, L272
    xori x4, x25, -1165
    sb x1, -32(x2)
L272:
    blt x25, x5, L273
    lh x9, 32(x2)
    lh x19, -12(x2)
L273:
    add x16, x16, x7
    andi x30, x9, -1890
    andi x17, x14, -1561
    or x23, x27, x31
    lb x12, -42(x2)
    sb x11, -64(x2)
    blt x30, x7, L274
    sh x8, -54(x2)
    srl x10, x17, x3
L274:
    sw x21, 36(x2)
    slt x5, x26, x12
    and x4, x9, x1
    add x19, x14, x21
    bgeu x19, x31, L275
    srai x20, x31, 31
    auipc x17, 454866
L275:
    slti x23, x13, 1327
    lh x18, 48(x2)
    sh x4, -22(x2)
    sw x7, -48(x2)
    sw x16, 4(x2)
    add x9, x1, x16
    auipc x7, 213538
    slti x1, x31, 1832
    addi x29, x27, -866
    sh x10, -36(x2)
    lw x25, -12(x2)
    sll x31, x14, x19
    sltiu x15, x9, -418
    lhu x4, 42(x2)
    sh x30, -18(x2)
    slli x24, x10, 27
    sra x23, x27, x15
    bltu x30, x31, L276
    beq x29, x26, L277
    sh x18, 38(x2)
    lw x12, 36(x2)
    lb x6, 57(x2)
L276:
    srli x3, x4, 15
L277:
    srai x15, x16, 11
    sltu x22, x26, x23
    srli x16, x4, 12
    sh x0, 30(x2)
    sra x8, x29, x24
    slt x29, x25, x30
    xori x12, x17, 1816
    slli x0, x30, 20
    sra x14, x1, x11
    lbu x5, 49(x2)
    bge x31, x16, L278
    andi x15, x16, -1738
    sltiu x24, x16, 1637
L278:
    xori x10, x1, -122
    sra x13, x24, x15
    sll x3, x19, x12
    bgeu x14, x22, L279
    bltu x5, x5, L280
    xor x15, x25, x14
    sltiu x29, x28, -131
L279:
    sb x7, -33(x2)
L280:
    lui x3, 325635
    add x18, x21, x6
    sltiu x30, x25, -1633
    lui x4, 973012
    slt x23, x28, x31
    lb x6, 49(x2)
    andi x15, x8, 995
    srl x13, x5, x8
    lh x5, 62(x2)
    bne x1, x24, L281
    auipc x8, 827789
L281:
    or x22, x20, x22
    xori x31, x23, 127
    addi x1, x14, 431
    andi x23, x29, 1117
    sll x8, x27, x28
    sll x28, x20, x8
    bgeu x15, x26, L282
    sw x21, -12(x2)
L282:
    lhu x14, 62(x2)
    slt x19, x12, x14
    srai x25, x26, 22
    sb x8, 3(x2)
    sw x1, 8(x2)
    sub x31, x16, x0
    sltu x11, x22, x27
    or x21, x7, x30
    slti x7, x15, -1940
    andi x25, x11, 1038
    srl x4, x7, x19
    slli x14, x14, 25
    sltu x13, x29, x8
    slti x22, x5, -117
    sra x10, x29, x27
    and x4, x5, x21
    lw x27, 28(x2)
    andi x13, x18, -1748
    sra x20, x26, x10
    xor x31, x0, x19
    sra x28, x13, x10
    sltiu x9, x11, -301
    bgeu x29, x7, L283
    sltu x31, x14, x28
L283:
    sw x1, 4(x2)
    slti x25, x26, 926
    sb x17, 61(x2)
    slti x18, x9, 554
    jal x8, L284
    sb x10, 5(x2)
    ori x6, x9, 2035
    sh x23, 50(x2)
    sub x15, x22, x4
L284:
    addi x18, x21, 1974
    sub x20, x11, x21
    slli x20, x18, 10
    sra x28, x10, x8
    xori x23, x9, 983
    blt x11, x23, L285
    sll x22, x27, x30
L285:
    lh x13, -46(x2)
    slli x19, x31, 27
    beq x27, x25, L286
    and x15, x31, x23
    sub x9, x9, x5
    srl x8, x27, x21
L286:
    lh x1, 34(x2)
    andi x17, x10, 1509
    sh x12, 8(x2)
    bltu x6, x9, L287
    srai x15, x25, 22
    sub x21, x13, x10
    or x30, x5, x14
L287:
    lb x14, -48(x2)
    lbu x15, -62(x2)
    srai x7, x30, 14
    sltu x16, x22, x15
    srl x14, x11, x5
    bgeu x1, x3, L288
    sw x27, -48(x2)
    lw x27, -36(x2)
    slli x10, x6, 30
    bgeu x22, x12, L289
L288:
    sra x11, x20, x24
L289:
    bge x15, x24, L290
    lb x4, 28(x2)
    lh x5, -8(x2)
    xori x8, x4, 1370
L290:
    jal x3, L291
    andi x11, x31, 1138
    slti x15, x26, -1280
    andi x12, x10, 1693
    slti x6, x24, 2016
L291:
    beq x26, x6, L292
    andi x23, x12, -259
    or x12, x28, x6
    slti x14, x20, 1955
    slli x24, x10, 3
L292:
    sw x5, 52(x2)
    and x0, x7, x27
    sub x22, x23, x18
    srli x21, x20, 29
    xor x8, x26, x21
    xori x16, x26, 13
    sll x5, x6, x8
    add x15, x20, x29
    andi x23, x18, -452
    slt x9, x5, x20
    xori x22, x20, -330
    sltu x27, x27, x30
    slti x21, x18, 66
    jal x0, L293
    bge x23, x20, L294
L293:
    lw x16, 32(x2)
    srl x13, x22, x10
    sra x13, x18, x1
    sh x21, 20(x2)
L294:
    sw x22, 8(x2)
    srl x20, x4, x31
    sb x18, -6(x2)
    ori x1, x30, 381
    ori x17, x27, 1438
    srl x20, x19, x1
    and x28, x22, x27
    lw x22, 0(x2)
    lw x20, -16(x2)
    xor x30, x5, x15
    sltiu x0, x28, 270
    or x25, x25, x30
    addi x17, x28, 504
    srai x18, x17, 22
    bltu x4, x28, L295
    or x14, x20, x23
L295:
    la x2, saved
    sw x1, 4(x2)
    sw x3, 12(x2)
    sw x4, 16(x2)
    sw x5, 20(x2)
    sw x6, 24(x2)
    sw x7, 28(x2)
    sw x8, 32(x2)
    sw x9, 36(x2)
    sw x10, 40(x2)
    sw x11, 44(x2)
    sw x12, 48(x2)
    sw x13, 52(x2)
    sw x14, 56(x2)
    sw x15, 60(x2)
    sw x16, 64(x2)
    sw x17, 68(x2)
    sw x18, 72(x2)
    sw x19, 76(x2)
    sw x20, 80(x2)
    sw x21, 84(x2)
    sw x22, 88(x2)
    sw x23, 92(x2)
    sw x24, 96(x2)
    sw x25, 100(x2)
    sw x26, 104(x2)
    sw x27, 108(x2)
    sw x28, 112(x2)
    sw x29, 116(x2)
    sw x30, 120(x2)
    sw x31, 124(x2)
    li s0, 0x12345678
    la s1, saved
    addi s2, s1, 128
L296:
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L296
    call print
    # random 4
    li s0, 0x12345678
    li x1, 127
    li x3, 2651769944
    li x4, 536550795
    li x5, 3735928559
    li x6, 1547015564
    li x7, 2939673677
    li x8, 32768
    li x9, 32
    li x10, 942993683
    li x11, 4294967295
    li x12, 1364315374
    li x13, 5
    li x14, 32
    li x15, 5
    li x16, 3735928559
    li x17, 948765149
    li x18, 305419896
    li x19, 65535
    li x20, 1917159393
    li x21, 1751707697
    li x22, 65535
    li x23, 621455473
    li x24, 1
    li x25, 3936552677
    li x26, 305419896
    li x27, 127
    li x28, 1014421664
    li x29, 65535
    li x30, 2130623603
    li x31, 258105637
    la x2, scratch_middle
    lbu x17, 34(x2)
    lw x27, -56(x2)
    bgeu x23, x1, L297
    add x27, x3, x19
    slti x16, x25, 1452
    bgeu x21, x20, L298
    beq x0, x26, L299
L297:
    slti x3, x3, -1303
L298:
    lhu x19, 28(x2)
    lh x11, 8(x2)
L299:
    bgeu x4, x29, L300
    lh x20, 52(x2)
    sw x9, -16(x2)
L300:
    auipc x9, 1017372
    sh x6, 50(x2)
    sw x23, -60(x2)
    ori x9, x31, -1780
    srai x21, x7, 12
    lui x23, 559718
    sh x18, -8(x2)
    ori x9, x0, 709
    addi x25, x28, -767
    lw x8, 4(x2)
    sw x11, 60(x2)
    blt x18, x15, L301
    srl x23, x10, x30
L301:
    or x13, x23, x11
    sra x5, x0, x18
    sh x14, 36(x2)
    xori x18, x5, 1453
    lb x14, 39(x2)
    add x27, x4, x26
    bne x26, x25, L302
    sltiu x25, x10, 733
    xori x6, x25, 1305
    lhu x21, -44(x2)
L302:
    bne x14, x14, L303
    sb x25, -6(x2)
L303:
    sw x27, -16(x2)
    slli x0, x13, 16
    slt x25, x6, x20
    sra x0, x9, x25
    lh x20, 62(x2)
    slt x27, x16, x9
    srli x9, x4, 22
    lb x23, -60(x2)
    sltiu x6, x28, 897
    srl x5, x28, x31
    sltiu x18, x6, -1362
    lb x0, -50(x2)
    srl x15, x18, x26
    addi x19, x8, 346
    ori x3, x0, -1037
    addi x0, x3, -10
    sub x11, x14, x31
    or x31, x5, x12
    sub x0, x28, x0
    srai x3, x18, 15
    lhu x25, -58(x2)
    slt x9, x21, x4
    lhu x8, -54(x2)
    sub x14, x9, x6
    lui x23, 857125
    srli x30, x28, 17
    sra x30, x16, x13
    bltu x13, x10, L304
    sra x23, x19, x20
    sw x24, -60(x2)
    and x14, x26, x5
    addi x3, x29, -1806
L304:
    slti x31, x12, -1974
    lbu x0, 14(x2)
    slti x4, x30, -1611
    sltu x28, x5, x9
    sw x3, -8(x2)
    sh x10, -36(x2)
    sub x4, x11, x15
    bltu x18, x23, L305
    srl x22, x9, x14
    srai x4, x11, 10
    lb x18, 61(x2)
L305:
    sltu x20, x7, x20
    xor x29, x20, x0
    jal x23, L306
    bltu x9, x13, L307
    lbu x8, 6(x2)
    bgeu x25, x7, L308
L306:
    sh x17, -20(x2)
    andi x16, x4, -876
L307:
L308:
    addi x30, x18, -1556
    ori x28, x5, 1878
    lhu x1, -54(x2)
    sltu x21, x10, x10
    srai x4, x30, 11
    slli x13, x24, 2
    andi x21, x9, 1906
    sra x5, x17, x5
    sltu x21, x24, x9
    sll x30, x26, x9
    lh x3, -18(x2)
    jal x14, L309
    sra x19, x21, x9
    xori x20, x16, 644
    bge x21, x3, L310
L309:
    sub x18, x10, x5
    sll x7, x21, x25
L310:
    srli x11, x3, 4
    slti x17, x19, -425
    andi x21, x3, 1315
    srai x7, x5, 26
    bgeu x24, x4, L311
    slti x26, x27, 597
L311:
    addi x9, x8, 1207
    slti x24, x6, 1118
    sra x9, x15, x30
    sll x10, x12, x6
    sra x26, x15, x15
    sb x21, -12(x2)
    sltiu x15, x23, -1808
    lhu x27, 60(x2)
    sltu x4, x21, x8
    xor x10, x1, x5
    lhu x11, -58(x2)
    sb x23, 56(x2)
    sltiu x14, x28, -1451
    slti x10, x11, -1753
    sw x3, 28(x2)
    andi x19, x10, -1989
    sub x5, x13, x25
    slli x17, x11, 13
    andi x21, x23, -653
    andi x24, x5, -676
    srli x31, x1, 2
    lui x14, 66162
    xor x27, x24, x27
    sub x18, x15, x28
    xor x23, x7, x14
    jal x7, L312
    sra x9, x5, x11
    or x25, x1, x6
L312:
    lh x13, -50(x2)
    sh x31, 12(x2)
    slt x19, x26, x22
    sub x31, x15, x28
    xori x13, x25, -1754
    sh x4, -28(x2)
    andi x12, x13, -535
    sb x22, -12(x2)
    auipc x28, 236088
    add x23, x23, x16
    lbu x8, 44(x2)
    lw x0, -40(x2)
    sll x14, x24, x12
    andi x25, x28, -372
    srai x15, x31, 13
    beq x9, x28, L313
    sw x5, -16(x2)
    sb x30, 63(x2)
L313:
    lw x31, -24(x2)
    bne x5, x25, L314
    xor x0, x3, x24
    auipc x31, 747716
    beq x6, x25, L315
    lui x28, 824104
L314:
    xori x3, x6, -1561
L315:
    sw x23, -12(x2)
    auipc x18, 659341
    add x12, x12, x11
    sll x0, x22, x7
    lw x3, 12(x2)
    sb x4, 42(x2)
    addi x10, x12, 1876
    lhu x28, 32(x2)
    slt x26, x17, x16
    lbu x30, 29(x2)
    xor x29, x24, x4
    sub x26, x29, x12
    slti x20, x26, -1415
    andi x25, x8, 682
    add x24, x24, x29
    sltiu x12, x8, 1645
    sltu x8, x26, x4
    lbu x22, -57(x2)
    auipc x26, 429237
    bne x31, x19, L316
    sb x3, 15(x2)
L316:
    and x23, x1, x7
    add x12, x3, x29
    bgeu x22, x24, L317
    slt x7, x23, x3
    ori x14, x20, -95
    sltu x19, x25, x13
L317:
    slt x29, x21, x0
    srli x18, x21, 8
    slli x9, x27, 16
    srl x30, x0, x0
    sub x6, x26, x31
    sub x31, x20, x12
    bgeu x9, x27, L318
    lui x19, 728246
    lh x0, -8(x2)
    slt x28, x18, x30
    andi x29, x27, 1789
L318:
    bge x31, x19, L319
    sltiu x16, x24, -1748
    srl x10, x18, x17
    slt x21, x29, x20
L319:
    xori x26, x15, 684
    xori x3, x6, -1676
    sra x1, x31, x27
    bltu x9, x7, L320
    xor x4, x30, x25
    auipc x6, 76975
    bne x14, x30, L321
    lb x26, -34(x2)
L320:
    auipc x9, 579945
L321:
    sb x3, -4(x2)
    lw x18, -12(x2)
    sltu x10, x23, x22
    sltiu x31, x17, 547
    slti x13, x1, 1709
    xor x3, x11, x22
    sll x15, x14, x5
    sra x12, x27, x29
    sll x1, x11, x22
    or x15, x4, x13
    sltu x21, x14, x25
    add x19, x31, x17
    bgeu x26, x25, L322
    sub x15, x21, x16
L322:
    lbu x24, -29(x2)
    sub x11, x4, x6
    sra x28, x16, x1
    sltu x13, x17, x29
    sltiu x25, x17, 1706
    sb x1, 13(x2)
    srli x6, x9, 0
    sra x26, x25, x11
    sltu x24, x20, x0
    slt x28, x28, x12
    lbu x8, 38(x2)
    andi x30, x18, -1027
    sb x3, -11(x2)
    sltiu x17, x16, -187
    srli x28, x15, 23
    sh x23, 40(x2)
    sb x13, 44(x2)
    lbu x8, -43(x2)
    bne x29, x26, L323
    bltu x28, x18, L324
L323:
    lhu x5, 36(x2)
L324:
    sltiu x22, x17, 1603
    srli x12, x4, 22
    auipc x17, 493703
    lhu x5, -64(x2)
    sll x18, x9, x28
    ori x5, x9, 401
    srai x0, x18, 11
    auipc x5, 885195
    addi x5, x25, 800
    blt x17, x21, L325
    sb x9, 26(x2)
    sub x26, x21, x28
    or x18, x8, x8
    or x25, x9, x23
L325:
    lhu x11, -48(x2)
    addi x30, x15, -1903
    jal x18, L326
    sltu x0, x6, x0
    sub x29, x11, x7
    sw x31, -56(x2)
    lbu x7, 8(x2)
L326:
    jal x21, L327
    lui x1, 442140
    slt x19, x17, x20
L327:
    andi x20, x0, 1680
    srli x15, x23, 12
    auipc x13, 876488
    slti x30, x26, -342
    sub x22, x29, x31
    bne x5, x18, L328
    sb x31, -51(x2)
    sltu x21, x14, x11
    srli x29, x28, 11
L328:
    and x29, x9, x24
    sub x0, x0, x7
    lhu x9, -64(x2)
    lw x18, 0(x2)
    add x25, x29, x8
    srli x4, x30, 25
    or x28, x25, x1
    lui x19, 820658
    slti x29, x20, -908
    and x14, x29, x17
    beq x13, x21, L329
    lb x17, 61(x2)
    srli x13, x28, 11
L329:
    sltu x10, x19, x8
    sh x7, 10(x2)
    xor x18, x14, x24
    bne x17, x8, L330
    ori x16, x4, 71
L330:
    srl x18, x22, x23
    srli x14, x3, 26
    bne x9, x20, L331
    sll x7, x18, x1
    lhu x4, -38(x2)
    lhu x26, -62(x2)
L331:
    sw x9, 28(x2)
    lb x25, 57(x2)
    auipc x9, 932676
    lb x9, -6(x2)
    slt x29, x1, x22
    bne x1, x4, L332
    slli x0, x16, 11
    sub x14, x6, x27
L332:
    ori x5, x28, 346
    addi x31, x18, -504
    bgeu x24, x26, L333
    srai x11, x19, 14
L333:
    bltu x7, x23, L334
    sltu x31, x30, x5
    srli x14, x21, 24
    srai x11, x3, 14
    sll x4, x14, x27
L334:
    sra x28, x14, x25
    sra x12, x19, x16
    srli x11, x26, 3
    sw x25, 16(x2)
    xori x25, x1, 191
    or x11, x3, x14
    lui x31, 548990
    sltu x4, x21, x9
    sltiu x15, x19, -1606
    xor x26, x13, x9
    sw x16, 52(x2)
    ori x29, x3, -1596
    sra x5, x26, x5
    and x8, x9, x13
    sll x25, x28, x9
    or x8, x7, x9
    and x5, x1, x10
    sub x28, x8, x15
    sltu x23, x13, x28
    slti x1, x12, 1309
    srl x6, x26, x31
    lb x23, -32(x2)
    ori x31, x17, -548
    xori x22, x10, 910
    srai x9, x26, 13
    and x4, x28, x5
    sh x30, -56(x2)
    andi x24, x16, 538
    slti x20, x23, -416
    sltu x20, x18, x26
    lb x18, -13(x2)
    lui x13, 812674
    srli x11, x20, 4
    ori x23, x11, 1486
    sw x8, -48(x2)
    xori x24, x25, -1605
    sh x3, 56(x2)
    slti x1, x13, 203
    auipc x14, 536850
    sltu x26, x9, x25
    srai x22, x28, 13
    xor x6, x14, x24
    sw x4, 52(x2)
    jal x7, L335
    lb x19, 57(x2)
    blt x28, x15, L336
    srai x14, x14, 27
    slli x6, x10, 5
L335:
    blt x28, x9, L337
    lui x3, 422014
L336:
    sra x1, x28, x1
L337:
    addi x14, x22, -576
    srai x23, x14, 24
    lbu x20, 24(x2)
    bltu x15, x14, L338
    bgeu x10, x24, L339
    sub x26, x30, x22
L338:
L339:
    andi x18, x6, -1435
    srai x9, x21, 13
    xor x0, x10, x7
    sra x20, x28, x21
    andi x18, x22, -1052
    sw x7, -60(x2)
    slli x8, x30, 21
    bne x10, x19, L340
    addi x1, x17, -1885
    andi x6, x30, -1201
    bne x11, x31, L341
    add x26, x27, x1
L340:
    slt x25, x25, x5
    sltu x5, x20, x18
    srl x11, x28, x7
L341:
    sub x25, x25, x28
    jal x0, L342
    add x19, x20, x21
    addi x6, x29, -841
L342:
    srl x7, x20, x6
    sll x22, x15, x25
    sll x0, x0, x28
    sra x25, x12, x4
    xori x22, x22, -1085
    sh x5, 8(x2)
    blt x21, x16, L343
    sll x4, x3, x11
    andi x29, x27, -1107
    slti x18, x29, 1077
    andi x25, x10, -1183
L343:
    sll x27, x28, x8
    sub x1, x23, x8
    beq x16, x7, L344
    sb x12, -27(x2)
    addi x5, x27, 810
    sltiu x4, x3, 874
    sltiu x0, x1, -1186
L344:
    jal x21, L345
    slti x27, x8, 267
    add x5, x7, x5
L345:
    slli x21, x15, 31
    slt x24, x29, x21
    sra x18, x11, x11
    bne x30, x25, L346
    lbu x22, -9(x2)
    sh x19, 12(x2)
    srli x10, x14, 25
L346:
    srl x15, x12, x25
    sll x3, x18, x0
    sll x0, x19, x0
    sh x16, -2(x2)
    srai x30, x15, 12
    bltu x15, x26, L347
    lw x30, 36(x2)
    or x13, x29, x18
    lhu x23, -50(x2)
    bltu x27, x17, L348
L347:
    lw x7, -36(x2)
    and x26, x11, x3
    sb x7, -52(x2)
    andi x4, x28, 517
L348:
    sb x27, 18(x2)
    sh x25, 54(x2)
    auipc x24, 556488
    bltu x17, x26, L349
    srl x4, x17, x7
    lw x5, 36(x2)
L349:
    bgeu x30, x21, L350
    bgeu x22, x30, L351
    slt x28, x6, x28
L350:
    or x7, x28, x31
L351:
    lw x8, 56(x2)
    sh x24, -2(x2)
    ori x9, x10, 568
    sra x24, x10, x27
    addi x31, x30, 1814
    andi x17, x25, -863
    sltu x31, x18, x30
    lhu x10, -36(x2)
    sltu x21, x5, x27
    xori x28, x18, 1941
    auipc x11, 6472
    or x19, x5, x14
    lbu x14, -64(x2)
    srl x25, x7, x3
    lh x12, 56(x2)
    slt x7, x19, x18
    sltiu x4, x8, -1772
    sub x1, x24, x24
    lb x10, 40(x2)
    lh x3, -46(x2)
    lhu x22, -18(x2)
    sb x24, 38(x2)
    beq x15, x30, L352
    blt x25, x24, L353
    addi x23, x23, -310
    bgeu x26, x20, L354
L353:
    andi x9, x24, -108
L352:
    blt x5, x11, L355
L354:
    sb x21, -26(x2)
    lh x7, -34(x2)
L355:
    lbu x17, -39(x2)
    sra x30, x7, x17
    srai x29, x14, 4
    srai x16, x11, 22
    lhu x21, -36(x2)
    srai x0, x19, 8
    slti x6, x19, -1075
    lw x29, 4(x2)
    sra x25, x29, x6
    srli x1, x1, 6
    blt x21, x22, L356
    xori x21, x10, -366
L356:
    sltiu x13, x7, 1431
    lbu x27, 29(x2)
    srli x13, x10, 11
    lbu x13, 16(x2)
    sw x29, 36(x2)
    lb x9, 7(x2)
    sb x25, 51(x2)
    addi x24, x5, 507
    and x23, x14, x17
    sw x21, -44(x2)
    andi x22, x30, 1323
    beq x28, x18, L357
    lb x28, 62(x2)
    add x24, x23, x15
    blt x30, x7, L358
    or x1, x31, x18
L357:
    sll x1, x6, x5
    slti x22, x17, -1190
    sb x6, -62(x2)
L358:
    sltiu x26, x13, -124
    auipc x24, 863394
    ori x16, x24, -1714
    srl x21, x26, x10
    sw x26, 0(x2)
    srai x14, x13, 29
    ori x28, x10, -206
    sra x8, x19, x14
    xori x11, x23, -1352
    sltu x19, x21, x14
    slli x18, x19, 8
    lw x28, 0(x2)
    sltiu x9, x20, -1565
    lw x4, -4(x2)
    lbu x12, -27(x2)
    lb x8, 47(x2)
    sll x12, x22, x19
    addi x21, x21, -1846
    sltiu x29, x3, 1486
    and x9, x26, x31
    andi x9, x6, 1219
    srli x22, x8, 29
    add x1, x12, x31
    sra x5, x18, x10
    ori x15, x24, -216
    srl x19, x28, x7
    lb x10, -19(x2)
    sh x30, -2(x2)
    srai x9, x9, 0
    lb x6, 53(x2)
    slli x28, x9, 23
    ori x14, x25, -1162
    sltu x13, x14, x8
    sub x27, x25, x27
    xori x27, x7, 1476
    lhu x17, 18(x2)
    srl x18, x23, x13
    sltiu x7, x31, -347
    bgeu x15, x22, L359
    sw x27, -60(x2)
    srl x7, x14, x20
    ori x1, x1, -15
    srai x17, x28, 7
L359:
    sltiu x20, x9, -881
    andi x21, x22, 947
    bgeu x28, x5, L360
    sw x22, -32(x2)
    slt x24, x16, x13
    bgeu x20, x23, L361
    lbu x18, 2(x2)
L360:
    addi x9, x18, -791
L361:
    sw x17, -36(x2)
    sub x14, x7, x28
    sh x21, -54(x2)
    and x3, x29, x13
    srai x9, x24, 18
    sltiu x27, x11, -1193
    or x25, x1, x27
    sb x10, -13(x2)
    srai x20, x0, 30
    slt x3, x31, x31
    or x26, x3, x17
    srl x20, x3, x16
    slt x24, x21, x10
    lw x8, 12(x2)
    sra x17, x25, x25
    srai x27, x16, 18
    sll x13, x6, x26
    sltu x16, x27, x14
    add x7, x5, x7
    sltu x26, x18, x25
    sw x15, 48(x2)
    lh x10, 44(x2)
    sll x4, x17, x11
    sltiu x0, x13, 155
    lh x4, 0(x2)
    add x24, x4, x31
    sltu x15, x29, x19
    addi x28, x1, 1993
    slt x9, x11, x27
    and x24, x10, x26
    ori x28, x17, -1404
    sltiu x21, x4, 1677
    slli x8, x29, 26
    or x12, x28, x3
    beq x6, x15, L362
    lhu x26, -30(x2)
L362:
    srli x5, x27, 30
    andi x22, x14, -1430
    sw x1, -24(x2)
    beq x29, x30, L363
    xor x23, x27, x24
    or x22, x21, x26
L363:
    jal x6, L364
    lh x3, 24(x2)
    srai x7, x11, 4
    beq x5, x0, L365
L364:
    sub x6, x9, x10
    lbu x10, -27(x2)
    or x31, x14, x22
    or x14, x30, x28
L365:
    sltu x22, x29, x29
    ori x21, x11, 341
    jal x14, L366
    srai x25, x17, 11
L366:
    slt x23, x4, x30
    sw x11, -48(x2)
    slli x22, x29, 16
    srai x15, x4, 0
    sub x30, x6, x20
    lhu x16, -50(x2)
    sw x6, -60(x2)
    sra x23, x13, x5
    slli x22, x29, 22
    sra x12, x5, x29
    slti x19, x15, 57
    beq x5, x26, L367
    slli x15, x8, 25
    lh x19, 16(x2)
L367:
    blt x8, x31, L368
    and x8, x16, x23
    andi x15, x4, 853
    lbu x8, 10(x2)
    sra x19, x20, x30
L368:
    srai x20, x28, 12
    sh x16, -54(x2)
    blt x28, x22, L369
    xori x22, x16, -1485
    srli x21, x26, 23
    or x14, x31, x21
L369:
    slti x15, x19, 1358
    andi x17, x22, 245
    sltu x10, x29, x25
    xori x30, x31, 976
    lb x11, 24(x2)
    srl x8, x11, x8
    srai x3, x21, 12
    sltiu x28, x16, 1239
    srl x11, x15, x24
    blt x11, x1, L370
    or x6, x7, x13
    sb x17, -28(x2)
    ori x14, x7, 2013
    sb x23, 23(x2)
L370:
    sw x25, -8(x2)
    xori x27, x11, -708
    lw x23, 28(x2)
    ori x10, x14, 965
    andi x15, x27, -1504
    srai x21, x1, 10
    sh x3, -40(x2)
    ori x8, x25, 666
    sltu x12, x23, x27
    srl x28, x4, x10
    slt x1, x29, x3
    srl x22, x3, x22
    sltu x4, x21, x4
    sltiu x4, x22, 1526
    xor x8, x16, x20
    bltu x9, x26, L371
    ori x16, x28, 1006
    andi x11, x24, -1866
    andi x20, x22, 70
L371:
    sb x15, -49(x2)
    xori x21, x20, 549
    and x28, x25, x23
    srl x25, x0, x26
    lh x21, -64(x2)
    ori x13, x10, -490
    or x16, x20, x1
    lhu x8, 12(x2)
    lhu x19, -44(x2)
    add x12, x0, x8
    slti x24, x17, -1272
    sub x13, x29, x12
    sll x8, x21, x14
    sltiu x13, x1, -166
    slli x9, x9, 13
    sra x13, x14, x28
    xori x12, x22, 685
    sll x14, x7, x30
    srai x26, x12, 28
    andi x5, x1, 714
    jal x4, L372
    or x13, x17, x31
L372:
    sb x7, -30(x2)
    la x2, saved
    sw x1, 4(x2)
    sw x3, 12(x2)
    sw x4, 16(x2)
    sw x5, 20(x2)
    sw x6, 24(x2)
    sw x7, 28(x2)
    sw x8, 32(x2)
    sw x9, 36(x2)
    sw x10, 40(x2)
    sw x11, 44(x2)
    sw x12, 48(x2)
    sw x13, 52(x2)
    sw x14, 56(x2)
    sw x15, 60(x2)
    sw x16, 64(x2)
    sw x17, 68(x2)
    sw x18, 72(x2)
    sw x19, 76(x2)
    sw x20, 80(x2)
    sw x21, 84(x2)
    sw x22, 88(x2)
    sw x23, 92(x2)
    sw x24, 96(x2)
    sw x25, 100(x2)
    sw x26, 104(x2)
    sw x27, 108(x2)
    sw x28, 112(x2)
    sw x29, 116(x2)
    sw x30, 120(x2)
    sw x31, 124(x2)
    li s0, 0x12345678
    la s1, saved
    addi s2, s1, 128
L373:
    lw a0, 0(s1)
    slli t5, s0, 5
    srli t6, s0, 27
    or t5, t5, t6
    add s0, t5, a0
    addi s1, s1, 4
    bne s1, s2, L373
    call print
    # screen characters
    li s0, 0x12345678
    li a1, 0x30000000
    li a2, 805315968
    li a3, 3840
    li a4, 1
L374:
    sw a3, 0(a1)
    add a3, a3, a4
    addi a1, a1, 4
    bne a1, a2, L374
    li t0, 0
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L375:
    lw t3, 0(t1)
    bltu t3, t2, L375
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    # screen mixed
    li s0, 0x12345678
    li a1, 0x30000000
    li a2, 805315968
    li a3, 4660
    li a4, 40503
L376:
    sw a3, 0(a1)
    add a3, a3, a4
    addi a1, a1, 4
    bne a1, a2, L376
    li t0, 0
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L377:
    lw t3, 0(t1)
    bltu t3, t2, L377
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    # screen scroll 1
    li s0, 0x12345678
    li t0, 1
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L378:
    lw t3, 0(t1)
    bltu t3, t2, L378
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    # screen scroll 17
    li s0, 0x12345678
    li t0, 17
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L379:
    lw t3, 0(t1)
    bltu t3, t2, L379
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    # screen scroll 29
    li s0, 0x12345678
    li t0, 29
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L380:
    lw t3, 0(t1)
    bltu t3, t2, L380
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    # screen rewrite
    li s0, 0x12345678
    li a1, 0x30000000
    li a2, 805315968
    li a3, 42435
    li a4, 15625
L382:
    sw a3, 0(a1)
    add a3, a3, a4
    addi a1, a1, 4
    bne a1, a2, L382
    li a1, 805315964
    li a2, 0x30000000
    li a3, 0x5A3C
L381:
    sw a3, 0(a1)
    xori a3, a3, -1
    sw a3, 0(a1)
    addi a3, a3, 0x111
    addi a1, a1, -12
    bgeu a1, a2, L381
    li t0, 0
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L383:
    lw t3, 0(t1)
    bltu t3, t2, L383
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    # screen corners
    li s0, 0x12345678
    li a1, 0x30000000
    li a2, 805315968
    li a3, 32
    li a4, 0
L384:
    sw a3, 0(a1)
    add a3, a3, a4
    addi a1, a1, 4
    bne a1, a2, L384
    li a1, 805306368
    li a0, 0x1E41
    sw a0, 0(a1)
    li a1, 805306684
    li a0, 0x1E41
    sw a0, 0(a1)
    li a1, 805315648
    li a0, 0x1E41
    sw a0, 0(a1)
    li a1, 805315964
    li a0, 0x1E41
    sw a0, 0(a1)
    li t0, 0
    li t1, 0x40000000
    sw t0, 0(t1)
    li t1, 0x50000000
    lw t2, 0(t1)
    addi t2, t2, 50
L385:
    lw t3, 0(t1)
    bltu t3, t2, L385
    li t1, 0x60000000
    lw s0, 0(t1)
    call print
    li a0, 69
    call send
    li a0, 78
    call send
    li a0, 68
    call send
    li a0, 10
    call send
    la t0, passes            # count finished passes on the LEDs
    lw t1, 0(t0)
    addi t1, t1, 1
    sw t1, 0(t0)
    srli t1, t1, 4
    li t2, 0x20000000
    sw t1, 0(t2)
    j start
    
send:                    # sends the byte in a0
    li t0, 0x10000000
wait:
    lw t1, 0(t0)
    bnez t1, wait
    sw a0, 0(t0)
    ret
    
print:                   # sends s0 as hexadecimal
    mv s11, ra
    li s10, 28
print_digit:
    srl a0, s0, s10
    andi a0, a0, 15
    la t0, digits
    add t0, t0, a0
    lbu a0, 0(t0)
    call send
    addi s10, s10, -4
    bge s10, x0, print_digit
    li a0, 10
    call send
    jalr x0, 0(s11)
    
digits: .word 0x33323130, 0x37363534, 0x62613938, 0x66656463
passes: .word 0
values: .word 0x0, 0x1, 0x2, 0x5, 0x1f, 0x20, 0x7f, 0x80
values_middle: .word 0xffff, 0x8000, 0x7fffffff, 0x80000000, 0x80000001, 0xffffffff, 0xdeadbeef, 0x12345678
values_end: .word 0
scratch: .space 64
scratch_middle: .space 64
saved: .space 128
