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
  set_db power_view av_normal_typ

  if {[is_flow -inside flow:ir_dynamic]} {
    
    if {[get_flow_config -quiet init_physical_files oa_ref_libs] == "{tps65isc_digital_tech CERN_STD_8T_1P2V_LVT}"} {
      set lib_sufx "_8T"
    } elseif {[get_flow_config -quiet init_physical_files oa_ref_libs] == "{tps65isc_digital_tech TPS65ISC_STD_12T_1P2V_LVT}"} {
      set lib_sufx "_LVT_12T" 
    } elseif {[get_flow_config -quiet init_physical_files oa_ref_libs] == "{tps65isc_digital_tech STD_13T_DFM_1P2V_LVT}"} {
      set lib_sufx "_DFM_13T"
    } else {
      "Warning: Other standard cell library used"
    }
  
    set module_name [get_flow_config design_name]
    append tmake_test $module_name _verilog_test $lib_sufx
    append tmake_target $module_name $lib_sufx 
    set vcd_name [string cat $module_name ".vcd"]
    set vcd_format VCD
    set vcd_scope [string cat $module_name "_test/DUT/DUT"]
    set vcd_file [file join ../../../../verification/ $tmake_target impl-vrf $tmake_test $vcd_name]
    set vcd_start 1000ns
    set vcd_end 1100ns
    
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
