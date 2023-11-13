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

# read mmmc
read_mmmc ../hier_flow/mmmc.tcl

# initiate design
read_physical -oa_ref_libs $oa_libs
read_netlist ../output/r2g.v -top $design_name
init_design

# create OA lib
rm -rf ../output/oa/$design_name
set_db oa_new_lib_compress_level 0
create_oa_lib $design_name -out_dir ../output/oa/$design_name -oa_reference_tech_libs $oa_reftech_lib

# floorplan and object dimensions
set die_to_core 0
set lec_w  4500
set rsu_w 21666
set rec_w  1500
set smosaixfp_w [expr $lec_w + $rsu_w + $rec_w]
set smosaixfp_h 19564

create_floorplan -core_margins_by die -site $floorplan_site -die_size \
    $lec_w \
    $smosaixfp_h \
    $die_to_core $die_to_core $die_to_core $die_to_core

read_power_intent -cpf ../hier_flow/power.cpf
commit_power_intent

if {1} {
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
    add_stripes -nets {GAVDD GAVSS GDVDD GDVSS SVDD SVSS TXVDD TXVSS} -layer M7 -direction horizontal -width 10 -spacing 2.5 -set_to_set_distance 100 -extend_to design_boundary -create_pins 1 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -pad_core_ring_top_layer_limit ZA -pad_core_ring_bottom_layer_limit M1 -block_ring_top_layer_limit ZA -block_ring_bottom_layer_limit M1 -use_wire_group 0 -snap_wire_center_to_grid none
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

write_db -oa_lib_cell_view "$design_name $design_name innovus"
write_oa $design_name $design_name layout -auto_remaster -oa_leaf_views {layout abstract}
write_oa_abstract -oa_lib $design_name -oa_view abstract -stripe_pin all -top_layer ZA -cut_obs

write_netlist ../output/lvs.v -exclude_leaf_cells -include_pg_ports
exec env CDS_AUTO_CKIN=none ihdl +DUMB_SCH -PARAM ../hier_flow/ihdlParamFile ../output/lvs.v > verilog_in.rpt
