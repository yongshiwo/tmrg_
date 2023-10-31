#!/usr/bin/env python3
"""Pin placement script for periphery trials.
Data comes from $MOSAIX_GIT_ROOT/scripts/mosaix_floorplan_dimensions.py"""

import sys

# pylint: disable=invalid-name, consider-using-f-string, unspecified-encoding, line-too-long

# Files name
if len(sys.argv) != 2:
    PIN_PLACEMENT_FILENAME = "pin_placement.tcl"
else:
    PIN_PLACEMENT_FILENAME = sys.argv[1]

ANALOGCOL_W = 13.9
DCOL_W = 45.6
NR_OF_DCOL_INT = 78
DCOL_PIN_SPACING = 1.1125
ROW_ADDR_BITWIDTH = 10


def get_pins(start_dcol=0, dcol_index=0):
    """returns string to write to file"""

    pin_spacing = DCOL_PIN_SPACING

    return_str = ""
    idxpin = 0
    return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
        "perip_frame_o[" + str(dcol_index) + "]", start_dcol + pin_spacing * idxpin
    )
    idxpin += 1

    return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
        "perip_pix_rst_o[" + str(dcol_index) + "]", start_dcol + pin_spacing * idxpin
    )
    idxpin += 1

    return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
        "perip_clr_int_o[" + str(dcol_index) + "]", start_dcol + pin_spacing * idxpin
    )
    idxpin += 1

    return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
        "perip_clr_ro_o[" + str(dcol_index) + "]", start_dcol + pin_spacing * idxpin
    )
    idxpin += 1

    return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
        "perip_pulse_cmd_o[" + str(dcol_index) + "]", start_dcol + pin_spacing * idxpin
    )
    idxpin += 1

    return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
        "perip_hit_valid_i[" + str(dcol_index) + "]", start_dcol + pin_spacing * idxpin
    )
    idxpin += 1

    for dcol_index_n in range(
        (dcol_index) * ROW_ADDR_BITWIDTH, (dcol_index + 1) * ROW_ADDR_BITWIDTH
    ):
        return_str += "\nedit_pin -snap mgrid -layer M2 -side top -fixed_pin true -pin {:s} -assign {:.2f} 0.0".format(
            "perip_hit_row_addr_i[" + str(dcol_index_n) + "]",
            start_dcol + pin_spacing * idxpin,
        )
        idxpin += 1
    return return_str


pins_str = ""
for dcol_index_ in range(NR_OF_DCOL_INT):
    pins_str += get_pins(
        start_dcol=DCOL_W * dcol_index_ + ANALOGCOL_W, dcol_index=dcol_index_
    )

with open(
    PIN_PLACEMENT_FILENAME, "w"
) as outfile_:  # Use file to refer to the file object
    outfile_.write("# Automatically generated. Do not edit.")
    outfile_.write(pins_str)
    outfile_.write("\n")
