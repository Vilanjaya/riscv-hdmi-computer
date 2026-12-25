// Adds up every visible pixel of a frame. Programs can read the total and
// compare it with the right answer, which tests the picture without a camera.
module frame_check (
    input  wire        clk,
    input  wire        reset,
    input  wire [23:0] pixel,
    input  wire        visible,
    input  wire        vsync,        // active low
    output reg  [31:0] checksum      // total for the last whole frame
);

    reg [31:0] total;
    reg        vsync_old;

    always @(posedge clk) begin
        vsync_old <= vsync;
        if (reset) begin
            total    <= 0;
            checksum <= 0;
        end else if (vsync_old && !vsync) begin
            checksum <= total;
            total    <= 0;
        end else if (visible) begin
            // Rotating first makes the order of the pixels matter
            total <= {total[30:0], total[31]} + {8'd0, pixel};
        end
    end

endmodule
