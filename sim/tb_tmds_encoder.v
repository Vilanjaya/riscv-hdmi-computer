`timescale 1ns/1ps
// Decodes what the encoder sends, and checks the line stays balanced
module tb_tmds_encoder;
    reg clk = 0, reset = 1, visible = 0;
    reg [7:0] data = 0;
    reg [1:0] control = 0;
    wire [9:0] code;
    always #5 clk = ~clk;
    tmds_encoder dut (clk, reset, data, control, visible, code);

    integer i, k, total = 0, worst = 0, errors = 0;
    reg [7:0] d, got;
    reg [9:0] want;

    initial begin
        repeat (2) @(negedge clk);
        reset = 0;
        for (i = 0; i < 4; i = i + 1) begin
            control = i;
            @(negedge clk);
            case (i)
                0: want = 10'h354;
                1: want = 10'h0AB;
                2: want = 10'h154;
                3: want = 10'h2AB;
            endcase
            if (code !== want) errors = errors + 1;
        end

        visible = 1;
        for (i = 0; i < 100000; i = i + 1) begin
            // every value in order, then long runs of one value, then random
            if (i < 256) data = i;
            else if (i < 65792) data = (i - 256) >> 8;
            else data = $random;
            @(negedge clk);
            d = code[9] ? ~code[7:0] : code[7:0];
            got[0] = d[0];
            for (k = 1; k < 8; k = k + 1)
                got[k] = code[8] ? d[k] ^ d[k-1] : ~(d[k] ^ d[k-1]);
            if (got !== data) errors = errors + 1;
            for (k = 0; k < 10; k = k + 1) total = total + (code[k] ? 1 : -1);
            if (total > worst) worst = total;
            if (-total > worst) worst = -total;
            if (total !== dut.balance) errors = errors + 1;
        end
        if (worst > 10) errors = errors + 1;
        $display("worst imbalance: %0d bits", worst);
        if (errors == 0) $display("PASS tmds_encoder");
        else $display("FAILED tmds_encoder, %0d errors", errors);
        $finish;
    end
endmodule
