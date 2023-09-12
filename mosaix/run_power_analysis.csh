#!/bin/tcsh -e

setenv root_dir `pwd`

# print help by default
echo "source run_power_analysis.csh periphery              : Runs the power analysis"
echo "source run_power_analysis.csh periphery tmr          : Runs the power analysis"
echo "source run_power_analysis.csh peripheryFloorplan     : Runs the power analysis"
echo "source run_power_analysis.csh peripheryFloorplan tmr : Runs the power analysis"

# Argument selection
setenv tmr ""
setenv tmr_c ""

setenv dut ""

foreach i ( $* )
  if ("$i" == "tmr" ) then
    setenv tmr tmr-
    setenv tmr_c TMR
  endif

  if ("$i" == "periphery" ) then
    setenv dut periphery
    setenv folder periphery
  endif

  if ("$i" == "peripheryFloorplan" ) then
    setenv dut periphery
    setenv folder peripheryFloorplan
  endif

end

#foreach corner (typ min max)
foreach corner (typ)
  if ( -f implementation/${folder}/${tmr}impl/output/${dut}${tmr_c}.v ) then
    touch implementation/${folder}/${tmr}impl/output/${dut}${tmr_c}.*
  else
    echo "ERROR: missing implementation/${folder}/${tmr}impl/output/${dut}${tmr_c}.v"
    exit 1
  endif

  if ( -f implementation/${folder}/${tmr}impl/output/${dut}${tmr_c}.sdf ) then
    touch implementation/${folder}/${tmr}impl/output/${dut}${tmr_c}.sdf
  else
    echo "ERROR: missing implementation/${folder}/${tmr}impl/output/${dut}${tmr_c}.sdf"
    exit 1
  endif

  # This will generate the VCD if it does not exist
  if ( ! -f verification/${folder}.${corner}/${tmr}impl-vrf/power_analysis/dut.vcd ) then
    tmake -t power_analysis ${folder}-${tmr}impl-vrf -vo="-define VCD +access+r" -d ${corner} -b ${corner}
  endif

  # This will execute dynamic power analysis
  # tmake ${folder}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_20M_idle ; set pa_corner av_normal_typ ; \"'
  tmake ${folder}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_20M_physics ; set pa_corner av_normal_typ ; \"'
  # tmake ${folder}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_40M_idle ; set pa_corner av_normal_typ ; \"'
  # tmake ${folder}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_40M_physics ; set pa_corner av_normal_typ ; \"'
end
