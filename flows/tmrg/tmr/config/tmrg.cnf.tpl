[global]
top_module = $TMAKE_TOP

[tmrg]
# output direcotry
tmr_dir     = output

#number of spaces to be insterted for indentation
spaces      = 2

overwrite_files   = True

# Defines whether common definitions (as majorirtyVoter, fanout) should be 
# added to the output verilog file. If yes, the definitions are added to the 
# file which contains top level cell. One has to define voter_definition and
# fanout_definition
add_common_definitions = True

# path to the file which contains majorityVoter module declaration
# (relative to tmrg.py script or absolut path)
voter_definition  = ../common/voter.v

# path to the file which contains fanout module declaration
# (relative to tmrg.py script or absolut path)
fanout_definition = ../common/fanout.v

# should SDC file for DC be generated? [true/false]
sdc_generate = false

# should headers of SDC file be added ? [true/false]
sdc_headers = true

# file name of sdc file (if empty, SDC file will have the same name as top module)
sdc_file_name = output/tmrg.sdc

# file list to be processed (space separated)
files = $TMAKE_DESIGN_VERILOG_FILES

# libs list to be processed (space separated)
libs =

