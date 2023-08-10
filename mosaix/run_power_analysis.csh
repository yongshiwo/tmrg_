#!/bin/tcsh -e

setenv root_dir `pwd`

# print help by default
echo "source run_power_analysis.csh tru     : Runs the power analysis"
echo "source run_power_analysis.csh tru tmr : Runs the power analysis"

# Argument selection
setenv tmr ""
setenv tmr_c ""

setenv dut ""

foreach i ( $* )
  if ("$i" == "tmr" ) then
    setenv tmr tmr-
    setenv tmr_c TMR
  endif
  if ("$i" == "tru" ) then
    setenv dut tru
  endif
end

#foreach corner (typ min max)
foreach corner (typ)
  if ( -f implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.v ) then
    touch implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.v
  else
    echo "ERROR: missing implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.v"
    echo "calling tmake ..."
    tmake ${dut}-${tmr}impl
  endif
  if ( -f implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.sdf ) then
    touch implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.sdf
  else
    echo "ERROR: missing implementation/${dut}/${tmr}impl/output/${dut}${tmr_c}.sdf"
    exit 1
  endif

  # This will generate the VCD if it does not exist
  if ( ! -f verification/${dut}.${corner}/${tmr}impl-vrf/sanity_test/dut.vcd ) then
    tmake -t sanity_test ${dut}-${tmr}impl-vrf -vo="-define VCD +access+r" -d ${corner} -b ${corner}
  endif

  # This will execute dynamic power analysis
  tmake ${dut}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_20M_idle ; set pa_corner av_normal_typ ; \"'
  tmake ${dut}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_20M_hit_read ; set pa_corner av_normal_typ ; \"'
  tmake ${dut}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_40M_idle ; set pa_corner av_normal_typ ; \"'
  tmake ${dut}-${tmr}impl -f -io='-from ir_dynamic -to ir_dynamic -enabled report_dynamic_ir -inject_tcl \"set pa_scenario base_clk_rate_40M_hit_read ; set pa_corner av_normal_typ ; \"'
end
