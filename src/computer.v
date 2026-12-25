// The processor with its memory and devices.
//
//   0x00000000  32 KB of RAM, the program starts at address 0
//   0x10000000  write: send a byte to the PC    read: 1 while still sending
//   0x10000004  read: the last byte from the PC + 256, or 0 if there is none
//   0x20000000  write: LEDs
//   0x30000000  write: screen, one word per cell (row * 80 + column)
//   0x40000000  write: the screen row to show at the top, 0 to 29
//   0x50000000  read: milliseconds since reset
//   0x60000000  read: checksum of the last picture sent to the screen
module computer (
    input  wire        clk,
    input  wire        reset,
    input  wire        uart_rx,
    output wire        uart_tx,
    output reg  [2:0]  leds,
    output wire        halted,

    output wire        screen_write,
    output wire [11:0] screen_addr,
    output wire [15:0] screen_data,
    output reg  [4:0]  screen_top_row,
    input  wire [31:0] frame_checksum
);

    localparam CLOCKS_PER_MS = 25200;

    wire [31:0] addr, wdata, ram_rdata;
    wire [3:0]  write;
    wire [3:0]  device = addr[31:28];
    wire        uart_busy;

    // The loader can stop the processor and take over the memory
    wire        key_arrived, load_hold, load_write;
    wire        load_reply, load_reply_waiting;
    wire [12:0] load_addr;
    wire [31:0] load_data;
    wire [7:0]  load_reply_data;
    wire        cpu_reset = reset || load_hold;

    // ------------------------------------------------------------ processor

    // Data arrives a clock after the address, so remember which device it was
    reg [3:0]  device_old;
    reg [31:0] device_rdata;
    always @(posedge clk) begin
        device_old <= device;
        case (device)
            4'h1:    device_rdata <= addr[2] ? (key_waiting ? {24'd1, key} : 32'd0)
                                              : {31'd0, uart_busy || load_reply_waiting};
            4'h5:    device_rdata <= milliseconds;
            4'h6:    device_rdata <= frame_checksum;
            default: device_rdata <= 32'd0;
        endcase
    end
    wire [31:0] rdata = (device_old == 4'h0) ? ram_rdata : device_rdata;

    cpu cpu_i (
        .clk       (clk),
        .reset     (cpu_reset),
        .mem_addr  (addr),
        .mem_wdata (wdata),
        .mem_write (write),
        .mem_rdata (rdata),
        .halted    (halted)
    );

    ram ram_i (
        .clk       (clk),
        .word_addr (load_hold ? load_addr : addr[14:2]),
        .write     (load_hold ? {4{load_write}} : (device == 4'h0 ? write : 4'b0000)),
        .wdata     (load_hold ? load_data : wdata),
        .rdata     (ram_rdata)
    );

    // -------------------------------------------------------------- devices

    uart_tx uart_i (
        .clk   (clk),
        .reset (reset),
        .send  (load_reply || (device == 4'h1 && write[0])),
        .data  (load_reply ? load_reply_data : wdata[7:0]),
        .busy  (uart_busy),
        .tx    (uart_tx)
    );

    wire       rx_valid;
    wire [7:0] rx_data;

    uart_rx uart_rx_i (
        .clk   (clk),
        .reset (reset),
        .rx    (uart_rx),
        .valid (rx_valid),
        .data  (rx_data)
    );

    loader loader_i (
        .clk        (clk),
        .reset      (reset),
        .rx_valid   (rx_valid),
        .rx_data    (rx_data),
        .for_program (key_arrived),
        .hold_cpu   (load_hold),
        .write      (load_write),
        .word_addr  (load_addr),
        .wdata      (load_data),
        .frame_checksum (frame_checksum),
        .tx_busy    (uart_busy),
        .reply_waiting (load_reply_waiting),
        .reply      (load_reply),
        .reply_data (load_reply_data)
    );

    // Keep the newest byte until the program reads it
    reg       key_waiting;
    reg [7:0] key;
    always @(posedge clk) begin
        if (cpu_reset) begin
            key_waiting <= 0;
        end else if (key_arrived) begin
            key_waiting <= 1;
            key         <= rx_data;
        end else if (device == 4'h1 && addr[2] && !write[0]) begin
            key_waiting <= 0;
        end
    end

    assign screen_write = (device == 4'h3) && write[0];
    assign screen_addr  = addr[13:2];
    assign screen_data  = wdata[15:0];

    always @(posedge clk) begin
        if (cpu_reset) begin
            leds           <= 0;
            screen_top_row <= 0;
        end else if (write[0]) begin
            if (device == 4'h2) leds           <= wdata[2:0];
            if (device == 4'h4) screen_top_row <= wdata[4:0];
        end
    end

    reg [14:0] ms_count;
    reg [31:0] milliseconds;
    always @(posedge clk) begin
        if (cpu_reset) begin
            ms_count     <= 0;
            milliseconds <= 0;
        end else if (ms_count == CLOCKS_PER_MS - 1) begin
            ms_count     <= 0;
            milliseconds <= milliseconds + 1'b1;
        end else begin
            ms_count <= ms_count + 1'b1;
        end
    end

endmodule
