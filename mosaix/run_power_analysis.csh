#!/bin/tcsh -e

setenv root_dir `pwd`

# print help by default
echo "poorsman argparse -- the arg order matters!"
echo "source run_power_analysis.csh dut-periphery     corner-[typ,min,max] scenario-[idle,physics-low,physics-medium,physics-high]"
echo "source run_power_analysis.csh dut-periphery tmr corner-[typ,min,max] scenario-[idle,physics-low,physics-medium,physics-high]"

# Argument selection
setenv tmr ""
setenv tmr_c ""

setenv dut ""
setenv av_corner ""
setenv sim_corner ""
setenv sim_target_name ""
setenv pa_scenario ""
setenv pa_vcd_scope ""
setenv pa_vcd_file ""
setenv pa_vcd_start ""
setenv pa_vcd_end ""

foreach i ( $* )

  echo $i

  if ("$i" == "dut-periphery" ) then
    setenv dut periphery
  endif

  if ("$i" == "tmr" ) then
    setenv tmr tmr-
    setenv tmr_c TMR
  endif

  if ("$i" == "corner-typ" ) then
    setenv av_corner av_normal_typ
    setenv sim_corner typ
  endif

  if ("$i" == "corner-min" ) then
    setenv av_corner av_normal_min__cbest_hold
    setenv sim_corner min
  endif

  if ("$i" == "corner-max" ) then
    setenv av_corner av_normal_max_rcworst_setup
    setenv sim_corner max
  endif

  if ("$i" == "scenario-idle" ) then
    if ("$dut" == "periphery") then
      setenv sim_target_name physics_data_test.medium
      setenv pa_scenario idle
      setenv pa_vcd_scope periphery_physics_data_test.dut
      setenv pa_vcd_file $MOSAIX_GIT_ROOT/mosaix/verification/${dut}.${sim_corner}/tmr-impl-vrf/${sim_target_name}/dut.vcd
      setenv pa_vcd_start  21105001ps
      setenv pa_vcd_end   121605001ps
    endif
  endif

  if ("$i" == "scenario-physics-low" ) then
    if ("$dut" == "periphery") then
      setenv sim_target_name physics_data_test.low
      setenv pa_scenario physics_low
      setenv pa_vcd_scope periphery_physics_data_test.dut
      setenv pa_vcd_file $MOSAIX_GIT_ROOT/mosaix/verification/${dut}.${sim_corner}/tmr-impl-vrf/${sim_target_name}/dut.vcd
      setenv pa_vcd_start 123615001ps
      setenv pa_vcd_end   228135001ps
    endif
  endif

  if ("$i" == "scenario-physics-medium" ) then
    if ("$dut" == "periphery") then
      setenv sim_target_name physics_data_test.medium
      setenv pa_scenario physics_medium
      setenv pa_vcd_scope periphery_physics_data_test.dut
      setenv pa_vcd_file $MOSAIX_GIT_ROOT/mosaix/verification/${dut}.${sim_corner}/tmr-impl-vrf/${sim_target_name}/dut.vcd
      setenv pa_vcd_start 123615001ps
      setenv pa_vcd_end   228135001ps
    endif
  endif

  if ("$i" == "scenario-physics-high" ) then
    if ("$dut" == "periphery") then
      setenv sim_target_name physics_data_test.high
      setenv pa_scenario physics_high
      setenv pa_vcd_scope periphery_physics_data_test.dut
      setenv pa_vcd_file $MOSAIX_GIT_ROOT/mosaix/verification/${dut}.${sim_corner}/tmr-impl-vrf/${sim_target_name}/dut.vcd
      setenv pa_vcd_start 123615001ps
      setenv pa_vcd_end   228135001ps
    endif
  endif

end

# check that tmrg exists
if ( -f implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.v ) then
  touch implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.*
else
  echo "ERROR: missing implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.v"
  exit 1
endif

# check that impl exists
if ( -f implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.sdf ) then
  touch implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.sdf
else
  echo "ERROR: missing implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.sdf"
  exit 1
endif

# This will generate the VCD if it does not exist
if ( ! -f ${pa_vcd_file} ) then
  tmake -t ${sim_target_name} ${dut}-${tmr}impl-vrf -vo="-define VCD +access+r" -d ${sim_corner} -b ${sim_corner}
endif

if ("$dut" == "periphery") then
  tmake ${dut}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -db \"oa . ${dut}${tmr_c} export_verify_block_finish\" -inject_tcl \"set pa_scenario ${pa_scenario} ; set pa_corner ${av_corner} ; set pa_vcd_scope ${pa_vcd_scope} ; set pa_vcd_file ${pa_vcd_file} ; set pa_vcd_start ${pa_vcd_start} ; set pa_vcd_end ${pa_vcd_end} ; \"'
endif
