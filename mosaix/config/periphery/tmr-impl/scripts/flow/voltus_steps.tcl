# Flowkit v19.10-s021_1
#- voltus_steps.tcl : defines Voltus based flow_steps

#=============================================================================
# Flow: ir_static ir_dynamic
#=============================================================================

##############################################################################
# STEP report_power
##############################################################################
create_flow_step -name report_power -owner cadence {
  report_power \
    -pg_pin \
    -out_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name]]
  
  if {[get_flow_config -quiet read_activity_options] != ""} {
    report_vector_profile \
      -step 25 \
      -nworst 5 \
      -out_file peak_power.rpt \
      -write_profiling_db true \
      -enable_power_density_aware_profile true \
      -detailed_report true
  }
}

##############################################################################
# STEP report_rail
##############################################################################
create_flow_step -name report_rail -owner cadence {
  report_rail  \
    -output_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name]] \
      -type domain  \
      ALL
}

