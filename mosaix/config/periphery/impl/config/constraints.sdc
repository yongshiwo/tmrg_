set sdc_version 1.6

create_clock -name vclk -period 25 -domain DOMAIN_VRT_CLK
create_clock [get_ports {sbb_clk_p_i}]  -name clk -period 6 -waveform {0 3} -domain DOMAIN_CLK_BASE
create_clock [get_ports {sbb_scclk_p_i}]  -name clk -period 400 -waveform {0 200} -domain DOMAIN_CLK_BASE

create_generated_clock -name clk_ser -divide_by 1 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_ser_o] -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_base -divide_by 8 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_base_o] -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_base_fifo_o -divide_by 8 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_base_fifo_o] -domain DOMAIN_CLK_BASE

set_clock_transition  0.2  [all_clocks]
set_clock_uncertainty 0.2  [all_clocks]
set_clock_uncertainty 0.2 -setup -from [all_clocks] -to [all_clocks]
set_clock_uncertainty 0.05 -hold -from [all_clocks] -to [all_clocks]

set_max_fanout 1 [all_inputs]
set_max_transition 0.5 [current_design]
set_input_transition 0.1  [all_inputs]

set static_inputs "tile_addr_i sbb_rst_bar_p_i sbb_sync_p_i "
foreach port $static_inputs {
    set_false_path -from    [get_ports $port] -to *
    set_false_path -through [get_ports $port]
    set_input_delay -clock vclk -min 1 [get_ports $port]
    set_input_delay -clock vclk -max 2 [get_ports $port]
}

set dynSC_inputs ""

set dynBase_inputs "pe_pixel_addr_i pe_valid_hit_i"
foreach port $dyn40M_inputs {
    set_input_delay -clock clk -min 1 [get_ports ${port}*]
    set_input_delay -clock clk -max 2 [get_ports ${port}*]
}
