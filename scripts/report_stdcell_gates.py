#!/usr/bin/env python
"""
 Very simple python file to help understand if the std cells used
 by the 12T exists in another std cell flavour.
"""

import sys

# pylint: disable=line-too-long, unspecified-encoding, consider-using-f-string

# How to run, example `peripheryTMR`:
#
# $ pwd
# mosaix_rtl/scripts
# $ grep S2C ../mosaix/implementation/periphery/tmr-impl/output/peripheryTMR.v > peripheryTMR.grep.tmp
# $ grep "module " $CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog/ccs_13T_DFM_LVT_.v > other_std_cell_flavour.grep.tmp
# $ ./report_stdcell_gates.py  peripheryTMR.grep.tmp other_std_cell_flavour.grep.tmp > report_stdcell_gates.rpt
# $ rm peripheryTMR.grep.tmp other_std_cell_flavour.grep.tmp

INPUT_FILE = sys.argv[1]
OTHER_STDCELL_FLAVOUR_VERILOG = sys.argv[2]
STD_CELL_PREFIX_WIDTH = 3

STD_CELLS = {}
OTHER_STD_CELLS = []
STD_CELLS_BASENAME = {}
OTHER_STD_CELLS_BASENAME = []

# Read and process input file
with open(INPUT_FILE) as f_read:
    lines = f_read.read().splitlines()
    for line in lines:

        # complete name
        std_cell_name_ = line.split()[0]
        if std_cell_name_ in STD_CELLS:
            STD_CELLS[std_cell_name_] += 1
        else:
            STD_CELLS[std_cell_name_] = 1

        # base name
        std_cell_name_ = std_cell_name_[STD_CELL_PREFIX_WIDTH:]
        if std_cell_name_[-1].isdigit():
            std_cell_name_ = std_cell_name_[:-1]
            if std_cell_name_[-1].isdigit():
                std_cell_name_ = std_cell_name_[:-1]
        if std_cell_name_ in STD_CELLS_BASENAME:
            STD_CELLS_BASENAME[std_cell_name_] += 1
        else:
            STD_CELLS_BASENAME[std_cell_name_] = 1

STD_CELLS = dict(sorted(STD_CELLS.items(), key=lambda item: item[1]))
STD_CELLS_BASENAME = dict(sorted(STD_CELLS_BASENAME.items(), key=lambda x: x[1]))

# Read and process the other std cells file
with open(OTHER_STDCELL_FLAVOUR_VERILOG) as f_read:
    lines = f_read.read().splitlines()
    for line in lines:

        # complete name
        std_cell_name_ = line.split()[1].split("(")[0]
        if std_cell_name_ not in OTHER_STD_CELLS:
            OTHER_STD_CELLS.append(std_cell_name_)

        # base name
        std_cell_name_ = std_cell_name_[STD_CELL_PREFIX_WIDTH:]
        if std_cell_name_[-1].isdigit():
            std_cell_name_ = std_cell_name_[:-1]
            if std_cell_name_[-1].isdigit():
                std_cell_name_ = std_cell_name_[:-1]
        if std_cell_name_ not in OTHER_STD_CELLS_BASENAME:
            OTHER_STD_CELLS_BASENAME.append(std_cell_name_)

OTHER_STD_CELLS = sorted(OTHER_STD_CELLS)
OTHER_STD_CELLS_BASENAME = sorted(OTHER_STD_CELLS_BASENAME)

# Prepare prints
print("##########################\nSort by quantity:")
for item_, value_ in STD_CELLS.items():
    print("'%6s' : '%d'" % (item_, value_))

print("##########################\nOther stdcell list:")
for value_ in OTHER_STD_CELLS:
    print("%s" % (value_))

print("##########################\nSort by quantity [basename]:")
for item_, value_ in STD_CELLS_BASENAME.items():
    print("%s : %d" % (item_, value_))

print("##########################\nOther stdcell list [basename]:")
for value_ in OTHER_STD_CELLS_BASENAME:
    print("%s" % (value_))

# see if exists with driving strength
print("***** FULL CELLNAME *****")
for std_cell_ in STD_CELLS:
    if std_cell_ in OTHER_STD_CELLS:
        print(
            "*** FOUND '%s' with '%d' occurrences" % (std_cell_, STD_CELLS[std_cell_])
        )
    else:
        print(
            "NOT FOUND '%s' with '%d' occurrences" % (std_cell_, STD_CELLS[std_cell_])
        )

# see if exists without driving strength
print("***** CELL BASENAME *****")
for std_cell_ in STD_CELLS_BASENAME:
    if std_cell_ in OTHER_STD_CELLS_BASENAME:
        print(
            "*** FOUND '%s' with '%d' occurrences"
            % (std_cell_, STD_CELLS_BASENAME[std_cell_])
        )
    else:
        print(
            "NOT FOUND '%s' with '%d' occurrences"
            % (std_cell_, STD_CELLS_BASENAME[std_cell_])
        )


# see if exists without driving strength
print("***** CELL BASENAME [threshold: 500 cells] *****")
for std_cell_ in STD_CELLS_BASENAME:
    if STD_CELLS_BASENAME[std_cell_] > 500:
        if std_cell_ in OTHER_STD_CELLS_BASENAME:
            print(
                "*** FOUND '%s' with '%d' occurrences"
                % (std_cell_, STD_CELLS_BASENAME[std_cell_])
            )
        else:
            print(
                "NOT FOUND '%s' with '%d' occurrences"
                % (std_cell_, STD_CELLS_BASENAME[std_cell_])
            )
