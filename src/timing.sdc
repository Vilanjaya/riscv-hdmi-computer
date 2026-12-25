create_clock -name clk -period 37.037 [get_ports {clk}]
create_generated_clock -name clk_5x -source [get_ports {clk}] -master_clock clk -divide_by 3 -multiply_by 14 [get_nets {clk_5x}]
create_generated_clock -name clk_pixel -source [get_nets {clk_5x}] -master_clock clk_5x -divide_by 5 [get_nets {clk_pixel}]
