# Flowkit v19.10-s021_1
################################################################################
# Voltus attributes (design & library not required)
#
#  Attributes used to drive tool behavior.  Most typically these are root level
#  attributes.  All root attributes can be listed by using 'report_obj -all' or
#  by category using 'report_obj -all -verbose'
#
#  Further attribute help can be obtained by using the command 'help <ATTRIBUTE>'
#
#  The init_voltus flow_step is provided to specify tool level configs after a
#  design has been loaded via the init_design flow_step or specified as a
#  flow_starting_db from a subsequent flow (ie postroute).
#
################################################################################

##############################################################################
# STEP init_voltus_user
##############################################################################
create_flow_step -name init_voltus_user -owner design {
  # Design attributes  [get_db -category design]
  #-----------------------------------------------------------------------------

  # Delaycal attributes  [get_db -category delaycal]
  #-----------------------------------------------------------------------------
  set_db delaycal_enable_si false

  # Power attributes  [get_db -category power]
  #-----------------------------------------------------------------------------
  if {[info exists pa_corner]} {
    set_db power_view $pa_corner
  } else {
    set_db power_view av_normal_typ
  }
  # check if pa_scenario variable is defined
  if {[info exists pa_scenario]} {
    set power_out_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] $pa_scenario $pa_corner]
  } else {
    set power_out_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] "default" [get_db power_view]]
  }
  set_power_output_dir -reset
  set_power_output_dir $power_out_dir
  if {[is_flow -inside flow:ir_dynamic]} {

    read_db -oa_lib_cell_view "[get_flow_config design_name] [get_flow_config design_name] innovus" -physical_data
    create_snapshot -label power_analysis
    push_snapshot_stack

    # VCD file
    set vcd_format VCD
    set vcd_scope "periphery_physics_data_test.dut"
    set vcd_file "../../../../verification/periphery.typ/tmr-impl-vrf/physics_data_test.medium/dut.vcd"

    # default
    set vcd_start 10ns
    set vcd_end 35ns

    # list of possible stimuli scneario
    if {$pa_scenario == "base_clk_rate_20M_idle"} {
      set vcd_start 32496876ps
      set vcd_end   35621876ps
    }
    if {$pa_scenario == "base_clk_rate_20M_physics"} {
      set vcd_start 38746876ps
      set vcd_end   143190626ps
    }
    if {$pa_scenario == "base_clk_rate_40M_idle"} {
      set vcd_start 175690626ps
      set vcd_end   178815626ps
    }
    if {$pa_scenario == "base_clk_rate_40M_physics"} {
      set vcd_start 181940626ps
      set vcd_end   285715626ps
    }

    if {[file exists $vcd_file]} {
      set_db power_method dynamic_vectorbased

      set_flow_config read_activity_options format $vcd_format
      set_flow_config read_activity_options scope $vcd_scope
      set_flow_config read_activity_options file $vcd_file
      set_flow_config read_activity_options start $vcd_start
      set_flow_config read_activity_options end $vcd_end

    } else {
      set_db power_method dynamic_vectorless
    }
  }
}
