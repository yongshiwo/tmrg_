# Flowkit v19.10-s021_1

set_db flow_template_type {stylus}
set_db flow_template_version {1}
set_db flow_template_feature_definition {flow_express 0 report_inline 0 report_defer 0 report_none 0 report_clp 1 report_lec 1 dft_simple 0 dft_compressor 0 synth_hybrid 0 synth_spatial 0 synth_ispatial 0 synth_physical 0 opt_early_cts 0 opt_preroute 0 clock_design 0 clock_flexible_htree 0 opt_postcts_hold_disable 0 opt_postcts_split 0 route_track_opt 0 route_secondary_nets 0 opt_postroute_split 0 opt_route 0 opt_signoff 1 opt_em 0 opt_eco 0 sta_use_setup_yaml 0 sta_dmmmc 0 sta_glitch 1 sta_eco 0 report_early_static_ir 0 report_early_dynamic_ir 0 report_grid_resistance {} report_static_ir {} report_dynamic_ir {} report_rampup 0 ff_setup 0}

#===============================================================================
# Common flow attributes
#===============================================================================

#- Define attribute for flow script path
if { ![is_attribute -obj_type root flow_source_directory] } {
  define_attribute flow_source_directory \
    -category flow \
    -data_type string \
    -default "" \
    -help_string "Flow script source location" \
    -obj_type root
}
# _manual flow modification: directory santitation broke when [info script] was a symlink_
set_db flow_source_directory [file normalize [file dirname [info script]]/..]

#- Define attribute for report name
if { ![is_attribute -obj_type root flow_report_name]} {
  define_attribute flow_report_name \
    -category flow \
    -data_type string \
    -default "" \
    -help_string "Name to use during report generation" \
    -obj_type root
}

#- Define attribute for report prefix
if { ![is_attribute -obj_type root flow_report_prefix]} {
  define_attribute flow_report_prefix \
    -category flow \
    -data_type string \
    -default "" \
    -help_string "File prefix to use during report generation" \
    -obj_type root
}

#- Specify Flow Header (runs at the start of run_flow command)
set_db flow_header_tcl {
  #- extend flow report name based on context
  if {[is_flow -quiet -inside flow:sta] || [is_flow -quiet -inside flow:sta_dmmmc] || [is_flow -quiet -inside flow:sta_eco]} {
    if {![regexp {sta$} [get_db flow_report_name]]} {
      set_db flow_report_name [expr {[string is space [get_db flow_report_name]] ? "sta" : "[get_db flow_report_name].sta"}]
    }
  } elseif {[is_flow -quiet -inside flow:ir_early_static] || [is_flow -quiet -inside flow:ir_early_dynamic]} {
    if {![regexp {era$} [get_db flow_report_name]]} {
      set_db flow_report_name [expr {[string is space [get_db flow_report_name]] ? "era" : "[get_db flow_report_name].era"}]
    }
  } elseif {[is_flow -quiet -inside flow:ir_grid] || [is_flow -quiet -inside flow:ir_static] || [is_flow -quiet -inside flow:ir_dynamic] || [is_flow -quiet -inside flow:ir_rampup]} {
    if {![regexp {ir$} [get_db flow_report_name]]} {
      set_db flow_report_name [expr {[string is space [get_db flow_report_name]] ? "ir" : "[get_db flow_report_name].ir"}]
    }
  } elseif {[regexp {block_start|hier_start|eco_start} [get_db flow_step_current]]} {
    set_db flow_report_name [get_db [lindex [get_db flow_hier_path] end] .name]
  } else {
  }

  #- Create report dir (if necessary)
  file mkdir [file normalize [file join [get_db flow_report_directory] [get_db flow_report_name]]]
}

#- Specify qor html file to generate at the end of every flow
if {[is_attribute -obj_type root flow_metrics_qor_html]} {
  set_db flow_metrics_qor_html [get_db flow_report_directory]/qor.html
}



#=============================================================================
# Flow: Implementation Flows
#=============================================================================

create_flow -name init_design -owner cadence -tool genus {read_mmmc read_physical read_hdl read_power_intent run_init_design commit_power_intent}

create_flow -name init_genus -owner cadence -tool genus {init_genus_yaml init_genus_user}

create_flow -name syn_generic -owner cadence -tool genus -tool_options -disable_user_startup {block_start init_elaborate init_design init_genus set_dont_use create_cost_group run_syn_generic block_finish schedule_syn_generic_report_synth}
define_feature setup_views -obj flow:syn_generic -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:syn_generic -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:syn_generic -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:syn_generic -type string -description "single leakage analysis_view to activate"

create_flow -name syn_map -owner cadence -tool genus -tool_options -disable_user_startup {block_start init_genus run_syn_map block_finish schedule_syn_map_report_synth genus_to_lec}
define_feature setup_views -obj flow:syn_map -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:syn_map -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:syn_map -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:syn_map -type string -description "single leakage analysis_view to activate"

create_flow -name syn_opt -owner cadence -tool genus -tool_options -disable_user_startup {block_start init_genus run_syn_opt block_finish schedule_syn_opt_report_synth genus_to_lec genus_to_clp genus_to_innovus}
define_feature setup_views -obj flow:syn_opt -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:syn_opt -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:syn_opt -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:syn_opt -type string -description "single leakage analysis_view to activate"

create_flow -name init_innovus -owner cadence -tool innovus {init_innovus_yaml init_innovus_user}

create_flow -name floorplan -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus init_floorplan add_tracks block_finish schedule_floorplan_report_floorplan innovus_to_lec}
define_feature setup_views -obj flow:floorplan -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:floorplan -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:floorplan -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:floorplan -type string -description "single leakage analysis_view to activate"

create_flow -name prects -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus add_clock_spec add_clock_route_types commit_route_types run_place_opt block_finish schedule_prects_report_prects}
define_feature setup_views -obj flow:prects -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:prects -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:prects -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:prects -type string -description "single leakage analysis_view to activate"

create_flow -name cts -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus add_clock_tree add_tieoffs block_finish schedule_cts_report_postcts}
define_feature setup_views -obj flow:cts -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:cts -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:cts -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:cts -type string -description "single leakage analysis_view to activate"

create_flow -name postcts -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus run_opt_postcts_hold block_finish schedule_postcts_report_postcts}
define_feature setup_views -obj flow:postcts -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:postcts -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:postcts -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:postcts -type string -description "single leakage analysis_view to activate"

create_flow -name route -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus add_fillers run_route block_finish schedule_route_report_postroute}
define_feature setup_views -obj flow:route -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:route -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:route -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:route -type string -description "single leakage analysis_view to activate"

create_flow -name postroute -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus run_opt_postroute block_finish schedule_postroute_report_postroute innovus_to_lec innovus_to_tempus innovus_to_quantus schedule_postroute_postroute_signoff}
define_feature setup_views -obj flow:postroute -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:postroute -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:postroute -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:postroute -type string -description "single leakage analysis_view to activate"

create_flow -name opt_signoff -owner cadence -tool innovus -tool_options -disable_user_startup {block_start init_innovus run_opt_signoff block_finish schedule_opt_signoff_report_postroute innovus_to_tempus innovus_to_quantus schedule_opt_signoff_opt_signoff_signoff}
define_feature setup_views -obj flow:opt_signoff -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:opt_signoff -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:opt_signoff -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:opt_signoff -type string -description "single leakage analysis_view to activate"

create_flow -name eco -owner cadence -tool innovus -tool_options -disable_user_startup {eco_start init_innovus init_eco run_place_eco run_route_eco eco_finish schedule_eco_report_postroute innovus_to_tempus innovus_to_quantus schedule_eco_eco_signoff}
define_feature setup_views -obj flow:eco -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:eco -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:eco -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:eco -type string -description "single leakage analysis_view to activate"

#=============================================================================
# Flow: Reporting Flows
#=============================================================================

create_flow -name report_synth -owner cadence -tool genus -tool_options -disable_user_startup {report_start init_genus report_area_genus report_timing_summary_late_genus report_late_paths report_power_genus report_finish}
define_feature setup_views -obj flow:report_synth -type string -description "list of setup analysis_views to activate"
define_feature dynamic_view -obj flow:report_synth -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:report_synth -type string -description "single leakage analysis_view to activate"

create_flow -name fv_genus -owner cadence -tool genus {genus_to_lec}
create_flow -name lec -owner cadence -tool lec
create_flow -name clp_genus -owner cadence -tool genus {genus_to_clp}
create_flow -name clp -owner cadence -tool lec

create_flow -name report_floorplan -owner cadence -tool innovus -tool_options -disable_user_startup {report_start init_innovus report_area_innovus report_route_drc report_finish}
define_feature setup_views -obj flow:report_floorplan -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:report_floorplan -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:report_floorplan -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:report_floorplan -type string -description "single leakage analysis_view to activate"

create_flow -name report_prects -owner cadence -tool innovus -tool_options -disable_user_startup {report_start init_innovus report_area_innovus report_timing_late_innovus report_late_paths report_power_innovus report_finish}
define_feature setup_views -obj flow:report_prects -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:report_prects -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:report_prects -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:report_prects -type string -description "single leakage analysis_view to activate"

create_flow -name report_postcts -owner cadence -tool innovus -tool_options -disable_user_startup {report_start init_innovus report_area_innovus report_timing_early_innovus report_early_paths report_timing_late_innovus report_late_paths report_clock_timing report_power_innovus report_finish}
define_feature setup_views -obj flow:report_postcts -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:report_postcts -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:report_postcts -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:report_postcts -type string -description "single leakage analysis_view to activate"

create_flow -name report_postroute -owner cadence -tool innovus -tool_options -disable_user_startup {report_start init_innovus report_area_innovus report_timing_early_innovus report_early_paths report_timing_late_innovus report_late_paths report_clock_timing report_power_innovus report_route_drc report_route_density report_finish}
define_feature setup_views -obj flow:report_postroute -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:report_postroute -type string -description "list of hold analysis_views to activate"
define_feature dynamic_view -obj flow:report_postroute -type string -description "single dynamic analysis_view to activate"
define_feature leakage_view -obj flow:report_postroute -type string -description "single leakage analysis_view to activate"

create_flow -name fv_innovus -owner cadence -tool innovus {innovus_to_lec}
create_flow -name extract -owner cadence -tool qrc


create_flow -name init_tempus -owner cadence -tool tempus {init_tempus_yaml init_tempus_user}

create_flow -name sta -owner cadence -tool tempus -tool_options -disable_user_startup {signoff_start init_tempus read_parasitics update_timing check_timing report_timing_late report_late_paths report_timing_early report_early_paths report_glitch signoff_finish}
define_feature setup_views -obj flow:sta -type string -description "list of setup analysis_views to activate"
define_feature hold_views  -obj flow:sta -type string -description "list of hold analysis_views to activate"


create_flow -name init_voltus -owner cadence -tool voltus {init_voltus_yaml init_voltus_user}

if {[get_feature -feature report_grid_resistance]} {
  if {[get_feature -feature report_grid_resistance]} { create_flow -name ir_grid -owner cadence -tool voltus -tool_options -disable_user_startup {signoff_start init_voltus set_pg_nets set_power_data set_rail_analysis report_resistance signoff_finish} }
  define_feature setup_views -obj flow:ir_grid -type string -description "list of setup analysis_views to activate"
  define_feature hold_views  -obj flow:ir_grid -type string -description "list of hold analysis_views to activate"
  define_feature dynamic_view -obj flow:ir_grid -type string -description "single dynamic analysis_view to activate"
  define_feature leakage_view -obj flow:ir_grid -type string -description "single leakage analysis_view to activate"

}
if {[get_feature -feature report_static_ir]} {
  if {[get_feature -feature report_static_ir]} { create_flow -name ir_static -owner cadence -tool voltus -tool_options -disable_user_startup {signoff_start init_voltus read_parasitics add_switching_activity set_pg_nets report_power set_power_data set_rail_analysis report_rail signoff_finish} }
  define_feature setup_views -obj flow:ir_static -type string -description "list of setup analysis_views to activate"
  define_feature hold_views  -obj flow:ir_static -type string -description "list of hold analysis_views to activate"
  define_feature dynamic_view -obj flow:ir_static -type string -description "single dynamic analysis_view to activate"
  define_feature leakage_view -obj flow:ir_static -type string -description "single leakage analysis_view to activate"

}
if {[get_feature -feature report_dynamic_ir]} {
  if {[get_feature -feature report_dynamic_ir]} { create_flow -name ir_dynamic -owner cadence -tool voltus -tool_options -disable_user_startup {signoff_start init_voltus read_parasitics add_switching_activity set_pg_nets report_power set_power_data set_rail_analysis report_rail signoff_finish} }
  define_feature setup_views -obj flow:ir_dynamic -type string -description "list of setup analysis_views to activate"
  define_feature hold_views  -obj flow:ir_dynamic -type string -description "list of hold analysis_views to activate"
  define_feature dynamic_view -obj flow:ir_dynamic -type string -description "single dynamic analysis_view to activate"
  define_feature leakage_view -obj flow:ir_dynamic -type string -description "single leakage analysis_view to activate"

}
create_flow -name signoff -owner cadence -tool innovus {schedule_signoff_subflows}

#=============================================================================
# Flow: Toplevel Flows
#=============================================================================

create_flow -name synthesis -tool genus -owner cadence -skip_metric -tool_options -disable_user_startup {syn_generic syn_map syn_opt}

create_flow -name implementation -tool innovus -owner cadence -skip_metric -tool_options -disable_user_startup {floorplan prects cts postcts route postroute opt_signoff}

create_flow -name block -owner cadence -skip_metric {synthesis implementation}
set_db flow_current flow:block

