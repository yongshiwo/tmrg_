set sdc_version 1.6

create_clock [get_ports {clk_i}]  -name clk_i -period 6.25 -waveform {0 3.125}
create_clock [get_pins {clk_div_inst/clk_base_o}]  -name clk_base -period 25 -waveform {0 12.5}
create_clock [get_pins {clk_div_inst/clk_base_fifo_o}]  -name clk_base_fifo -period 25 -waveform {0 12.5}


set_clock_transition  0.75  [all_clocks]
set_clock_uncertainty 0.75 -setup [all_clocks]
set_clock_uncertainty 0.05 -hold [all_clocks]

set_max_fanout 1 [all_inputs]
set_max_transition 0.75 [current_design]
set_input_transition 0.75  [all_inputs]



set_input_delay -clock clk_i -min 0 [get_ports rst_b_i]
set_input_delay -clock clk_i -min 0 [get_ports rst_b_i]
set_input_delay -clock clk_i -min 0 [get_ports sync_i]
set_input_delay -clock clk_i -min 0 [get_ports pe_pixel_addr_i]
set_input_delay -clock clk_i -min 0 [get_ports pe_valid_hit_i]
set_input_delay -clock clk_i -min 0 [get_ports cfg_wr_base_clk_rate_i]
set_input_delay -clock clk_i -min 0 [get_ports cfg_wr_intg_window_mode_i]
set_input_delay -clock clk_i -min 0 [get_ports cfg_wr_intg_window_gen_counter_threshold_i]
set_input_delay -clock clk_i -min 0 [get_ports cfg_rru_mode_i]



set_input_delay -clock clk_i -max 0.05 [get_ports rst_b_i]
set_input_delay -clock clk_i -max 0.05 [get_ports rst_b_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sync_i]
set_input_delay -clock clk_i -max 0.05 [get_ports pe_pixel_addr_i]
set_input_delay -clock clk_i -max 0.05 [get_ports pe_valid_hit_i]
set_input_delay -clock clk_i -max 0.05 [get_ports cfg_wr_base_clk_rate_i]
set_input_delay -clock clk_i -max 0.05 [get_ports cfg_wr_intg_window_mode_i]
set_input_delay -clock clk_i -max 0.05 [get_ports cfg_wr_intg_window_gen_counter_threshold_i]
set_input_delay -clock clk_i -max 0.05 [get_ports cfg_rru_mode_i]





set_output_delay -clock clk_i -min 0 [get_ports pe_frame_pulse_o]
set_output_delay -clock clk_i -min 0 [get_ports pe_pixel_reset_o]
set_output_delay -clock clk_i -min 0 [get_ports pe_clear_intg_o]
set_output_delay -clock clk_i -min 0 [get_ports pe_clear_ro_o]
set_output_delay -clock clk_i -min 0 [get_ports tx_data_o]
set_output_delay -clock clk_i -min 0 [get_ports cfg_ro_intg_window_counter_o]




set_output_delay -clock clk_i -max 0.1 [get_ports pe_frame_pulse_o]
set_output_delay -clock clk_i -max 0.1 [get_ports pe_pixel_reset_o]
set_output_delay -clock clk_i -max 0.1 [get_ports pe_clear_intg_o]
set_output_delay -clock clk_i -max 0.1 [get_ports pe_clear_ro_o]
set_output_delay -clock clk_i -max 0.1 [get_ports tx_data_o]
set_output_delay -clock clk_i -max 0.1 [get_ports cfg_ro_intg_window_counter_o]
