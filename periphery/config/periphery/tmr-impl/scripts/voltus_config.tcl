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

  # check if pa_corner variable is defined
  # typ : av_normal_typ
  # max : av_normal_max_rcworst_setup
  # min : av_normal_min__cbest_hold
  if {[info exists pa_corner] == 0} {
    set pa_corner av_normal_typ
  }

  set_flow_config corner_name $pa_corner

  # check if pa_scenario variable is defined
  if {[info exists pa_scenario] == 0} {
    set pa_scenario idle
  }

  set_db power_view $pa_corner
  report_analysis_views  -type all
  set_analysis_view -setup $pa_corner -hold $pa_corner

  set power_out_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] $pa_scenario $pa_corner]

  set_power_output_dir -reset
  set_power_output_dir $power_out_dir

  if {[is_flow -inside flow:ir_dynamic]} {

    set vcd_format VCD

    if {[info exists pa_vcd_file] == 0} {
      set pa_vcd_file "dut.vcd"
    }

    if {[info exists pa_vcd_scope] == 0} {
      set pa_vcd_scope "testbench.dut"
    }

    if {[info exists pa_vcd_start] == 0} {
      set pa_vcd_start 1ns
    }

    if {[info exists pa_vcd_end] == 0} {
      set pa_vcd_end 10ns
    }

    if {[file exists $pa_vcd_file]} {
      # set to vector profiling (uses VCD)
      set_db power_method dynamic_vectorbased
      set_db power_vector_profile_mode power_density
      set_db power_handle_glitch       false

      # define default VCD parameters. start and end is later redefined by the vector profiler
      set_flow_config read_activity_options format $vcd_format
      set_flow_config read_activity_options scope $pa_vcd_scope
      set_flow_config read_activity_options file $pa_vcd_file
      set_flow_config read_activity_options start $pa_vcd_start
      set_flow_config read_activity_options end $pa_vcd_end

    } else {
      set_db power_method dynamic_vectorless
    }
  }
}
