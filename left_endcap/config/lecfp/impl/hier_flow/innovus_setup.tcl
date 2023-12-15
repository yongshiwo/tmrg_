################################################################################
# GLOBAL SETTINGS
################################################################################

set_db timing_report_fields {hpin cell delay required arrival edge user_derate transition load}

#### Set this global to allow set_input_delay assertion to have an effect on clock source paths beginning at the clock root
set_db timing_allow_input_delay_on_clock_source false

getenv ENCOUNTER_CONFIG_RELATIVE_CWD
set_db write_def_hierarchy_delimiter {/}
### NOTE the libraries loaded here through $OALib must correspond to the ones called in the mmmc file
set_db init_oa_ref_libs $oa_libs
set_db init_oa_design_view {floorplan}
set_db init_netlist_files $hdl_files

set_db init_power_nets $power_nets
set_db init_ground_nets $ground_nets

set_db init_mmmc_files ../hier_flow/mmmc.tcl
set_db delaycal_input_transition_delay {0.1ps}
set_db init_oa_layout_views {layout}
set_db init_oa_abstract_views {abstract}

## global settings
set_db design_process_node $design_node
#set_multi_cpu_usage -no_cpu_auto_adjustment true -local_cpu $numCpu -keep_license true
set_multi_cpu_usage -acquire_license 2 -local_cpu $num_cpu
# check_multi_cpu_usage ## to check cpu_usage

set_db add_stripes_ignore_non_default_domains true
