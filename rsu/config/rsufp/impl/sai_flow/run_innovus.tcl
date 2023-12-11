# /*******************************************************************************
# **  MOSAIX                                                                     *
# **  Copyright (C) 2023 MOSAIX design team, CERN                                *
# **  www.cern.ch/mosaix                                                         *
# **                                                                             *
# **  This IP block is free for HEP experiments and other scientific research    *
# **  purposes. Commercial exploitation of a chip containing the IP is not       *
# **  permitted.  You can not redistribute the IP without written permission     *
# **  from the authors. Any modifications of the IP have to be communicated back *
# **  to the authors. The use of the IP should be acknowledged in publications,  *
# **  public presentations, user manual, and other documents.                    *
# **                                                                             *
# **  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
# **  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
# **  FOR A PARTICULAR PURPOSE.                                                  *
# **                                                                             *
# **                                                                             *
# **  History:                                                                   *
# **  2023/11/08 Pedro Leitao    : Created                                       *

# work in progress

# **                                                                             *
# ********************************************************************************/

# This single tcl scripts generates the necessary partitions for lec, rsu and rec

# Reads configuration and helper files
source ../scripts/tmake_config.tcl
source ../hier_flow/innovus_setup.tcl

# floorplan and object dimensions
set die_to_core 0
set lec_w  4500
set rsu_w 21666
set rec_w  1500
set smosaix_w [expr $lec_w + $rsu_w + $rec_w]
set mosaix_h 19564

set pads_w 310 ;# from MOSAIX_pads/aux_tile_pads_2pads
set pads_h 364 ;# from MOSAIX_pads/aux_tile_pads_2pads
set sbb_wrapper_w 60
set power_switches_w 20

set tile_w [expr ($rsu_w - 2*$sbb_wrapper_w)/6]

set unit_bias_w [expr $tile_w - $power_switches_w]
set unit_bias_h 60

set pixel_matrix_w [expr $tile_w - $power_switches_w]

set periphery_w [expr $tile_w - $power_switches_w]
set periphery_h 100

set sbb_wrapper_h    [expr $mosaix_h/2 - ($periphery_h + $pads_h)]
set power_switches_h [expr $mosaix_h/2 - ($periphery_h + $pads_h)]
set pixel_matrix_h   [expr $mosaix_h/2 - ($periphery_h + $pads_h + $unit_bias_h)]


# read mmmc
read_mmmc ../hier_flow/mmmc.tcl
read_physical -oa_ref_libs $oa_libs
read_netlist ../output/r2g.v -top $design_name
read_power_intent -cpf ../hier_flow/power.cpf
read_sai ../sai_flow/floorplan.sai
end_sai

# Create floorplan
create_floorplan -core_margins_by die -site $floorplan_site -die_size \
    $rsu_w \
    $mosaix_h \
    $die_to_core $die_to_core $die_to_core $die_to_core

# Delete all rows
split_row -area "0 0 $rsu_w $mosaix_h"

# Create black boxes
create_blackbox -cell sbb_buf_wrapper                 -size $sbb_wrapper_w    $sbb_wrapper_h    -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell unit_bias_wrapper               -size $unit_bias_w      $unit_bias_h      -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell pixel_matrix_wrapper            -size $pixel_matrix_w   $pixel_matrix_h   -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell power_switches_wrapper          -size $power_switches_w $power_switches_h -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell peripheryTMR                    -size $periphery_w      $periphery_h      -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell sensor_tile_aux_pads_gsrvdomain -size $pads_w           $pads_h      -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell sensor_tile_aux_pads_ganadomain -size $pads_w           $pads_h           -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell sensor_tile_aux_pads_gdigdomain -size $pads_w           $pads_h           -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }
create_blackbox -cell sensor_tile_aux_pads_psubdomain -size $pads_w           $pads_h           -core_spacing 0.0 0.0 0.0 0.0 -reserved_layer { 1 2 3 }

# Place all macros accordingly
# sbb
set_db inst:${design_name}/sbb_buf_wrapper_0 .orient mx
set_db inst:${design_name}/sbb_buf_wrapper_1 .orient mx
set_db inst:${design_name}/sbb_buf_wrapper_0 .location "0               [expr ${mosaix_h}/2]"
set_db inst:${design_name}/sbb_buf_wrapper_1 .location "[expr $rsu_w/2] [expr ${mosaix_h}/2]"
set_db inst:${design_name}/sbb_buf_wrapper_2 .location "0               [expr $pads_h + $periphery_h]"
set_db inst:${design_name}/sbb_buf_wrapper_3 .location "[expr $rsu_w/2] [expr $pads_h + $periphery_h]"

# tiles
for {set i 0} {$i<6} {incr i} {
    set_db inst:${design_name}/tile_${i}/power_switches_wrapper_inst .orient mx
    set_db inst:${design_name}/tile_${i}/pixel_matrix_wrapper_inst   .orient mx
    set_db inst:${design_name}/tile_${i}/periphery_inst              .orient mx
    set_db inst:${design_name}/tile_${i}/unit_bias_wrapper_inst      .orient mx
}

for {set i 0} {$i<3} {incr i} {
    set sensor_tile_offset [expr $sbb_wrapper_w + ${i}*${tile_w}]
    set tile_id [expr 0+$i]
    set_db inst:${design_name}/tile_${tile_id}/power_switches_wrapper_inst .location "$sensor_tile_offset [expr $mosaix_h/2]"
    set_db inst:${design_name}/tile_${tile_id}/pixel_matrix_wrapper_inst   .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2 + $unit_bias_h]"
    set_db inst:${design_name}/tile_${tile_id}/periphery_inst              .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2 + $unit_bias_h + $pixel_matrix_h]"
    set_db inst:${design_name}/tile_${tile_id}/unit_bias_wrapper_inst      .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2]"
}

for {set i 0} {$i<3} {incr i} {
    set sensor_tile_offset [expr $rsu_w/2 + $sbb_wrapper_w + ${i}*${tile_w}]
    set tile_id [expr 3+$i]
    set_db inst:${design_name}/tile_${tile_id}/power_switches_wrapper_inst .location "$sensor_tile_offset [expr $mosaix_h/2]"
    set_db inst:${design_name}/tile_${tile_id}/pixel_matrix_wrapper_inst   .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2 + $unit_bias_h]"
    set_db inst:${design_name}/tile_${tile_id}/periphery_inst              .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2 + $unit_bias_h + $pixel_matrix_h]"
    set_db inst:${design_name}/tile_${tile_id}/unit_bias_wrapper_inst      .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2]"
}

for {set i 0} {$i<3} {incr i} {
    set sensor_tile_offset [expr $sbb_wrapper_w + ${i}*${tile_w}]
    set tile_id [expr 6+$i]
    set_db inst:${design_name}/tile_${tile_id}/power_switches_wrapper_inst .location "$sensor_tile_offset [expr $pads_h + $periphery_h]"
    set_db inst:${design_name}/tile_${tile_id}/pixel_matrix_wrapper_inst   .location "[expr $sensor_tile_offset + $power_switches_w] [expr $pads_h + $periphery_h]"
    set_db inst:${design_name}/tile_${tile_id}/periphery_inst              .location "[expr $sensor_tile_offset + $power_switches_w] [expr $pads_h]"
    set_db inst:${design_name}/tile_${tile_id}/unit_bias_wrapper_inst      .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2 - $unit_bias_h]"
}

for {set i 0} {$i<3} {incr i} {
    set sensor_tile_offset [expr $rsu_w/2 + $sbb_wrapper_w + ${i}*${tile_w}]
    set tile_id [expr 9+$i]
    set_db inst:${design_name}/tile_${tile_id}/power_switches_wrapper_inst .location "$sensor_tile_offset [expr $pads_h + $periphery_h]"
    set_db inst:${design_name}/tile_${tile_id}/pixel_matrix_wrapper_inst   .location "[expr $sensor_tile_offset + $power_switches_w] [expr $pads_h + $periphery_h]"
    set_db inst:${design_name}/tile_${tile_id}/periphery_inst              .location "[expr $sensor_tile_offset + $power_switches_w] [expr $pads_h]"
    set_db inst:${design_name}/tile_${tile_id}/unit_bias_wrapper_inst      .location "[expr $sensor_tile_offset + $power_switches_w] [expr $mosaix_h/2 - $unit_bias_h]"
}

for {set i 0} {$i<3} {incr i} {
    set_db inst:${design_name}/sensor_tile_aux_pads_gsrvdomain_inst_${i} .orient mx
    set_db inst:${design_name}/sensor_tile_aux_pads_ganadomain_inst_${i} .orient mx
    set_db inst:${design_name}/sensor_tile_aux_pads_gdigdomain_inst_${i} .orient mx
    set_db inst:${design_name}/sensor_tile_aux_pads_psubdomain_inst_${i} .orient mx
}
for {set i 0} {$i<3} {incr i} {
    set tile_id [expr 2*$i]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_gsrvdomain_inst_${i} .location "$ix [expr ${mosaix_h} - $pads_h]"
}
for {set i 3} {$i<6} {incr i} {
    set tile_id [expr 2*$i]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_gsrvdomain_inst_${i} .location "$ix 0"
}
for {set i 0} {$i<3} {incr i} {
    set tile_id [expr 2*$i + 1]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_ganadomain_inst_${i} .location "$ix [expr ${mosaix_h} - $pads_h]"
}
for {set i 3} {$i<6} {incr i} {
    set tile_id [expr 2*$i + 1]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_ganadomain_inst_${i} .location "$ix 0"
}
for {set i 0} {$i<3} {incr i} {
    set tile_id [expr 2*$i]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_gdigdomain_inst_${i} .location "[expr $ix + $tile_w - $pads_w - $power_switches_w] [expr ${mosaix_h} - $pads_h]"
}
for {set i 3} {$i<6} {incr i} {
    set tile_id [expr 2*$i]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_gdigdomain_inst_${i} .location "[expr $ix + $tile_w - $pads_w - $power_switches_w]  0"
}
for {set i 0} {$i<3} {incr i} {
    set tile_id [expr 2*$i + 1]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_psubdomain_inst_${i} .location "[expr $ix + $tile_w - $pads_w - $power_switches_w] [expr ${mosaix_h} - $pads_h]"
}
for {set i 3} {$i<6} {incr i} {
    set tile_id [expr 2*$i + 1]
    set ix [get_db inst:${design_name}/tile_${tile_id}/periphery_inst .location.x]
    set_db inst:${design_name}/sensor_tile_aux_pads_psubdomain_inst_${i} .location "[expr $ix + $tile_w - $pads_w - $power_switches_w]  0"
}

# Create partitions
# tile 6 is just an example, for now
set tile_id 6
create_boundary_constraint -type fence -hinst pm_sc_${tile_id} -rects "0 0 [expr $sbb_wrapper_w + $power_switches_w] [expr $periphery_h + $pads_h]"
create_row -site $floorplan_site -rects "0 0 [expr $sbb_wrapper_w + $power_switches_w] [expr $periphery_h + $pads_h]"
create_partition -hinst pm_sc_6 -core_spacing 0.0 0.0 0.0 0.0 -rail_width 0.0 -min_pitch_left 2 -min_pitch_right 2 -min_pitch_top 2 -min_pitch_bottom 2 -reserved_layer { 1 2 3 4 5 6 7} -pin_layer_top { 2 4 6} -pin_layer_left { 3 5 7} -pin_layer_bottom { 2 4 6} -pin_layer_right { 3 5 7} -place_halo 0.0 0.0 0.0 0.0 -route_halo 0.0 -route_halo_top_layer 4 -route_halo_bottom_layer 1

if {0} {
    # power stripe for testing; add here what needs to be added
    set_db add_stripes_ignore_block_check false
    set_db add_stripes_break_at none
    set_db add_stripes_route_over_rows_only false
    set_db add_stripes_rows_without_stripes_only false
    set_db add_stripes_extend_to_closest_target none
    set_db add_stripes_stop_at_last_wire_for_area false
    set_db add_stripes_partial_set_through_domain false
    set_db add_stripes_ignore_non_default_domains true
    set_db add_stripes_trim_antenna_back_to_shape none
    set_db add_stripes_spacing_type edge_to_edge
    set_db add_stripes_spacing_from_block 0
    set_db add_stripes_stripe_min_length stripe_width
    set_db add_stripes_stacked_via_top_layer ZA
    set_db add_stripes_stacked_via_bottom_layer M1
    set_db add_stripes_via_using_exact_crossover_size false
    set_db add_stripes_split_vias false
    set_db add_stripes_orthogonal_only true
    set_db add_stripes_allow_jog { padcore_ring  block_ring }
    set_db add_stripes_skip_via_on_pin {  standardcell }
    set_db add_stripes_skip_via_on_wire_shape {  noshape   }
    add_stripes -nets {GAVDD GAVSS GDVDD GDVSS SVDD SVSS TXVDD TXVSS PSUB} -layer M7 -direction horizontal -width 10 -spacing 2.5 -set_to_set_distance 100 -extend_to design_boundary -create_pins 1 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -pad_core_ring_top_layer_limit ZA -pad_core_ring_bottom_layer_limit M1 -block_ring_top_layer_limit ZA -block_ring_bottom_layer_limit M1 -use_wire_group 0 -snap_wire_center_to_grid none
}

# Export all necessary views
# { AV_TYP_hold AV_MIN_RCBEST_hold AV_MIN_CBEST_hold AV_MAX_RCWORST_hold AV_MAX_CWORST_hold AV_SKEW2_RCBEST_hold AV_SKEW2_CBEST_hold AV_SKEW1_RCWORST_hold AV_SKEW1_CWORST_hold }

set_analysis_view -setup { AV_TYP_hold } -hold { AV_TYP_hold }
write_timing_model ../output/${design_name}_typ.lib -lib_name ${design_name} -view AV_TYP_hold

set_analysis_view -setup { AV_MAX_RCWORST_hold } -hold { AV_MAX_RCWORST_hold }
write_timing_model ../output/${design_name}_max.lib -lib_name ${design_name} -view AV_MAX_RCWORST_hold

set_analysis_view -setup { AV_MIN_RCBEST_hold } -hold { AV_MIN_RCBEST_hold }
write_timing_model ../output/${design_name}_min.lib -lib_name ${design_name} -view AV_MIN_RCBEST_hold

set_analysis_view -setup { AV_SKEW1_RCWORST_hold } -hold { AV_SKEW1_RCWORST_hold }
write_timing_model ../output/${design_name}_skew1.lib -lib_name ${design_name} -view AV_SKEW1_RCWORST_hold

set_analysis_view -setup { AV_SKEW2_RCBEST_hold } -hold { AV_SKEW2_RCBEST_hold }
write_timing_model ../output/${design_name}_skew2.lib -lib_name ${design_name} -view AV_SKEW2_RCBEST_hold

write_netlist ../output/${design_name}.v

set_analysis_view \
        -setup { AV_MAX_RCWORST_setup AV_MAX_CWORST_setup AV_SKEW2_RCBEST_setup AV_SKEW2_CBEST_setup } \
        -hold  { AV_TYP_hold AV_MIN_RCBEST_hold AV_MIN_CBEST_hold AV_MAX_RCWORST_hold AV_MAX_CWORST_hold AV_SKEW2_RCBEST_hold AV_SKEW2_CBEST_hold AV_SKEW1_RCWORST_hold AV_SKEW1_CWORST_hold }

write_sdf  \
    -edges check_edge               \
    -min_view      AV_MIN_RCBEST_hold \
    -max_view      AV_MAX_RCWORST_hold    \
    -typical_view  AV_TYP_hold    \
    ../output/${design_name}.sdf


# create OA lib
rm -rf ../output/oa/$design_name
catch {exec sed -i "/DEFINE rsufp/d" cds.lib}
set_db oa_new_lib_compress_level 0
create_oa_lib $design_name -out_dir ../output/oa/$design_name -oa_reference_tech_libs $oa_reftech_lib

# write db
write_db -oa_lib_cell_view "$design_name $design_name innovus"
write_oa $design_name $design_name layout -auto_remaster -oa_leaf_views {layout abstract}
write_oa_abstract -oa_lib $design_name -oa_view abstract -stripe_pin all -top_layer ZA -cut_obs

write_netlist ../output/lvs.v -exclude_leaf_cells -include_pg_ports
catch {exec env CDS_AUTO_CKIN=none ihdl +DUMB_SCH -PARAM ../hier_flow/ihdlParamFile ../output/lvs.v}
