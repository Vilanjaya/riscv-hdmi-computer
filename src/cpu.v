// A 32 bit RISC-V processor (RV32I, no interrupts or CSRs).
//
// Each instruction moves through these steps, one per clock:
//   FETCH -> DECODE -> EXECUTE -> WRITEBACK            4 clocks (most)
//   FETCH -> DECODE -> EXECUTE -> MEMORY -> WRITEBACK  5 clocks (load, store)
//
// Memory answers one clock after it is given an address.
module cpu (
    input  wire        clk,
    input  wire        reset,
    output wire [31:0] mem_addr,
    output reg  [31:0] mem_wdata,
    output wire [3:0]  mem_write,    // one bit per byte
    input  wire [31:0] mem_rdata,
    output wire        halted        // stopped by ecall, ebreak or an error
);

    localparam FETCH = 3'd0, DECODE = 3'd1, EXECUTE = 3'd2,
               MEMORY = 3'd3, WRITEBACK = 3'd4, HALT = 3'd5;

    reg [2:0]  state;
    reg [31:0] pc;
    reg [31:0] instr;
    reg [31:0] result;        // value for the destination register
    reg [31:0] address;       // load or store address
    reg [3:0]  store_bytes;

    assign halted    = (state == HALT);
    assign mem_addr  = (state == MEMORY) ? address : pc;
    assign mem_write = (state == MEMORY && is_store) ? store_bytes : 4'b0000;

    // ---------------------------------------------------------------- decode

    wire [6:0] opcode = instr[6:0];
    wire [4:0] rd     = instr[11:7];
    wire [2:0] funct3 = instr[14:12];
    wire [6:0] funct7 = instr[31:25];

    wire is_lui    = (opcode == 7'b0110111);
    wire is_auipc  = (opcode == 7'b0010111);
    wire is_jal    = (opcode == 7'b1101111);
    wire is_jalr   = (opcode == 7'b1100111) && (funct3 == 3'b000);
    wire is_branch = (opcode == 7'b1100011) && (funct3[2:1] != 2'b01);
    wire is_load   = (opcode == 7'b0000011) && (funct3 != 3'b011) && (funct3[2:1] != 2'b11);
    wire is_store  = (opcode == 7'b0100011) && (funct3 <= 3'b010);
    wire is_fence  = (opcode == 7'b0001111);

    // Bit 30 picks subtract or arithmetic shift, other funct7 bits must be 0
    wire is_shift   = (funct3 == 3'b001) || (funct3 == 3'b101);
    wire funct7_ok  = (funct7 == 7'b0000000) ||
                      (funct7 == 7'b0100000 && (funct3 == 3'b101 ||
                                                (funct3 == 3'b000 && opcode[5])));
    wire is_alu_reg = (opcode == 7'b0110011) && funct7_ok;
    wire is_alu_imm = (opcode == 7'b0010011) && (!is_shift || funct7_ok);

    wire known = is_lui || is_auipc || is_jal || is_jalr || is_branch || is_load ||
                 is_store || is_fence || is_alu_reg || is_alu_imm;

    wire [31:0] imm_i = {{20{instr[31]}}, instr[31:20]};
    wire [31:0] imm_s = {{20{instr[31]}}, instr[31:25], instr[11:7]};
    wire [31:0] imm_b = {{20{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0};
    wire [31:0] imm_u = {instr[31:12], 12'b0};
    wire [31:0] imm_j = {{12{instr[31]}}, instr[19:12], instr[20], instr[30:21], 1'b0};

    // ------------------------------------------------------------- registers

    // Two copies, so both source registers can be read at the same time.
    // The register numbers come straight from memory during DECODE.
    reg [31:0] regs_a [0:31];
    reg [31:0] regs_b [0:31];
    reg [31:0] read_a, read_b;

    wire        reg_write = (state == WRITEBACK) && (rd != 0) &&
                            !is_store && !is_branch && !is_fence;
    wire [31:0] reg_wdata = is_load ? load_value : result;

    always @(posedge clk) begin
        if (reg_write)
            regs_a[rd] <= reg_wdata;
        read_a <= regs_a[mem_rdata[19:15]];
    end

    always @(posedge clk) begin
        if (reg_write)
            regs_b[rd] <= reg_wdata;
        read_b <= regs_b[mem_rdata[24:20]];
    end

    // Register x0 always reads as zero
    wire [31:0] rs1 = (instr[19:15] == 0) ? 32'd0 : read_a;
    wire [31:0] rs2 = (instr[24:20] == 0) ? 32'd0 : read_b;

    // ------------------------------------------------------------------- ALU

    wire [31:0] alu_b = is_alu_reg ? rs2 : imm_i;
    wire        subtract = is_alu_reg && funct7[5];

    // One extra bit on the left makes the arithmetic shift copy the sign
    wire signed [32:0] shift_in  = {funct7[5] & rs1[31], rs1};
    wire signed [32:0] shift_out = shift_in >>> alu_b[4:0];

    reg [31:0] alu;
    always @(*) begin
        case (funct3)
            3'b000: alu = subtract ? rs1 - alu_b : rs1 + alu_b;
            3'b001: alu = rs1 << alu_b[4:0];
            3'b010: alu = {31'd0, $signed(rs1) < $signed(alu_b)};
            3'b011: alu = {31'd0, rs1 < alu_b};
            3'b100: alu = rs1 ^ alu_b;
            3'b101: alu = shift_out[31:0];
            3'b110: alu = rs1 | alu_b;
            3'b111: alu = rs1 & alu_b;
        endcase
    end

    // ---------------------------------------------------- branches and jumps

    wire equal         = (rs1 == rs2);
    wire less_signed   = ($signed(rs1) < $signed(rs2));
    wire less_unsigned = (rs1 < rs2);

    // funct3[0] flips the answer: beq/bne, blt/bge, bltu/bgeu
    wire condition = !funct3[2] ? equal : (funct3[1] ? less_unsigned : less_signed);
    wire taken     = is_branch && (condition != funct3[0]);

    wire [31:0] pc_plus_4   = pc + 32'd4;
    wire [31:0] jalr_target = rs1 + imm_i;

    reg [31:0] next_pc;
    always @(*) begin
        if      (is_jal)  next_pc = pc + imm_j;
        else if (is_jalr) next_pc = {jalr_target[31:1], 1'b0};
        else if (taken)   next_pc = pc + imm_b;
        else              next_pc = pc_plus_4;
    end

    // ------------------------------------------------------ loads and stores

    wire [31:0] data_address = rs1 + (is_store ? imm_s : imm_i);

    // Halfwords must start at an even address, words at a multiple of four
    wire misaligned = (is_load || is_store) &&
                      ((funct3[1:0] == 2'b01 && data_address[0]) ||
                       (funct3[1:0] == 2'b10 && data_address[1:0] != 0));

    wire [31:0] load_shifted = mem_rdata >> {address[1:0], 3'b000};
    reg  [31:0] load_value;
    always @(*) begin
        case (funct3)
            3'b000:  load_value = {{24{load_shifted[7]}},  load_shifted[7:0]};    // lb
            3'b001:  load_value = {{16{load_shifted[15]}}, load_shifted[15:0]};   // lh
            3'b100:  load_value = {24'd0, load_shifted[7:0]};                     // lbu
            3'b101:  load_value = {16'd0, load_shifted[15:0]};                    // lhu
            default: load_value = mem_rdata;                                      // lw
        endcase
    end

    // ---------------------------------------------------------- step by step

    always @(posedge clk) begin
        if (reset) begin
            state <= FETCH;
            pc    <= 32'd0;
        end else begin
            case (state)
                FETCH: state <= DECODE;

                DECODE: begin
                    instr <= mem_rdata;
                    state <= EXECUTE;
                end

                EXECUTE: begin
                    address <= data_address;

                    // Copy the value into every position it could be stored at
                    case (funct3[1:0])
                        2'b00: begin
                            mem_wdata   <= {4{rs2[7:0]}};
                            store_bytes <= 4'b0001 << data_address[1:0];
                        end
                        2'b01: begin
                            mem_wdata   <= {2{rs2[15:0]}};
                            store_bytes <= 4'b0011 << data_address[1:0];
                        end
                        default: begin
                            mem_wdata   <= rs2;
                            store_bytes <= 4'b1111;
                        end
                    endcase

                    if      (is_lui)            result <= imm_u;
                    else if (is_auipc)          result <= pc + imm_u;
                    else if (is_jal || is_jalr) result <= pc_plus_4;
                    else                        result <= alu;

                    if (!known || misaligned || next_pc[1:0] != 0) begin
                        state <= HALT;       // pc stays on the bad instruction
                    end else begin
                        pc    <= next_pc;
                        state <= (is_load || is_store) ? MEMORY : WRITEBACK;
                    end
                end

                MEMORY:    state <= WRITEBACK;
                WRITEBACK: state <= FETCH;
                default:   state <= HALT;
            endcase
        end
    end

endmodule
