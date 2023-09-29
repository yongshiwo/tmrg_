# Flowkit v19.10-s021_1
################################################################################
# This file contains 'create_flow_step' content for steps which are required
# in an implementation flow, but whose contents are specific.  Review  all
# <PLACEHOLDER> content and replace with commands and options more appropriate
# for the design being implemented. Any new flowstep definitions should be done
# using the 'flow_config.tcl' file.
################################################################################

##############################################################################
# STEP set_dont_use
##############################################################################
create_flow_step -name set_dont_use -owner design {
  #- disable base_cell usage during optimization
  <%? {dont_use_cells} return "foreach base_cell_name [list [get_flow_config dont_use_cells]] {set_db \[get_db base_cells \$base_cell_name\] .dont_use true}" %>
}

##############################################################################
# STEP read_hdl
##############################################################################
create_flow_step -name read_hdl -owner design {
  #- read and elaborate design
  set_db init_hdl_search_path $hdl_include_dirs
  read_hdl -language sv $hdl_files
  elaborate [get_flow_config -quiet design_name]
}

##############################################################################
# STEP init_floorplan
##############################################################################
create_flow_step -name init_floorplan -owner design {
  #- initialize floorplan object using DEF and/or floorplan files
  if {![string is space [get_flow_config init_floorplan_file]]} {
      <%? {init_floorplan_file} return "read_floorplan [get_flow_config init_floorplan_file]" %>
  } else {
      # estimate an initial floorplan; credit card size
      create_floorplan -site $floorplan_site -die_size {1800 2500 14.0 14.0 14.0 14.0}

      # place IO pins
      #write_io_file -locations half_lec_pins.io
      #read_io_file half_lec_pins.io -no_die_size_adjust
      source ../config/half_lec_pin_placement.tcl

      # add power rails and stripes
      add_rings \
        -nets {VDD VSS} -type core_rings -follow core \
        -layer {top M3 bottom M3 left M4 right M4} \
        -width {top 4 bottom 4 left 4 right 4} \
        -spacing {top 2.0 bottom 2.0 left 2.0 right 2.0} \
        -offset {top 2 bottom 2 left 2 right 2} \
        -center 0 -extend_corners {} -threshold 0 -jog_distance 0 -snap_wire_center_to_grid none
      add_stripes \
        -nets {VDD VSS} \
        -layer M4 -direction vertical \
        -width 2 -spacing 1.0 -number_of_sets 2 \
        -extend_to design_boundary -create_pins 1 -start_from bottom \
        -switch_layer_over_obs false -max_same_layer_jog_length 2 \
        -pad_core_ring_top_layer_limit AP -pad_core_ring_bottom_layer_limit M1 -block_ring_top_layer_limit AP -block_ring_bottom_layer_limit M1 \
        -use_wire_group 0 -snap_wire_center_to_grid none
      route_special
  }
  <%? {init_def_files} return "foreach def_file [list [get_flow_config init_def_files]] { read_def \$def_file }" %>


  # - preplacing GWT-PSI macros
  create_relative_floorplan -place hi_speed_ch0/gwt_psi_wrapper/gwt_psi -ref_type core_boundary -horizontal_edge_separate {1 0 1} -vertical_edge_separate {0 20 0} -orient r0
  create_relative_floorplan -place hi_speed_ch1/gwt_psi_wrapper/gwt_psi -ref_type core_boundary -horizontal_edge_separate {1 -810 1} -vertical_edge_separate {0 20 0} -orient r0
  create_relative_floorplan -place hi_speed_ch2/gwt_psi_wrapper/gwt_psi -ref_type core_boundary -horizontal_edge_separate {1 -1620 1} -vertical_edge_separate {0 20 0} -orient r0

  #- update power_intent after floorplan additions
  commit_power_intent

  #- finish floorplan with auto-blockage insertion
  finish_floorplan  -fill_place_blockage soft 20.0
} -check {
  foreach file [get_flow_config -quiet init_floorplan_file] {
    check "[file exists $file] && [file readable $file]" "The floorplan file: $file was not found or is not readable."
  }
  foreach file [get_flow_config -quiet init_def_files] {
    check "[file exists $file] && [file readable $file]" "The def file: $file was not found or is not readable."
  }
}

##############################################################################
# STEP ungroup
##############################################################################
create_flow_step -name ungroup -owner design {
    ungroup -all -flatten
}

##############################################################################
# STEP assemble_design
##############################################################################
create_flow_step -name assemble_design -owner design {
    if {0} {
        assemble_design -oa_block {libName blockName innovus}
        set_interactive_constraint_modes [get_db constraint_modes]
        reset_clock_latency [all_clocks]
        set_interactive_constraint_modes {}
        create_clock_tree_spec
        time_design -sign_off
    }
}

##############################################################################
# STEP add_clock_route_types
##############################################################################
create_flow_step -name add_clock_route_types -owner design {
  #- define route_types and/or route_rules
  create_route_type -name cts_top   -top_preferred_layer [get_flow_config routing_layers top] \
                                    -bottom_preferred_layer M2
  create_route_type -name cts_trunk -top_preferred_layer [get_flow_config routing_layers top] \
                                    -bottom_preferred_layer M2
  create_route_type -name cts_leaf  -top_preferred_layer [get_flow_config routing_layers top] \
                                    -bottom_preferred_layer M2

  set_db cts_route_type_top  cts_top
  set_db cts_route_type_trunk cts_trunk
  set_db cts_route_type_leaf  cts_leaf
}

##############################################################################
# STEP create_pg_libs
##############################################################################
create_flow_step -name create_pg_libs -owner design {
  set_pg_library_mode \
    -extraction_tech_file [get_flow_config -quiet rc_corners rctyp qrc_tech_file] \
    -cell_type techonly \
    -power_pins {VDD 1.2} \
    -ground_pins {VSS} \
    -temperature 25

  write_pg_library -out_dir tech_pg
}

##############################################################################
# STEP set_pg_nets
##############################################################################
create_flow_step -name set_pg_nets -owner design {
  set_pg_nets -net VDD -voltage 1.2 -threshold 1.19
  set_pg_nets -net VSS -voltage 0.0 -threshold 0.01
}

##############################################################################
# STEP set_rail_analysis
##############################################################################
create_flow_step -name set_rail_analysis -owner design {
  if {[get_feature -feature report_grid_resistance]} {
    if {[is_flow -inside flow:ir_grid]} {
      set_rail_analysis_config \
        -accuracy xd \
        -eiv_pin_based_report true \
        -enable_manufacturing_effects true \
        -method dynamic \
        -powerup_fast_mode true \
        -voltage_source_search_distance 50 \
        -analysis_view av_normal_typ \
        -power_grid_libraries {tech_pg/techonly.cl}
    }
  }
  if {[get_feature -feature report_static_ir]} {
    if {[is_flow -inside flow:ir_static]} {
      set_rail_analysis_config \
        -accuracy hd \
        -eiv_pin_based_report true \
        -enable_manufacturing_effects true \
        -enable_rlrp_analysis true \
        -method static \
        -voltage_source_search_distance 50 \
        -analysis_view av_normal_typ \
        -power_grid_libraries {tech_pg/techonly.cl}
    }
  }
  if {[get_feature -feature report_dynamic_ir]} {
    if {[is_flow -inside flow:ir_dynamic]} {
      set_rail_analysis_config \
        -accuracy hd \
        -eiv_detail_report true \
        -eiv_pin_based_report true \
        -enable_manufacturing_effects true \
        -enable_rlrp_analysis true \
        -method dynamic \
        -voltage_source_search_distance 50 \
      -analysis_view av_normal_typ \
      -write_movies true \
      -save_voltage_waveforms true \
      -enable_distributed_processing_in_solver false \
      -power_grid_libraries {tech_pg/techonly.cl}
    }
  }

  set_rail_analysis_domain -domain_name core -power_nets VDD -ground_nets VSS

  set_power_pads -format defpin -net VDD
  set_power_pads -format defpin -net VSS
}

##############################################################################
# STEP set_power_data
##############################################################################
create_flow_step -name set_power_data -owner design {
  if {[is_flow -inside flow:ir_dynamic]} {
    set_power_data \
      -format current \
      -repeat_time 25ns \
      [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] dynamic_VDD.ptiavg]
    set_power_data \
      -format current \
      -repeat_time 25ns \
      [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] dynamic_VSS.ptiavg]
    set_dynamic_rail_simulation \
      -stop_time 25ns \
      -resolution 250ps \
      -auto_repeat
  } else {
    set_power_data \
      -format current \
      [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] static_VDD.ptiavg]
    set_power_data \
      -format current \
      [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] static_VSS.ptiavg]
  }
}
if {[get_feature -feature report_grid_resistance]} {

  ############################################################################
  # STEP report_resistance
  ############################################################################
  create_flow_step -name report_resistance -owner design {
    report_resistance  \
      -output_dir [get_db flow_report_directory]/[get_db flow_report_name] \
      -domain_name core
  }
}
if {[get_feature -feature report_static_ir] || [get_feature -feature report_dynamic_ir]} {

  ############################################################################
  # STEP add_switching_activity
  ############################################################################
  create_flow_step -name add_switching_activity -owner design {
    set_default_switching_activity -duty 0.6 -period 25ns -input_activity 0.1

    if {[get_flow_config -quiet read_activity_options] != ""} {
      read_activity_file  \
        -format [get_flow_config read_activity_options format] \
        -start [get_flow_config read_activity_options start] \
        -end [get_flow_config read_activity_options end] \
        -scope [get_flow_config read_activity_options scope] \
        [get_flow_config read_activity_options file]
    }
    propagate_activity
  }
}
