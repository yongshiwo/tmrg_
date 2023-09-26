#!/usr/bin/env python
"""
 Very simple python file to help understand if the std cells used
 by the 12T exists in another std cell flavour.
"""

import sys
from pprint import pprint

# pylint: disable=line-too-long, unspecified-encoding, consider-using-f-string

# How to run, example `peripheryTMR`:
#
# $ pwd
# mosaix_rtl/scripts
# $ grep S2C ../mosaix/implementation/periphery/tmr-impl/output/peripheryTMR.v > peripheryTMR.grep.tmp
# $ grep module $CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog/ccs_13T_DFM_LVT_.v > other_std_cell_flavour.grep.tmp
# $ ./report_stdcell_gates.py  peripheryTMR.grep.tmp other_std_cell_flavour.grep.tmp
# $ rm peripheryTMR.grep.tmp other_std_cell_flavour.grep.tmp

INPUT_FILE = sys.argv[1]
OTHER_STDCELL_FLAVOUR_VERILOG = sys.argv[2]
STD_CELL_PREFIX_WIDTH = 3

STD_CELLS = {}
OTHER_STD_CELLS = []

# Read and process input file
with open(INPUT_FILE) as f_read:
    lines = f_read.read().splitlines()
    for line in lines:
        std_cell_name_ = line.split()[0]
        if std_cell_name_ in STD_CELLS:
            STD_CELLS[std_cell_name_] += 1
        else:
            STD_CELLS[std_cell_name_] = 1
STD_CELLS = dict(sorted(STD_CELLS.items(), key=lambda item: item[1], reverse=True))

# Read and process the other std cells file
with open(OTHER_STDCELL_FLAVOUR_VERILOG) as f_read:
    lines = f_read.read().splitlines()
    for line in lines:
        std_cell_name_ = line.split()[1].split("(")[0]
        if std_cell_name_ not in OTHER_STD_CELLS:
            OTHER_STD_CELLS.append(std_cell_name_)


# Prepare prints

print("Sort by quantity:")
pprint(STD_CELLS)

print("Other stdcell list:")
pprint(sorted(OTHER_STD_CELLS))

# see if exists ..
OTHER_STD_CELLS_NOPREFIX = []
for std_cell_ in OTHER_STD_CELLS:
    OTHER_STD_CELLS_NOPREFIX.append(std_cell_[STD_CELL_PREFIX_WIDTH:])

for std_cell_ in STD_CELLS:
    std_cell_noprefix = std_cell_[STD_CELL_PREFIX_WIDTH:]
    if std_cell_noprefix in OTHER_STD_CELLS_NOPREFIX:
        print(
            "*** FOUND '%s' with '%d' occurencies"
            % (std_cell_noprefix, STD_CELLS[std_cell_])
        )
    else:
        print(
            "NOT FOUND '%s' with '%d' occurencies"
            % (std_cell_noprefix, STD_CELLS[std_cell_])
        )
