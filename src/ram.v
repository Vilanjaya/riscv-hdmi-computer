// 32 KB of memory. The program is loaded into it when the FPGA starts.
//
// It is made of four 8 KB banks, and each bank of four byte wide blocks so
// that single bytes can be written. The banks are written out by hand because
// the tools would otherwise build blocks that hold 2 bits of every byte, and
// those gave wrong data on the real chip (see firmware/memory_test.s).
module ram (
    input  wire        clk,
    input  wire [12:0] word_addr,
    input  wire [3:0]  write,
    input  wire [31:0] wdata,
    output wire [31:0] rdata
);

    wire [1:0]  bank   = word_addr[12:11];
    wire [10:0] offset = word_addr[10:0];
    wire [31:0] rdata0, rdata1, rdata2, rdata3;

    ram_block #("firmware/ram00.hex") b00 (clk, offset, write[0] && bank == 0, wdata[7:0],   rdata0[7:0]);
    ram_block #("firmware/ram01.hex") b01 (clk, offset, write[1] && bank == 0, wdata[15:8],  rdata0[15:8]);
    ram_block #("firmware/ram02.hex") b02 (clk, offset, write[2] && bank == 0, wdata[23:16], rdata0[23:16]);
    ram_block #("firmware/ram03.hex") b03 (clk, offset, write[3] && bank == 0, wdata[31:24], rdata0[31:24]);

    ram_block #("firmware/ram10.hex") b10 (clk, offset, write[0] && bank == 1, wdata[7:0],   rdata1[7:0]);
    ram_block #("firmware/ram11.hex") b11 (clk, offset, write[1] && bank == 1, wdata[15:8],  rdata1[15:8]);
    ram_block #("firmware/ram12.hex") b12 (clk, offset, write[2] && bank == 1, wdata[23:16], rdata1[23:16]);
    ram_block #("firmware/ram13.hex") b13 (clk, offset, write[3] && bank == 1, wdata[31:24], rdata1[31:24]);

    ram_block #("firmware/ram20.hex") b20 (clk, offset, write[0] && bank == 2, wdata[7:0],   rdata2[7:0]);
    ram_block #("firmware/ram21.hex") b21 (clk, offset, write[1] && bank == 2, wdata[15:8],  rdata2[15:8]);
    ram_block #("firmware/ram22.hex") b22 (clk, offset, write[2] && bank == 2, wdata[23:16], rdata2[23:16]);
    ram_block #("firmware/ram23.hex") b23 (clk, offset, write[3] && bank == 2, wdata[31:24], rdata2[31:24]);

    ram_block #("firmware/ram30.hex") b30 (clk, offset, write[0] && bank == 3, wdata[7:0],   rdata3[7:0]);
    ram_block #("firmware/ram31.hex") b31 (clk, offset, write[1] && bank == 3, wdata[15:8],  rdata3[15:8]);
    ram_block #("firmware/ram32.hex") b32 (clk, offset, write[2] && bank == 3, wdata[23:16], rdata3[23:16]);
    ram_block #("firmware/ram33.hex") b33 (clk, offset, write[3] && bank == 3, wdata[31:24], rdata3[31:24]);

    // Data arrives a clock after the address, so remember which bank was asked
    reg [1:0] bank_old;
    always @(posedge clk)
        bank_old <= bank;

    assign rdata = bank_old[1] ? (bank_old[0] ? rdata3 : rdata2)
                               : (bank_old[0] ? rdata1 : rdata0);

endmodule


// One memory block of the FPGA: 2048 bytes
module ram_block #(
    parameter FILE = ""
) (
    input  wire        clk,
    input  wire [10:0] addr,
    input  wire        write,
    input  wire [7:0]  wdata,
    output reg  [7:0]  rdata
);

    reg [7:0] mem [0:2047];
    initial $readmemh(FILE, mem);

    always @(posedge clk) begin
        if (write)
            mem[addr] <= wdata;
        else
            rdata <= mem[addr];
    end

endmodule
