set sdc_version 1.6

create_clock [get_ports {GCLK*}]  -name clk -period 6.25 -waveform {0 3.125}

set_clock_transition  0.75  [all_clocks]
set_clock_uncertainty 0.75 -setup [all_clocks]
set_clock_uncertainty 0.05 -hold [all_clocks]

set_max_fanout 1 [all_inputs]
set_max_transition 0.75 [current_design]
set_input_transition 0.75  [all_inputs]
