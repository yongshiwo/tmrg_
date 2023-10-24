# Flowkit v19.10-s021_1
#- voltus_steps.tcl : defines Voltus based flow_steps

#=============================================================================
# Flow: ir_static
#=============================================================================

##############################################################################
# STEP report_power
##############################################################################
create_flow_step -name report_power -owner cadence {
  report_power \
    -pg_pin \
    -hierarchy all -sort { total } \
    -out_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] $pa_scenario $pa_corner]
}

##############################################################################
# STEP report_rail
##############################################################################
create_flow_step -name report_rail -owner cadence {
  report_rail  \
    -output_dir [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db [get_db flow_current] .name] $pa_scenario $pa_corner] \
      -type domain  \
      ALL
}
