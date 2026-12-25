// RISC-V computer with HDMI for the Tang Nano 9K.
// The processor writes text to an 80x30 screen shown at 640x480, 60 Hz.
module top (
    input  wire       clk,         // 27 MHz crystal on the board
    output wire [5:0] led,         // active low
    input  wire       uart_rx,     // from the PC through the USB cable
    output wire       uart_tx,     // to the PC through the USB cable
    output wire       tmds_clk_p,
    output wire       tmds_clk_n,
    output wire [2:0] tmds_d_p,    // 0 = blue, 1 = green, 2 = red
    output wire [2:0] tmds_d_n
);

    wire clk_5x;      // 126 MHz, sends two bits per cycle
    wire clk_pixel;   // 25.2 MHz, one pixel per cycle
    wire pll_locked;

    clocks clocks_i (
        .clk_27m   (clk),
        .clk_5x    (clk_5x),
        .clk_pixel (clk_pixel),
        .locked    (pll_locked)
    );

    // Hold reset until the PLL is stable, then release it on a pixel clock edge
    reg [3:0] reset_shift = 4'b1111;
    always @(posedge clk_pixel or negedge pll_locked) begin
        if (!pll_locked)
            reset_shift <= 4'b1111;
        else
            reset_shift <= {reset_shift[2:0], 1'b0};
    end
    wire reset = reset_shift[3];

    wire [9:0] x, y;
    wire       hsync, vsync, visible, frame_start;

    video_timing timing_i (
        .clk         (clk_pixel),
        .reset       (reset),
        .x           (x),
        .y           (y),
        .hsync       (hsync),
        .vsync       (vsync),
        .visible     (visible),
        .frame_start (frame_start)
    );

    wire [7:0]  red, green, blue;
    wire        screen_write;
    wire [11:0] screen_addr;
    wire [15:0] screen_data;
    wire [4:0]  screen_top_row;
    wire [31:0] frame_checksum;

    text_screen screen_i (
        .clk        (clk_pixel),
        .write      (screen_write),
        .write_addr (screen_addr),
        .write_data (screen_data),
        .top_row    (screen_top_row),
        .x          (x),
        .y          (y),
        .red        (red),
        .green      (green),
        .blue       (blue)
    );

    // The screen takes three clocks to produce a colour, so delay these to match
    reg [2:0] hsync_d, vsync_d, visible_d;
    always @(posedge clk_pixel) begin
        hsync_d   <= {hsync_d[1:0], hsync};
        vsync_d   <= {vsync_d[1:0], vsync};
        visible_d <= reset ? 3'b000 : {visible_d[1:0], visible};
    end

    frame_check check_i (
        .clk      (clk_pixel),
        .reset    (reset),
        .pixel    ({red, green, blue}),
        .visible  (visible_d[2]),
        .vsync    (vsync_d[2]),
        .checksum (frame_checksum)
    );

    hdmi_out hdmi_i (
        .clk_pixel  (clk_pixel),
        .clk_5x     (clk_5x),
        .reset      (reset),
        .red        (red),
        .green      (green),
        .blue       (blue),
        .hsync      (hsync_d[2]),
        .vsync      (vsync_d[2]),
        .visible    (visible_d[2]),
        .tmds_clk_p (tmds_clk_p),
        .tmds_clk_n (tmds_clk_n),
        .tmds_d_p   (tmds_d_p),
        .tmds_d_n   (tmds_d_n)
    );

    wire [2:0] cpu_leds;
    wire       cpu_halted;

    computer computer_i (
        .clk            (clk_pixel),
        .reset          (reset),
        .uart_rx        (uart_rx),
        .uart_tx        (uart_tx),
        .leds           (cpu_leds),
        .halted         (cpu_halted),
        .screen_write   (screen_write),
        .screen_addr    (screen_addr),
        .screen_data    (screen_data),
        .screen_top_row (screen_top_row),
        .frame_checksum (frame_checksum)
    );

    // LED 0 blinks about once a second while video is running, LED 1 = PLL locked,
    // LEDs 2 to 4 belong to the program, LED 5 = processor stopped
    reg [5:0] frame_count = 0;
    always @(posedge clk_pixel) begin
        if (reset)
            frame_count <= 0;
        else if (frame_start)
            frame_count <= frame_count + 1'b1;
    end

    assign led = ~{cpu_halted, cpu_leds, pll_locked, frame_count[5]};

endmodule
