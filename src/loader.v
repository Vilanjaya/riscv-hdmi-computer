// Puts a new program from the PC into memory. It works without any help from
// the processor, so a program that has crashed can always be replaced.
//
// The PC sends:  A5 5A C3 3C, number of words (2 bytes), the words, checksum
// The answer is: 06 if it arrived correctly, 15 (hexadecimal) if it did not
//
// Sending A5 5A C3 3D asks for the checksum of the picture on the screen.
// The answer is 16 (hexadecimal) and then the four bytes from frame_check.v
//
// The processor is held in reset while loading and starts from address 0 after.
module loader (
    input  wire        clk,
    input  wire        reset,

    input  wire        rx_valid,
    input  wire [7:0]  rx_data,
    output wire        for_program,   // this byte is a key press, not for us
    output reg         hold_cpu,

    output reg         write,
    output reg  [12:0] word_addr,
    output reg  [31:0] wdata,

    input  wire [31:0] frame_checksum,
    input  wire        tx_busy,
    output wire        reply_waiting,
    output wire        reply,
    output wire [7:0]  reply_data
);

    localparam IDLE = 2'd0, LENGTH = 2'd1, WORDS = 2'd2, CHECKSUM = 2'd3;

    reg [1:0]  state;
    reg [1:0]  byte_number;
    reg [23:0] received;              // the last three bytes, newest at the top
    reg [13:0] words_left;
    reg [12:0] next_addr;
    reg [31:0] checksum;
    reg [21:0] silence;               // counts to about 1/6 of a second
    reg [39:0] reply_bytes;           // sent from the bottom up
    reg [2:0]  replies_left;

    wire [31:0] word = {rx_data, received};

    // Bytes that follow the start of a command are part of it, not key presses
    wire idle    = (state == IDLE);
    wire command = (rx_data == 8'hA5) ||
                   (rx_data == 8'h5A && received[23:16] == 8'hA5) ||
                   (rx_data == 8'hC3 && received[23:8] == 16'h5AA5) ||
                   (rx_data[7:1] == 7'b0011110 && received == 24'hC35AA5);
    assign for_program = rx_valid && idle && !command;

    assign reply_waiting = (replies_left != 0);
    assign reply         = reply_waiting && !tx_busy;
    assign reply_data    = reply_bytes[7:0];

    always @(posedge clk) begin
        write <= 0;
        if (reply) begin
            reply_bytes  <= reply_bytes >> 8;
            replies_left <= replies_left - 1'b1;
        end

        if (reset) begin
            state         <= IDLE;
            hold_cpu      <= 0;
            replies_left  <= 0;
            received      <= 0;
        end else if (rx_valid) begin
            silence     <= 0;
            received    <= word[31:8];
            byte_number <= byte_number + 1'b1;

            case (state)
                IDLE: if (word == 32'h3CC35AA5) begin
                    state       <= LENGTH;
                    hold_cpu    <= 1;
                    byte_number <= 0;
                    next_addr   <= 0;
                    checksum    <= 0;
                end else if (word == 32'h3DC35AA5) begin
                    reply_bytes  <= {frame_checksum, 8'h16};
                    replies_left <= 5;
                end

                LENGTH: if (byte_number == 1) begin
                    words_left  <= word[29:16];
                    byte_number <= 0;
                    state       <= WORDS;
                end

                WORDS: if (byte_number == 3) begin
                    write      <= 1;
                    word_addr  <= next_addr;
                    wdata      <= word;
                    next_addr  <= next_addr + 1'b1;
                    checksum   <= {checksum[30:0], checksum[31]} + word;
                    words_left <= words_left - 1'b1;
                    if (words_left == 1)
                        state <= CHECKSUM;
                end

                CHECKSUM: if (byte_number == 3) begin
                    state         <= IDLE;
                    replies_left  <= 1;
                    reply_bytes   <= (word == checksum) ? 40'h06 : 40'h15;
                    hold_cpu      <= (word != checksum);   // never run a bad program
                end
            endcase
        end else if (!idle) begin
            // Give up if the PC stops in the middle
            silence <= silence + 1'b1;
            if (&silence) begin
                state         <= IDLE;
                replies_left  <= 1;
                reply_bytes   <= 40'h15;
            end
        end
    end

endmodule
