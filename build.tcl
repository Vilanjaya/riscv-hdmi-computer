# Run from this folder:  gw_sh build.tcl
open_project riscv_hdmi.gprj
set_option -top_module top
set_option -output_base_name riscv_hdmi
set_option -gen_text_timing_rpt 1
run all
