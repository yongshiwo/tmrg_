set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

set tmrsuffix "A B C"

create_clock -name vclk_i -period 25 -domain DOMAIN_VRT_CLK_O
create_clock -name vclk_o -period 25 -domain DOMAIN_VRT_CLK_I
create_clock [get_ports {sbb_clk_p_i}]   -name clk      -period   6 -waveform {0   3} -domain DOMAIN_CLK_BASE
create_clock [get_ports {sbb_scclk_p_i}] -name clk_sc   -period 400 -waveform {0 200} -domain DOMAIN_CLK_SC

create_generated_clock -name clk_160Mser      -divide_by 1 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_160Mser_o]      -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_40MbaseA     -divide_by 4 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_40Mbase_oA]     -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_40MbaseB     -divide_by 4 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_40Mbase_oB]     -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_40MbaseC     -divide_by 4 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_40Mbase_oC]     -domain DOMAIN_CLK_BASE
create_generated_clock -name clk_40Mbase_fifo -divide_by 4 -source [get_pins clk_div_inst/clk_i] [get_pins clk_div_inst/clk_40Mbase_fifo_o] -domain DOMAIN_CLK_BASE


# general constraints
set_load             10.0   [all_outputs] -min
set_load             50.0   [all_outputs] -max
set_max_fanout        1.0   [all_inputs]
set_max_transition    0.75  [current_design] ;# Timing_Signoff_Guide.pdf: min(0.75, (0.5x10e3) / (4.16x20) = 6)
set_input_transition  0.75  [all_inputs]     ;# Timing_Signoff_Guide.pdf: min(0.75, (0.5x10e3) / (4.16x20) = 6)
set_clock_transition  0.75 [all_clocks]      ;# Timing_Signoff_Guide.pdf: min(0.75, (0.5x10e3) / (4.16x40) = 3)

# The implementation is ran with 5% of period uncertainty. During timing signoff checks these
# values are relaxed to -setup 300 ps (source jitter) and -hold 50 ps. This extra constraint is an attempt to buy
# extra timing which is "eaten" by the metal fill. The signoff STA is also performed for detach = 0 and = 1.
# Effectively this makes that the period vary 5%
set_clock_uncertainty -setup [expr $period*0.05] [all_clocks] ;# Timing_Signoff_Guide.pdf: PLL Jitter
set_clock_uncertainty -hold  0.05                [all_clocks] ;# Timing_Signoff_Guide.pdf: 50 ps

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
    set_input_delay -clock vclk_i -min 1 [get_ports ${port}*]
    set_input_delay -clock vclk_i -max 2 [get_ports ${port}*]
}

# timing aware - clk_baseA/B/C ; this needs confirmation
set dyn_ports "perip_hit_row_addr_i perip_hit_valid_i"
foreach tmrsuf $tmrsuffix {
    foreach port $dyn_ports {
        set_input_delay -clock clk_40Mbase${tmrsuf} -min 1 [get_ports ${port}*]
        set_input_delay -clock clk_40Mbase${tmrsuf} -max 2 [get_ports ${port}*]
    }
}

set dyn_ports "perip_frame_o perip_pix_rst_o perip_clr_int_o perip_clr_ro_o perip_pulse_cmd_o"
foreach tmrsuf $tmrsuffix {
    foreach port $dyn_ports {
        set_output_delay -clock clk_40Mbase${tmrsuf} -min 1 [get_ports ${port}*]
        set_output_delay -clock clk_40Mbase${tmrsuf} -max 2 [get_ports ${port}*]
    }
}

set dyn_ports "sbb_tx_data_p_o"
foreach port $dyn_ports {
    set_output_delay -clock clk_160Mser -min 1 [get_ports ${port}*]
    set_output_delay -clock clk_160Mser -max 2 [get_ports ${port}*]
}

# quasi-static output signals
set dynSc_outputs "sbb_scrd_p_o perip_dpulse_sel_o perip_cfg_data_o perip_cfg_col_sel_o perip_cfg_pulse_en_o perip_cfg_mask_o perip_cfg_row_addr_o"
foreach port $dynSc_outputs {
    set_output_delay -clock vclk_o -min 1 [get_ports $port]
    set_output_delay -clock vclk_o -max 2 [get_ports $port]
    set_false_path -from    [get_ports ${port}*] -to *
    set_false_path -through [get_ports ${port}*]
}
