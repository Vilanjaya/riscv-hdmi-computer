`timescale 1ns/1ps
// Measures two whole frames against the 640x480 at 60 Hz standard
module tb_video_timing;
    reg clk = 0, reset = 1;
    always #5 clk = ~clk;

    wire [9:0] x, y;
    wire hsync, vsync, visible, frame_start;
    video_timing dut (clk, reset, x, y, hsync, vsync, visible, frame_start);

    integer clocks = 0, pixels = 0, hlow = 0, vlow = 0, starts = 0, hpulses = 0, errors = 0;
    reg hsync_old = 1;

    task check(input integer got, input integer want, input [8*16-1:0] name);
        if (got !== want) begin
            errors = errors + 1;
            $display("FAIL %0s: got %0d, want %0d", name, got, want);
        end
    endtask

    initial begin
        repeat (3) @(posedge clk);
        @(negedge clk) reset = 0;
        repeat (2 * 800 * 525) begin
            pixels  = pixels + visible;
            hlow    = hlow + !hsync;
            vlow    = vlow + !vsync;
            starts  = starts + frame_start;
            hpulses = hpulses + (hsync_old && !hsync);
            if (!hsync && !(x >= 656 && x < 752)) errors = errors + 1;
            if (!vsync && !(y >= 490 && y < 492)) errors = errors + 1;
            hsync_old = hsync;
            @(negedge clk);
        end
        check(pixels, 2 * 640 * 480, "visible pixels");
        check(hlow, 2 * 96 * 525, "hsync width");
        check(vlow, 2 * 2 * 800, "vsync width");
        check(starts, 2, "frames");
        check(hpulses, 2 * 525, "lines");
        check(x + y, 0, "wrap");
        if (errors == 0) $display("PASS video_timing");
        else $display("FAILED video_timing, %0d errors", errors);
        $finish;
    end
endmodule
