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
set nr_rsu 12
set smosaixfp_w [expr $lec_w + $nr_rsu*$rsu_w + $rec_w]
set smosaixfp_h 19564

create_floorplan -core_margins_by die -site $floorplan_site -die_size \
    $smosaixfp_w \
    $smosaixfp_h \
    $die_to_core $die_to_core $die_to_core $die_to_core

read_power_intent -cpf ../hier_flow/power.cpf
commit_power_intent

# place objects
set_db inst:${design_name}/lec_inst   .location "0 0"
connect_global_net GDVDD -type pgpin -pin GDVDD -hinst lec_inst -override
connect_global_net GDVSS -type pgpin -pin GDVSS -hinst lec_inst -override
connect_global_net GAVDD -type pgpin -pin GAVDD -hinst lec_inst -override
connect_global_net GAVSS -type pgpin -pin GAVSS -hinst lec_inst -override
connect_global_net SVDD  -type pgpin -pin SVDD  -hinst lec_inst -override
connect_global_net SVSS  -type pgpin -pin SVSS  -hinst lec_inst -override
connect_global_net PSUB  -type pgpin -pin PSUB  -hinst lec_inst -override

for {set i 0} {$i < ${nr_rsu}} {incr i} {
    set_db inst:${design_name}/rsu_inst_${i} .location "[expr $lec_w + $i*$rsu_w] 0"
    connect_global_net GDVDD -type pgpin -pin GDVDD -hinst rsu_inst_${i} -override
    connect_global_net GDVSS -type pgpin -pin GDVSS -hinst rsu_inst_${i} -override
    connect_global_net GAVDD -type pgpin -pin GAVDD -hinst rsu_inst_${i} -override
    connect_global_net GAVSS -type pgpin -pin GAVSS -hinst rsu_inst_${i} -override
    connect_global_net SVDD  -type pgpin -pin SVDD  -hinst rsu_inst_${i} -override
    connect_global_net SVSS  -type pgpin -pin SVSS  -hinst rsu_inst_${i} -override
    connect_global_net PSUB  -type pgpin -pin PSUB  -hinst rsu_inst_${i} -override
}

set_db inst:${design_name}/rec_inst   .location "[expr $lec_w + $nr_rsu*$rsu_w] 0"
connect_global_net GDVDD -type pgpin -pin GDVDD -hinst rec_inst -override
connect_global_net GDVSS -type pgpin -pin GDVSS -hinst rec_inst -override
connect_global_net GAVDD -type pgpin -pin GAVDD -hinst rec_inst -override
connect_global_net GAVSS -type pgpin -pin GAVSS -hinst rec_inst -override
connect_global_net SVDD  -type pgpin -pin SVDD  -hinst rec_inst -override
connect_global_net SVSS  -type pgpin -pin SVSS  -hinst rec_inst -override
connect_global_net PSUB  -type pgpin -pin PSUB  -hinst rec_inst -override

# place pins
#(missing)

# timing, etc ...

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

write_netlist ../output/lvs.v -exclude_leaf_cells -include_pg_ports
catch {exec env CDS_AUTO_CKIN=none ihdl +DUMB_SCH -PARAM ../hier_flow/ihdlParamFile ../output/lvs.v > verilog_in.rpt}

# ################################################################################################################
# and now assembled
assemble_design -oa_block lecfp lecfp layout
assemble_design -oa_block rsufp rsufp layout
assemble_design -oa_block recfp recfp layout

# time design, etc;
write_netlist ../output/${design_name}.assembled.v

set_analysis_view \
        -setup { AV_MAX_RCWORST_setup AV_MAX_CWORST_setup AV_SKEW2_RCBEST_setup AV_SKEW2_CBEST_setup } \
        -hold  { AV_TYP_hold AV_MIN_RCBEST_hold AV_MIN_CBEST_hold AV_MAX_RCWORST_hold AV_MAX_CWORST_hold AV_SKEW2_RCBEST_hold AV_SKEW2_CBEST_hold AV_SKEW1_RCWORST_hold AV_SKEW1_CWORST_hold }

write_sdf  \
    -edges check_edge               \
    -min_view      AV_MIN_RCBEST_hold \
    -max_view      AV_MAX_RCWORST_hold    \
    -typical_view  AV_TYP_hold    \
    ../output/${design_name}.assembled.sdf
