#!/bin/tcsh

./generate_liberty_files.py

source liberate_setup.csh
rm liberate.log
echo "read_library stitched_backbone_typ.lib" > cmd_read_library.tcl && liberate cmd_read_library.tcl >>& liberate.log
echo "read_library stitched_backbone_max.lib" > cmd_read_library.tcl && liberate cmd_read_library.tcl >>& liberate.log
echo "read_library stitched_backbone_min.lib" > cmd_read_library.tcl && liberate cmd_read_library.tcl  >>& liberate.log
echo "read_library stitched_backbone_skew1.lib" > cmd_read_library.tcl && liberate cmd_read_library.tcl  >>& liberate.log
echo "read_library stitched_backbone_skew2.lib" > cmd_read_library.tcl && liberate cmd_read_library.tcl >>& liberate.log
rm cmd_read_library.tcl

grep -i error liberate.log
