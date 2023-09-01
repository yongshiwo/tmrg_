set sdc_version 1.6

create_clock [get_ports {sbb_clk_p_i}]  -name clk_i -period 6.25 -waveform {0 3.125}
create_clock [get_pins {clk_div_inst/clk_base_o}]  -name clk_base -period 25 -waveform {0 12.5}
create_clock [get_pins {clk_div_inst/clk_base_fifo_o}]  -name clk_base_fifo -period 25 -waveform {0 12.5}


set_clock_transition  0.75  [all_clocks]
set_clock_uncertainty 0.75 -setup [all_clocks]
set_clock_uncertainty 0.05 -hold [all_clocks]
tmake tru-impl -io="-flow synthesis" -io="-interactive_run"
set_max_fanout 1 [all_inputs]
set_max_transition 0.75 [current_design]
set_input_transition 0.75  [all_inputs]


set_input_delay -clock clk_i -min 0 [get_ports tile_addr_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_clk_p_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_clk_n_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_rst_bar_p_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_rst_bar_n_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_sync_p_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_sync_n_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_scclk_p_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_scclk_n_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_scwr_p_i]
set_input_delay -clock clk_i -min 0 [get_ports sbb_scwr_n_i]
set_input_delay -clock clk_i -min 0 [get_ports ubias_scrd_i]
set_input_delay -clock clk_i -min 0 [get_ports perip_hit_row_addr_i]
set_input_delay -clock clk_i -min 0 [get_ports perip_hit_valid_i]







set_input_delay -clock clk_i -max 0.05 [get_ports tile_addr_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_clk_p_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_clk_n_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_rst_bar_p_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_rst_bar_n_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_sync_p_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_sync_n_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_scclk_p_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_scclk_n_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_scwr_p_i]
set_input_delay -clock clk_i -max 0.05 [get_ports sbb_scwr_n_i]
set_input_delay -clock clk_i -max 0.05 [get_ports ubias_scrd_i]
set_input_delay -clock clk_i -max 0.05 [get_ports perip_hit_row_addr_i]
set_input_delay -clock clk_i -max 0.05 [get_ports perip_hit_valid_i]





set_output_delay -clock clk_i -min 0 [get_ports sbb_scrd_p_o]
set_output_delay -clock clk_i -min 0 [get_ports sbb_scrd_n_o]
set_output_delay -clock clk_i -min 0 [get_ports sbb_tx_data_p_o]
set_output_delay -clock clk_i -min 0 [get_ports sbb_tx_data_n_o]
set_output_delay -clock clk_i -min 0 [get_ports ubias_scclk_o]
set_output_delay -clock clk_i -min 0 [get_ports ubias_scrst_o]
set_output_delay -clock clk_i -min 0 [get_ports ubias_scwr_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_frame_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_pix_rst_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_clr_int_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_clr_ro_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_pulse_cmd_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_dpulse_sel_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_cfg_data_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_cfg_col_sel_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_cfg_pulse_en_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_cfg_mask_o]
set_output_delay -clock clk_i -min 0 [get_ports perip_cfg_row_addr_o]




set_output_delay -clock clk_i -max 0.1 [get_ports sbb_scrd_p_o]
set_output_delay -clock clk_i -max 0.1 [get_ports sbb_scrd_n_o]
set_output_delay -clock clk_i -max 0.1 [get_ports sbb_tx_data_p_o]
set_output_delay -clock clk_i -max 0.1 [get_ports sbb_tx_data_n_o]
set_output_delay -clock clk_i -max 0.1 [get_ports ubias_scclk_o]
set_output_delay -clock clk_i -max 0.1 [get_ports ubias_scrst_o]
set_output_delay -clock clk_i -max 0.1 [get_ports ubias_scwr_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_frame_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_pix_rst_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_clr_int_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_clr_ro_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_pulse_cmd_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_dpulse_sel_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_cfg_data_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_cfg_col_sel_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_cfg_pulse_en_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_cfg_mask_o]
set_output_delay -clock clk_i -max 0.1 [get_ports perip_cfg_row_addr_o]
