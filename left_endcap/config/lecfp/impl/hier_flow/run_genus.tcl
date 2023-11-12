source ../scripts/tmake_config.tcl

read_libs -max_libs $lib_max
read_hdl  -language sv $hdl_files
elaborate $design_name
write_netlist > ../output/r2g.v
exit
