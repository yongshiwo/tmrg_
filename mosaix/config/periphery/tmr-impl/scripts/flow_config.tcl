# Flowkit v19.10-s021_1
################################################################################
# This file contains content which is used to customize the refererence flow
# process.  Commands such as 'create_flow', 'create_flow_step' and 'edit_flow'
# would be most prevalent.  For example:
#
# create_flow_step -name write_sdf -owner user -write_db {
#   write_sdf [get_db flow_report_directory]/[get_db flow_report_name].sdf
# }
#
# edit_flow -after flow_step:innovus_report_late_timing -append flow_step:write_sdf
#
################################################################################

################################################################################
# FLOW CPU AND HOST SETTINGS
################################################################################
create_flow_step -name init_mcpu -owner flow {
  # Multi host/cpu attributes
  #-----------------------------------------------------------------------------
  # The FLOWTOOL_NUM_CPUS is an environment variable which should be exported by
  # the specified dist script.  This connects the number of CPUs being reserved
  # for batch jobs with the current flow scripts.  The LSB_MAX_NUM_PROCESSORS is
  # a typical environment variable exported by distribution platforms and is
  # useful for ensuring all interactive jobs are using the reserved amount of CPUs.
  if {[info exists ::env(FLOWTOOL_NUM_CPUS)]} {
    set max_cpus $::env(FLOWTOOL_NUM_CPUS)
  } elseif {[info exists ::env(LSB_MAX_NUM_PROCESSORS)]} {
    set max_cpus $::env(LSB_MAX_NUM_PROCESSORS)
  } else {
    set max_cpus 8
  }
  switch -glob [get_db program_short_name] {
    joules*       -
    genus*        {
                    set_db max_cpus_per_server                $max_cpus
                  }
    innovus*      -
    tempus*       -
    voltus*       {
                    set_multi_cpu_usage -verbose -local_cpu   $max_cpus
                    set_multi_cpu_usage -verbose -remote_host         2
                    set_multi_cpu_usage -verbose -cpu_per_remote_host 4
                    set_distributed_hosts -local
                  }
    default       {}
  }
}
edit_flow -after Cadence.plugin.flowkit.read_db.pre -append flow_step:init_mcpu
edit_flow -after Cadence.plugin.flowkit.read_db.post -append flow_step:init_mcpu

################################################################################
# FLOW CUSTOMIZATIONS / FLOW STEP ADDITIONS
################################################################################

##############################################################################
# STEP set_timing_derate
# Flat derating settings conforming with TowerJazz 65nm recommendations.
# using default voltage/temperature derating thresholds.
# `Timing_Signoff_Guide.pdf` mentions that some delay cells require pessimistic additional margin.
##############################################################################
create_flow_step -name set_timing_derate -owner flow -exclude_time_metric {

  ### Sets delay scaling or derating factors for early and late paths in the design. You use this command to perform scaled on-chip variation around best-case and worst-case corners

  #setup
  foreach view [get_db analysis_views *_setup] {
    set corner [get_db $view .delay_corner.name]
    #### WIRE
    set_timing_derate -early 0.990 -net_delay -delay_corner $corner
    set_timing_derate -late 1.040 -net_delay -delay_corner $corner
    ##### CELL
    set_timing_derate -early 0.990 -cell_delay -delay_corner $corner
    set_timing_derate -late 1.040 -cell_delay -delay_corner $corner
    ##### Delay cells - Additional margin as an increment derate

    if {$corner == "dc_typ"} {
      set cond TYP
    } elseif {($corner == "dc_min__cbest") || ($corner == "dc_min_rcbest")} {
      set cond MIN
    } elseif {($corner == "dc_max__cworst") || ($corner == "dc_max_rcworst")} {
      set cond MAX
    } elseif {($corner == "dc_skew1__cworst") || ($corner == "dc_skew1_rcworst")} {
      set cond SKEW1
    } elseif {($corner == "dc_skew2__cbest") || ($corner == "dc_skew2_rcbest")} {
      set cond SKEW2
    }

    foreach delay_cell $delay_cells {
      set_timing_derate -early -increment 0.150 -cell_delay *$cond/$delay_cell -delay_corner $corner
      set_timing_derate -late -increment 0.150 -cell_delay *$cond/$delay_cell -delay_corner $corner
    }
  }

  #hold
  foreach view [get_db analysis_views *_hold] {
    set corner [get_db $view .delay_corner.name]
    #### WIRE
    set_timing_derate -early 1.0 -net_delay -delay_corner $corner
    set_timing_derate -late 1.16 -net_delay -delay_corner $corner
    ##### CELL
    set_timing_derate -early 1.0 -cell_delay -delay_corner $corner
    set_timing_derate -late 1.16 -cell_delay -delay_corner $corner
    ##### Delay cells - Additional margin as an increment derate

    if {$corner == "dc_typ"} {
      set cond TYP
    } elseif {($corner == "dc_min__cbest") || ($corner == "dc_min_rcbest")} {
      set cond MIN
    } elseif {($corner == "dc_max__cworst") || ($corner == "dc_max_rcworst")} {
      set cond MAX
    } elseif {($corner == "dc_skew1__cworst") || ($corner == "dc_skew1_rcworst")} {
      set cond SKEW1
    } elseif {($corner == "dc_skew2__cbest") || ($corner == "dc_skew2_rcbest")} {
      set cond SKEW2
    }

    foreach delay_cell $delay_cells {
      set_timing_derate -early -increment 0.150 -cell_delay *$cond/$delay_cell -delay_corner $corner
      set_timing_derate -late -increment 0.150 -cell_delay *$cond/$delay_cell -delay_corner $corner
    }
  }

  report_timing_derate > [file join [get_db flow_report_directory] [get_db flow_report_name] [get_db flow_report_prefix]timing_derate.rpt]
}

##############################################################################
# STEP set_tmr_dont_touch
##############################################################################
create_flow_step -name set_tmr_dont_touch -owner flow -exclude_time_metric {
  # constrain majority voter and fanout in/outputs to suppress their optimization
  set cells_voter [get_cells -hierarchical -quiet *Voter*]
  set cells_fanout [get_cells -hierarchical -quiet *Fanout*]

  set pins_voter [get_pins -of_objects $cells_voter -filter pin_name=~inA*||pin_name=~inB*||pin_name=~inC*||pin_name=~out*]
  set pins_fanout [get_pins -of_objects $cells_fanout -filter pin_name=~in*||pin_name=~outA*||pin_name=~outB*||pin_name=~outC*]

  set nets_donttouch [get_db [concat $pins_voter $pins_fanout] .hnet]
  set_db $nets_donttouch .dont_touch true

  set fp [open nets_donttouch.txt w]
  foreach_in_collection item $nets_donttouch {
    puts $fp [get_db $item .name]
  }
  close $fp
}

##############################################################################
# STEP set_preserve
##############################################################################
create_flow_step -name set_preserve -owner flow -exclude_time_metric {
  # preserve all instances ending in _preserve
  set cells_preserve [get_cells -hierarchical -quiet *_preserve*]
  set_db $cells_preserve .preserve true

  set fp [open cells_preserve.txt w]
  foreach_in_collection item $cells_preserve {
    puts $fp [get_db $item .name]
  }
  close $fp
}

##############################################################################
# STEP remove_tmr_dont_touch
##############################################################################
create_flow_step -name remove_tmr_dont_touch -owner flow -exclude_time_metric {
  # remove all do-not-touch attributes from set_tmr_dont_touch after synthesis
  set_db [get_db hnets -if {.dont_touch == true}] .dont_touch false
}

##############################################################################
# STEP create_space_groups
##############################################################################
create_flow_step -name create_space_groups -owner flow {
  set start_rpt [file join [get_db flow_report_directory] [get_db flow_report_name] space_groups_start.rpt]
  report_inst_space_group -file $start_rpt

  # Check if this step has been run in this session. If so, exit
  set done [expr [lindex [exec wc -l $start_rpt] 0] != 1]

  if {!$done} {
    puts "Creating space groups"

    # create instance spacing groups for all triplicated registers
    # ensures a minimum spacing to be respected by the tool
    set distance 15

    set A_regs [get_db [get_db insts -if {.name == "*A_reg*"}] .name]
    set B_regs [string map {A_reg B_reg} $A_regs]
    set C_regs [string map {A_reg C_reg} $A_regs]

    foreach A_reg $A_regs B_reg $B_regs C_reg $C_regs {
      create_inst_space_group \
        -group_name $A_reg \
        -inst "$A_reg $B_reg $C_reg" \
        -spacing_x $distance \
        -spacing_y $distance
    }

    report_inst_space_group -file [file join [get_db flow_report_directory] [get_db flow_report_name] space_groups_end.rpt]
  } else {
    puts "Space groups already created."
  }
}

##############################################################################
# STEP add_endcaps
##############################################################################
create_flow_step -name add_endcaps -owner flow {
  if {[get_flow_config add_endcaps_left_edge_cell] != ""} {
      set_db add_endcaps_left_edge  [get_flow_config add_endcaps_left_edge_cell]
  }
  if {[get_flow_config add_endcaps_right_edge] != ""} {
      set_db add_endcaps_right_edge [get_flow_config add_endcaps_right_edge_cell]
  }
  add_endcaps -core_boundary_only -prefix ENDCAP
}

##############################################################################
# STEP add_well_taps
##############################################################################
create_flow_step -name add_well_taps -owner flow {
  if {[get_flow_config add_well_taps_cell] != ""} {
    add_well_taps -cell [get_flow_config add_well_taps_cell] -cell_interval $welltap_gap -checker_board
  }
}

##############################################################################
# STEP check_place
##############################################################################
create_flow_step -name report_check_place -owner flow {
  # checks design placement, mostly to ensure there are no violations
  # of the instance spacing groups for TMR registers
  check_place [file join [get_db flow_report_directory] [get_db flow_report_name] check_place.rpt]
}

##############################################################################
## STEP delete_scan_cells
###############################################################################
create_flow_step -name delete_scan_cells -owner flow {
  # in designs without scan chains, innovus complains when a minimum percentage of cells are not scan cells
  # therefore, delete all scan cell definitions to avoid this check failing during run_place_opt
  delete_all_scan_cells
}

##############################################################################
## STEP disable_dynamic_leakage_views
###############################################################################
create_flow_step -name disable_dynamic_leakage_views -owner flow {
  # disables the dynamic and leakage analysis views during tempus sta (which otherwise will require RC corner spefs that have not been extracted)
  set_analysis_view -setup [get_db analysis_views -if .is_setup] -hold [get_db analysis_views -if .is_hold]
}

##############################################################################
# STEP write_syn_netlist
##############################################################################
create_flow_step -name write_syn_netlist -owner flow {
  # writes verilog netlist and SDF file for simulation
  # these files are expected outputs for tmake
  write_hdl > ../output/[get_flow_config design_name].v
  write_sdf > ../output/[get_flow_config design_name].sdf
  write_hdl > ../output/r2g.v
  write_sdf > ../output/r2g.sdf
}

##############################################################################
# STEP add_metal_fill
##############################################################################
#specify the layer range on which the metal fill shapes will be created
set layer_range "[get_db design_bottom_routing_layer] [get_db design_top_routing_layer]"

create_flow_step -name add_metal_fill -owner flow {
    add_metal_fill \
        -layers $layer_range \
        -stagger diag \
        -timing_aware sta -slack_threshold 0.1

  check_metal_density -layer { M1 M2 M3 M4 M7 M8 } -report metal_density.rpt
}

##############################################################################
# STEP add_pins
##############################################################################
create_flow_step -name add_pins -owner flow {
  foreach pgnet [get_db pg_nets] {
      set pg_stripe [lindex  [get_db $pgnet .special_wires -if { .shape == stripe || .shape == ring } ] {0} ]
      if { $pg_stripe != "" } {
          set pg_x [get_db $pg_stripe .polygon.bbox.ll.x ]
          set pg_y [get_db $pg_stripe .polygon.bbox.ll.y ]
          set pg_L [get_db $pg_stripe .layer.name ]
          puts "Creating OA label for PG net:  [get_db $pgnet .name]"
          create_text \
              -point $pg_x $pg_y \
              -label [get_db $pgnet .name]\
              -orient R0 \
              -layer $pg_L \
              -oa_purpose pin
      }
  }
  foreach p [get_db ports] {
      puts "Creating OA label for signal net: [string map { [ < ] > } [join [get_db $p .name]]]"
      create_text \
          -point [get_db $p .location.x ] [get_db $p .location.y ] \
          -label [string map { [ < ] > } [join [get_db $p .name]]] \
          -orient R0 \
          -layer [get_db $p .layer.name] \
          -oa_purpose pin
  }
}

##############################################################################
# STEP export_design_pre_assemble
##############################################################################
create_flow_step -name export_design_pre_assemble -owner flow {
  # create OA library for final design
  catch {create_oa_lib [get_flow_config -quiet design_name] \
    -oa_attach_tech_lib [lindex [expr [get_flow_config -quiet init_physical_files oa_ref_libs]] 0] \
    -out_dir ../output/[get_flow_config -quiet design_name]}

  # create OA innovus db
  write_db -oa_lib_cell_view [list [get_flow_config -quiet design_name] [get_flow_config -quiet design_name] "innovus"]

  # create OA abstract
  write_oa_abstract \
    -oa_lib [get_flow_config -quiet design_name] \
    -oa_view abstract \
    -stripe_pin all \
    -top_layer [get_flow_config -quiet routing_layers top] \
    -cut_obs
}

##############################################################################
# STEP export_design_post_assemble
##############################################################################
create_flow_step -name export_design_post_assemble -owner flow {
  # write gate level simulation netlist
  write_netlist ../output/[get_flow_config design_name].v

  # write gate level SDF timing annotation file
  set_analysis_view -setup {av_normal_typ av_normal_max__cworst_setup av_normal_max_rcworst_setup av_normal_skew2__cbest_setup av_normal_skew2_rcbest_setup} \
  -hold {av_normal_typ av_normal_min__cbest_hold av_normal_min_rcbest_hold av_normal_max__cworst_hold av_normal_max_rcworst_hold av_normal_skew1__cworst_hold av_normal_skew1_rcworst_hold  av_normal_skew2__cbest_hold av_normal_skew2_rcbest_hold}

  write_sdf \
    -target_application verilog \
    -max_view av_normal_max_rcworst_setup  \
    -typical_view av_normal_typ \
    -min_view av_normal_min__cbest_hold \
    -recompute_delaycal \
    ../output/[get_flow_config design_name].sdf

  # write liberty files for each corner
  foreach corner [list tc_typ tc_max tc_min tc_skew1 tc_skew2] \
          aview [list av_normal_typ av_normal_max_rcworst_setup av_normal_min__cbest_hold av_normal_skew1_rcworst_hold av_normal_skew2__cbest_setup] {
    set_analysis_view -setup $aview -hold $aview
    write_timing_model \
      -lib_name implementation \
      -cell_name [get_flow_config design_name] \
      -view $aview \
      ../output/[get_flow_config design_name]_$corner.lib
  }

  # create OA schematic view
  write_netlist ihdl_netlist.v \
    -exclude_leaf_cells \
    -include_pg_ports \
    -include_phys_insts \
    -exclude_insts_of_cells "[join [get_flow_config add_fillers_cells]] [join [get_flow_config add_well_taps_cell]] [join [get_flow_config add_endcaps_left_edge_cell]] [join [get_flow_config add_endcaps_right_edge_cell]]"

  set fp [open ihdl.param w]
  puts $fp "dest_sch_lib := [get_flow_config -quiet design_name]"
  puts $fp "ref_lib_list := basic, US_8ths, [join [expr [get_flow_config -quiet init_physical_files oa_ref_libs]] ", "]"
  puts $fp "schematic_view_name := schematic"
  puts $fp "symbol_view_name := symbol"
  puts $fp "log_file_name := [file join [get_db flow_log_directory] [get_flow_config -quiet design_name].ihdl.log]"
  puts $fp "map_file_name := [file join [get_db flow_log_directory] [get_flow_config -quiet design_name].ihdl.map.table]"
  puts $fp "power_net := \\VDD_CONNECTIVITY_ERROR!"
  puts $fp "ground_net := \\VSS_CONNECTIVITY_ERROR!"
  puts $fp "import_if_exists := 1"
  close $fp

  exec ihdl +DUMB_SCH -PARAM ihdl.param ihdl_netlist.v >@stdout 2>@stdout

  # create OA layout view
  write_oa \
    [get_flow_config -quiet design_name] [get_db designs .name] layout \
    -auto_remaster \
    -oa_leaf_views {layout abstract}

  # necessary to change the 'fill' layer in the OA to the correct layer
  set fp [open change_filling_purpose.il w]
  puts $fp "cv = dbOpenCellViewByType(\"[get_flow_config -quiet design_name]\" \"[get_flow_config -quiet design_name]\" \"layout\" \"maskLayout\" \"a\")"
  puts $fp "for( i 1 8"
  puts $fp "lpps = car(setof(lpp cv~>lpps lpp~>layerName==sprintf(nil \"M%d\" i) && lpp~>purpose==\"fill\"))"
  puts $fp "foreach( shape lpps~>shapes"
  puts $fp "shape~>lpp=append1('(\"DUMMY\") sprintf(nil \"m%d\" i))"
  puts $fp ");foreach"
  puts $fp ");for"
  puts $fp "dbSave(cv)"
  puts $fp "dbClose(cv)"
  close $fp
  catch {exec virtuoso -nograph -log change_filling_purpose.log -replay change_filling_purpose.il}

  # create GDS
  exec strmout \
    -cdslib cds.lib \
    -library [get_flow_config -quiet design_name] \
    -strmFile ../output/[get_flow_config -quiet design_name].gds \
    -topCell [get_flow_config -quiet design_name] \
    -view layout \
    -layerMap $layer_map \
    -convertPin geometry \
    -convertPcellPin geometry \
    -case preserve \
    -logFile [file join [get_db flow_log_directory] [get_flow_config -quiet design_name].strmout.log] >@stdout 2>@stdout
}

##############################################################################
# STEP run_calibre_drc
##############################################################################
create_flow_step -name run_calibre_drc -owner flow {
  catch {rm -r drc_run}
  catch {mkdir drc_run}
  cd drc_run
  set current_dir [pwd]
  set results_dir $current_dir/../[file join [get_db flow_report_directory] [get_db flow_report_name] [get_db flow_report_prefix]]

  cp ../../config/calibre.drc.runset calibre.drc.runset
  exec sed -i "s|_{DRCRules}|[get_flow_config calibre_drc_deck]|g" calibre.drc.runset
  exec sed -i "s|_{LAYOUTPATH}|$current_dir/../../output/[get_flow_config design_name].gds|g" calibre.drc.runset
  exec sed -i "s|_{cellName}|[get_flow_config design_name]|g" calibre.drc.runset
  exec sed -i "s|_{libName}|[get_flow_config design_name]|g" calibre.drc.runset
  exec sed -i "s|_{outpath}|$results_dir|g" calibre.drc.runset
  exec sed -i "s|_{layoutView}|layout|g" calibre.drc.runset

  catch {exec calibre -gui -drc -runset calibre.drc.runset -batch}
  cd ..

  read_markers -type calibre [file join $current_dir calibre.drc.runset]
}

##############################################################################
# STEP run_calibre_lvs
##############################################################################
create_flow_step -name run_calibre_lvs -owner flow {
  catch {rm -r lvs_run}
  catch {mkdir lvs_run}
  cd lvs_run
  set lvs_dir [pwd]

  cp ../../config/si.env .
  set fp [open "si.env" "a"]

  puts $fp "incFILE = \"$env(TPS_CDL_HEADER_FILE)\""
  puts $fp "hnlNetlistFileName = \"[get_flow_config -quiet design_name].src.net\""
  puts $fp "simCellName = \"[get_flow_config -quiet design_name]\""
  puts $fp "simLibName = \"[get_flow_config -quiet design_name]\""
  puts $fp "simRunDir = \".\""
  close $fp
  catch {exec si . -cdslib ../cds.lib -batch -command netlist}

  cp ../../config/calibre.lvs.runset calibre.lvs.runset
  exec sed -i "s|_{LAYOUTPATH}|$lvs_dir/../../output/[get_flow_config -quiet design_name].gds|g" calibre.lvs.runset
  exec sed -i "s|_{cellName}|[get_flow_config -quiet design_name]|g" calibre.lvs.runset
  exec sed -i "s|_{libName}|[get_flow_config -quiet design_name]|g" calibre.lvs.runset
  exec sed -i "s|_{layoutView}|layout|g" calibre.lvs.runset
  exec sed -i "s|_{schematicView}|schematic|g" calibre.lvs.runset
  exec sed -i "s|_{powerNets}|[get_flow_config -quiet init_power_nets]|g" calibre.lvs.runset
  exec sed -i "s|_{groundNets}|[get_flow_config -quiet init_ground_nets]|g" calibre.lvs.runset
  exec sed -i "s|_{CDLPATH}|$lvs_dir/[get_flow_config -quiet design_name].src.net|g" calibre.lvs.runset

  catch {exec calibre -gui -lvs -runset calibre.lvs.runset -batch}
  cd ..

}

##############################################################################
# STEP create_ldb
##############################################################################
create_flow_step -name create_ldb -owner design {
  foreach corner [list tc_typ tc_max tc_min tc_skew1 tc_skew2] {
    set source_file ../output/[get_flow_config design_name]_$corner.lib
    set dest_file ../output/[get_flow_config design_name]_$corner.ldb
    write_ldb -library $source_file $dest_file
  }
}

##############################################################################
# STEP report_late_paths
##############################################################################
create_flow_step -name report_late_paths -owner flow -exclude_time_metric {
  #- Reports that show detailed timing with Graph Based Analysis (GBA)
  report_timing -max_paths 5   -nworst 1 -path_type endpoint        > [get_db flow_report_directory]/[get_db flow_report_name]/setup.endpoint.rpt
  report_timing -max_paths 1   -nworst 1 -path_type full_clock -net > [get_db flow_report_directory]/[get_db flow_report_name]/setup.worst.rpt
  report_timing -max_paths 500 -nworst 1 -path_type full_clock      > [get_db flow_report_directory]/[get_db flow_report_name]/setup.gba.rpt

  #- Reports that show detailed timing with Path Based Analysis (PBA)
  if {[is_flow -quiet -inside flow:sta]} {
    report_timing -max_paths 50 -nworst 1 -path_type full_clock -retime path_slew_propagation > [get_db flow_report_directory]/[get_db flow_report_name]/setup.pba.rpt
  }
}

##############################################################################
# STEP report_early_paths
##############################################################################
create_flow_step -name report_early_paths -owner flow -exclude_time_metric {
  #- Reports that show detailed early timing with Graph Based Analysis (GBA)
  report_timing -early -max_paths 5   -nworst 1 -path_type endpoint        > [get_db flow_report_directory]/[get_db flow_report_name]/hold.endpoint.rpt
  report_timing -early -max_paths 1   -nworst 1 -path_type full_clock -net > [get_db flow_report_directory]/[get_db flow_report_name]/hold.worst.rpt
  report_timing -early -max_paths 500 -nworst 1 -path_type full_clock      > [get_db flow_report_directory]/[get_db flow_report_name]/hold.gba.rpt

  #- Reports that show detailed timing with Path Based Analysis (PBA)
  if {[is_flow -quiet -inside flow:sta]} {
    report_timing -early -max_paths 50 -nworst 1 -path_type full_clock -retime path_slew_propagation  > [get_db flow_report_directory]/[get_db flow_report_name]/hold.pba.rpt
  }
}

##############################################################################
# STEP genus_to_lec
##############################################################################
create_flow_step -name genus_to_lec -owner flow {
  #- create output location
  set design  [get_db current_design .name]
  set out_dir [file join [get_db flow_db_directory] [get_db flow_report_name]]
  file mkdir $out_dir

  #- write dofile for LEC
  if {[is_flow -inside flow:syn_map]} {
    write_do_lec \
      -top $design \
      -golden_design rtl \
      -revised_design fv_map \
      -logfile [file join [get_db flow_log_directory] lec.[get_db flow_report_name].log] \
      -checkpoint [file join [get_db current_design .verification_directory] lec.[get_db flow_report_name].ckpt] \
      > [file join [get_db current_design .verification_directory] lec.[get_db flow_report_name].do]
  } else {
    write_do_lec \
      -top $design \
      -golden_design fv_map \
      -revised_design [file join $out_dir $design.v.gz] \
      -logfile [file join [get_db flow_log_directory] lec.[get_db flow_report_name].log] \
      -checkpoint [file join [get_db current_design .verification_directory] lec.[get_db flow_report_name].ckpt] \
      > [file join [get_db current_design .verification_directory] lec.[get_db flow_report_name].do]
  }

  #- schedule the LEC flow
  #FlowtoolPredictHint ArgumentRandomise -branch
  schedule_flow \
    -flow lec \
    -branch [get_db flow_report_name] \
    -no_db \
    -no_sync \
    -tool_options "-nogui -lpgxl -do [file join [get_db current_design .verification_directory] lec.[get_db flow_report_name].do]"
}

##############################################################################
# STEP genus_to_clp
##############################################################################
create_flow_step -name genus_to_clp -owner flow {
  #- create output location
  set design  [get_db current_design .name]
  set out_dir [file join [get_db flow_db_directory] [get_db flow_report_name]]
  file mkdir $out_dir

  #- write dofile for CLP
  write_clp_script \
    -design $design \
    -netlist [file join $out_dir $design.v.gz] \
    -log_file [file join [get_db flow_log_directory] clp.[get_db flow_report_name].log] \
    -clp_out_report [file join [get_db flow_report_directory] [get_db flow_report_name] clp.rpt] \
    > [file join [get_db current_design .verification_directory]  clp.[get_db flow_report_name].do]

  #- schedule the CLP flow
  #FlowtoolPredictHint ArgumentRandomise -branch
  schedule_flow \
    -flow clp \
    -branch [get_db flow_report_name] \
    -no_db \
    -no_sync \
    -tool_options "-nogui -lpgxl -verify -do [file join [get_db current_design .verification_directory]  clp.[get_db flow_report_name].do]"
}
