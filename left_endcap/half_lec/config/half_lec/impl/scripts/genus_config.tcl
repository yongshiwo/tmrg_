# Flowkit v19.10-s021_1
################################################################################
# Genus attributes
#
#  Flow_steps used to drive tool behavior.  Most typically these are root level
#  attributes.  All root attributes can be listed by using 'report_obj -all' or
#  by category using 'report_obj -all -verbose'
#
#  Further attribute help can be obtained by using the command 'help <ATTRIBUTE>'
#
#  Two flow_steps are provided to allow users to specify tool level configs.
#  Users may add additional flow_steps to the file which also direct tool behaviour.
#
#    init_elaborate:  specify tool settings before a design has been loaded.  These are
#                      typically attributes in the 'hdl' and 'lib_*' categories.
#
#    init_genus_user: specify tool settings after a design has been loaded via init_design
#
################################################################################

##############################################################################
# STEP init_elaborate
##############################################################################
create_flow_step -name init_elaborate -owner design {
  # HDL attributes [get_db -category hdl]
  #-----------------------------------------------------------------------------
  set_db lp_insert_clock_gating          false                           ; # By default, clk gating is disabled
  set_db lp_insert_discrete_clock_gating_logic true                      ; # If no clk gating cells in tech lib, allow genus to use normal cells to make clock gating
  set_db hdl_language                    sv                              ; # {v2001 | v1995 | vhdl | sv} HDL language
  set_db hdl_unconnected_value           none                            ; # {0 | 1 | X | none} Connects any undriven signal in a module to the specified value
  set_db hdl_error_on_blackbox           false                           ; # If true, blackboxes generate errors instead of warnings
  set_db hdl_track_filename_row_col      true                            ; # Keep track of filenames, line numbers, and column numbers for all instances before optimization.Impacts runtime.
  set_db hdl_max_loop_limit              4096                            ; # Set the maximum number of iterations for unfolding a loop construct
  set_db hdl_reg_naming_style            %s_reg%s                        ; # Set the naming style to simplyfy scripting
  set_db hdl_flatten_complex_port        true                            ; # Controls how complex ports in the RTL of this architecture are represented in the generated netlist
  set_db hdl_use_cw_first                true                            ; # Uses ChipWare Environment
  set_db lbr_seq_in_out_phase_opto       true                            ; # Inversion at input and output. Necessary for the TPSCO65ISC_13T_DFM library which has only async reset flops
  set_db information_level               9                               ; # Sets the verbosity level
  set_db auto_ungroup                    none                            ; # Sets ungrouping to none by default
  set_db use_scan_seqs_for_non_dft       degenerated_only                ; # Scan cells are not used by default in mapping
}

##############################################################################
# STEP init_genus_user
##############################################################################
create_flow_step -name init_genus_user -owner design {
  # Disable "ignored delay specifier message during elaboration"
  suppress_messages {VLOGOPT-35}

  # Optimization attributes  [get_db -category netlist]
  #-----------------------------------------------------------------------------

  # Datapath attributes  [get_db -category dp]
  #-----------------------------------------------------------------------------

  # Leakage Power attributes  [get_db -category lp_opt lib_ui]
  #-----------------------------------------------------------------------------
  set_db lp_clock_gating_prefix cg_$design_name
  set_db gen_module_prefix genmod_$design_name
}
