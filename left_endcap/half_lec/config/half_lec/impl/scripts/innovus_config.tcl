# Flowkit v19.10-s021_1
################################################################################
# Innovus attributes
#
#  Attributes used to drive tool behavior.  Most typically these are root level
#  attributes.  All root attributes can be listed by using 'report_obj -all' or
#  by category using 'report_obj -all -verbose'
#
#  Further attribute help can be obtained by using the command 'help <ATTRIBUTE>'
#
#  The init_innovus_user flow_step is provided to specify tool level configs after a
#  design has been loaded via the init_design flow_step or specified as a
#  flow_starting_db from a subsequent flow (ie syn_opt).
#
################################################################################

##############################################################################
# STEP init_innovus_user
##############################################################################
create_flow_step -name init_innovus_user -owner design {
  # suppress instance spacing group error for create_space_groups step
  set_message -id IMPSP-9209 -severity info

  # Design attributes  [get_db -category design]
  #-----------------------------------------------------------------------------

  # Timing attributes  [get_db -category timing && delaycalc]
  #-----------------------------------------------------------------------------

  # Extraction attributes  [get_db -category extract_rc]
  #-----------------------------------------------------------------------------

  # Floorplan attributes  [get_db -category floorplan]
  #-------------------------------------------------------------------------------
  set_db finish_floorplan_active_objs   [list macro soft_blockage core]

  # Placement attributes  [get_db -category place]
  #-----------------------------------------------------------------------------
  # enable instance spacing group checks for correct TMR implementation
  set_db place_detail_check_inst_space_group true
  # not single-site fillers exist, therefore enforce double-site spacing
  set_db place_detail_legalization_inst_gap 2
  # placement must check DRC to avoid cut spacing violations with power vias
  set_db place_detail_use_check_drc true

  # Filler attributes
  #-----------------------------------------------------------------------------
  set_db add_fillers_no_single_site_gap true
  set_db add_fillers_keep_fixed true

  # Well tap and endcap attributes
  #-----------------------------------------------------------------------------
  <%? {add_endcaps_left_edge_cell} return [list set_db add_endcaps_left_edge [get_flow_config add_endcaps_left_edge_cell]] %>
  <%? {add_endcaps_right_edge_cell} return [list set_db add_endcaps_right_edge [get_flow_config add_endcaps_right_edge_cell]] %>
  <%? {add_well_taps_cell} return [list set_db add_well_taps_cell [get_flow_config add_well_taps_cell]] %>

  # Special via generation attributes
  #-----------------------------------------------------------------------------
  set_db generate_special_via_enable_check_drc true
  set_db generate_special_via_ignore_rule_enclosure false

  # Optimization attributes  [get_db -category opt]
  #-----------------------------------------------------------------------------
  set_db opt_fix_fanout_load true
  set_db opt_setup_target_slack 0.05
  set_db opt_hold_target_slack  0.0
  if [is_flow -after_history flow:route] {
    set_db opt_move_insts true
    set_db opt_delete_insts false
  }

  # Clock attributes  [get_db -category cts]
  #-----------------------------------------------------------------------------
  set_db cts_update_clock_latency false

  # Routing attributes  [get_db -category route]
  #-----------------------------------------------------------------------------
  set_db route_design_detail_use_multi_cut_via_effort medium
  set_db route_design_with_timing_driven true
  set_db route_design_with_via_in_pin 1:2

  # Power attributes  [get_db -category power]
  #-----------------------------------------------------------------------------

  # OA specific attributes
  #-----------------------------------------------------------------------------
  set_db init_oa_abstract_views {abstract}
  set_db oa_drc_fill_purpose drawing
  set_db oa_allow_bit_connection true
}
