// Colour bars on top, a grey ramp below, a white border to show whether the
// monitor crops the edges, and a moving square to show the picture is live.
module test_pattern (
    input  wire       clk,
    input  wire       reset,
    input  wire [9:0] x,
    input  wire [9:0] y,
    input  wire       frame_start,
    output reg  [7:0] red,
    output reg  [7:0] green,
    output reg  [7:0] blue
);

    localparam SQUARE_SIZE = 32;
    localparam SQUARE_Y    = 400;

    // Slide the square left and right, two pixels per frame
    reg [9:0] square_x = 16;
    reg       moving_left = 0;

    always @(posedge clk) begin
        if (reset) begin
            square_x    <= 16;
            moving_left <= 0;
        end else if (frame_start) begin
            if (moving_left) begin
                square_x <= square_x - 2'd2;
                if (square_x <= 18)
                    moving_left <= 0;
            end else begin
                square_x <= square_x + 2'd2;
                if (square_x >= 640 - SQUARE_SIZE - 18)
                    moving_left <= 1;
            end
        end
    end

    wire border = (x == 0) || (x == 639) || (y == 0) || (y == 479);
    wire square = (x >= square_x) && (x < square_x + SQUARE_SIZE) &&
                  (y >= SQUARE_Y) && (y < SQUARE_Y + SQUARE_SIZE);

    // Eight bars, 80 pixels each: white yellow cyan green magenta red blue black
    reg [2:0] bar;    // {red, green, blue}
    always @(*) begin
        if      (x <  80) bar = 3'b111;
        else if (x < 160) bar = 3'b110;
        else if (x < 240) bar = 3'b011;
        else if (x < 320) bar = 3'b010;
        else if (x < 400) bar = 3'b101;
        else if (x < 480) bar = 3'b100;
        else if (x < 560) bar = 3'b001;
        else              bar = 3'b000;
    end

    always @(posedge clk) begin
        if (border)
            {red, green, blue} <= 24'hFFFFFF;
        else if (square)
            {red, green, blue} <= 24'hFF8000;            // orange
        else if (y < 320)
            {red, green, blue} <= {{8{bar[2]}}, {8{bar[1]}}, {8{bar[0]}}};
        else
            {red, green, blue} <= {3{x[8:1]}};           // ramp, repeats at x = 512
    end

endmodule
