set sdc_version 1.6

set tmrsuffix "A B C"

create_clock -name vclk -period 25 -domain DOMAIN_VRT_CLK
create_clock [get_ports {sbb_clk_p_i}]   -name clk      -period   6 -waveform {0   3} -domain DOMAIN_CLK_BASE
create_clock [get_ports {sbb_scclk_p_i}] -name clk_sc   -period 400 -waveform {0 200} -domain DOMAIN_CLK_SC

create_generated_clock -name clk_serA       -divide_by 1 -source [get_pins clk_div_inst/clk_iA] [get_pins clk_div_inst/clk_ser_oA]       -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_serB       -divide_by 1 -source [get_pins clk_div_inst/clk_iB] [get_pins clk_div_inst/clk_ser_oB]       -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_serC       -divide_by 1 -source [get_pins clk_div_inst/clk_iC] [get_pins clk_div_inst/clk_ser_oC]       -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_baseA      -divide_by 4 -source [get_pins clk_div_inst/clk_iA] [get_pins clk_div_inst/clk_base_oA]      -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_baseB      -divide_by 4 -source [get_pins clk_div_inst/clk_iB] [get_pins clk_div_inst/clk_base_oB]      -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_baseC      -divide_by 4 -source [get_pins clk_div_inst/clk_iC] [get_pins clk_div_inst/clk_base_oC]      -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_base_fifo  -divide_by 4 -source [get_pins clk_div_inst/clk_iA] [get_pins clk_div_inst/clk_base_fifo_o]  -domain DOMAIN_CLK_BASE

set_clock_transition  0.2  [all_clocks]
set_clock_uncertainty 0.2  [all_clocks]
set_clock_uncertainty 0.2 -setup -from [all_clocks] -to [all_clocks]
set_clock_uncertainty 0.05 -hold -from [all_clocks] -to [all_clocks]

set_max_fanout 1 [all_inputs]
set_max_transition 0.5 [current_design]
set_input_transition 0.1  [all_inputs]

# async or quasi-static signals
set static_inputs "\
sbb_clk_p_i \
sbb_rst_bar_p_i \
sbb_sync_p_i \
sbb_scclk_p_i \
sbb_scwr_p_i \
ubias_scrd_i \
"
foreach port $static_inputs {
    set_false_path -from    [get_ports ${port}*] -to *
    set_false_path -through [get_ports ${port}*]
    set_input_delay -clock vclk -min 1 [get_ports ${port}*]
    set_input_delay -clock vclk -max 2 [get_ports ${port}*]
}

# timing aware - clk_baseA/B/C ; this needs confirmation
set dynSc_inputs "perip_hit_row_addr_i perip_hit_valid_i"
foreach tmrsuf $tmrsuffix {
    foreach port $dynSc_inputs {
        set_input_delay -clock clk_base${tmrsuf} -min 1 [get_ports ${port}*]
        set_input_delay -clock clk_base${tmrsuf} -max 2 [get_ports ${port}*]
    }
}

#set dyn640M_outputs "txData16b640M"
# no timing on output signals, yet
#foreach port $dyn640M_outputs {
#    set_output_delay -clock clk640M -min 0.75 [get_ports $port] ;# neg edge data push
#    set_output_delay -clock clk640M -max 0.75 [get_ports $port] ;# neg edge data push
#}
