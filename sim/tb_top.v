`timescale 1ns/1ps
// Acts like a monitor: reads the serial HDMI pins of the full design, decodes
// them and saves one frame as frame.ppm. Uses Gowin's models of the chip.
module tb_top;
    reg clk = 0;
    always #18.5185 clk = ~clk;
    GSR GSR (.GSRI(1'b1));

    wire [5:0] led;
    wire cp, cn;
    wire [2:0] dp, dn;
    wire uart_tx;
    top dut (clk, led, 1'b1, uart_tx, cp, cn, dp, dn);

    reg [9:0] sh_c = 0, sh_b = 0, sh_g = 0, sh_r = 0;
    integer phase = 0, aligned = 0, file, errors = 0;
    integer px = 0, lines = 0, pixels = 0, state = 0;
    reg vs = 1, vs_old = 1, was_visible = 0;

    function [7:0] decode(input [9:0] c);
        reg [7:0] d;
        begin
            d = c[9] ? ~c[7:0] : c[7:0];
            decode = c[8] ? d ^ {d[6:0], 1'b0} : {~(d[7:1] ^ d[6:0]), d[0]};
        end
    endfunction

    function is_control(input [9:0] c);
        is_control = (c == 10'h354) || (c == 10'h0AB) || (c == 10'h154) || (c == 10'h2AB);
    endfunction

    task pixel;
        begin
            if (is_control(sh_b)) begin
                vs = (sh_b == 10'h154) || (sh_b == 10'h2AB);
                if (state == 1 && !(is_control(sh_g) && is_control(sh_r))) errors = errors + 1;
                if (was_visible && state == 1) begin
                    lines = lines + 1;
                    if (px != 640) errors = errors + 1;
                end
                px = 0;
                was_visible = 0;
                if (vs_old && !vs) begin        // vsync begins: a frame ended
                    if (state == 1) begin
                        $fclose(file);
                        if (lines != 480 || pixels != 307200) errors = errors + 1;
                        $display("captured %0d lines, %0d pixels", lines, pixels);
                        if (errors == 0) $display("PASS top");
                        else $display("FAILED top, %0d errors", errors);
                        $finish;
                    end
                end
                vs_old = vs;
            end else if (state == 1) begin
                $fwrite(file, "%0d %0d %0d\n", decode(sh_r), decode(sh_g), decode(sh_b));
                px = px + 1;
                pixels = pixels + 1;
                was_visible = 1;
            end
        end
    endtask

    // Sample each bit in the middle. The video starts at the top of a frame.
    always @(dut.clk_5x) if (dut.reset === 1'b0) begin
        #1.9;
        if ((cp ^ cn) !== 1'b1 || (^(dp ^ dn)) !== 1'b1) begin
            if (aligned) errors = errors + 1;
        end
        sh_c = {cp, sh_c[9:1]};
        sh_b = {dp[0], sh_b[9:1]};
        sh_g = {dp[1], sh_g[9:1]};
        sh_r = {dp[2], sh_r[9:1]};
        if (!aligned) begin
            // a real monitor also finds the word boundary from control codes
            if (sh_c == 10'b0000011111 && is_control(sh_b)) begin
                aligned = 1;
                phase = 0;
                state = 1;
            end
        end else begin
            phase = phase + 1;
            if (phase == 10) begin
                phase = 0;
                if (sh_c !== 10'b0000011111) errors = errors + 1;
                pixel;
            end
        end
    end

    initial begin
        file = $fopen("frame.ppm", "w");
        $fwrite(file, "P3\n640 480\n255\n");
        #40_000_000;
        $display("FAILED top, no full frame seen (aligned=%0d lines=%0d errors=%0d)", aligned, lines, errors);
        $finish;
    end
endmodule
