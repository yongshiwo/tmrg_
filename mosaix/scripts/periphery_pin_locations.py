#!/usr/bin/env python3
"""Pin placement script for periphery trials"""

import sys
import math

# pylint: disable=invalid-name, consider-using-f-string, unspecified-encoding, line-too-long

# Files name
if len(sys.argv) != 2:
    PIN_PLACEMENT_FILENAME = "pin_placement.tcl"
else:
    PIN_PLACEMENT_FILENAME = sys.argv[1]

HIER_TYPE = "BASELINE"
# General dimensions
RSU_W = 21666.0
RSU_H = 19564.0
CHIPRINGEDGE_TO_CORE = 73
DIODE_OPENING = 5
PIXEL_W = 22.8  # 20231022 ; z-width is 22.8um
PIXEL_H = 20.8  # 20231022 ; z-width is 22.8um
SBB_W = 54  # includes 20 isolation each side
TILE_W = (RSU_W - 2 * SBB_W) / 6  # tile_w does not include sbb
TILE_H = RSU_H / 2
POWER_STRIPE_W = 20  # 20231022 from Szymon
BIAS_LINES_WIDTH = 6  # 20231022 from Simone; M4/0.3/0.3 bias lines. on each endcap we need BIAS_LINES_WIDTH/2
BIASING_H = 50  # 20231002; ; latest number from Simone


# if HIER_TYPE == "BASELINE":
#    PERIPHERY_H =
#    PADS_H = 374

PERIPHERY_H = 617  # pad+periphery
PADS_H = 0  # 20231002 ; from MOSS:387; could be easily shrunk to 387-25=362; this includes chipring distance

# Widths
DCOL_W = 2 * PIXEL_W
ANALOGCOL_W = PIXEL_W / 2 + DIODE_OPENING / 2
HALF_DIGGCOL_W = PIXEL_W - ANALOGCOL_W
DDIGCOL_W = 2 * HALF_DIGGCOL_W
NR_OF_DCOL_DEC = (TILE_W - POWER_STRIPE_W - 2 * (BIAS_LINES_WIDTH / 2)) / (DCOL_W)
NR_OF_DCOL_INT = math.floor(NR_OF_DCOL_DEC)
MATRIX_SENSITIVE_W = NR_OF_DCOL_INT * DCOL_W
MATRIX_W = MATRIX_SENSITIVE_W + 2 * (
    BIAS_LINES_WIDTH / 2
)  # bias lines are part of matrix
PERIPHERY_W = MATRIX_W + POWER_STRIPE_W
SPACE_FOR_ISOLATIONS_W = (
    TILE_W - PERIPHERY_W
)  # not exacly sure where these isolations will be, but this is its space

# Height
TILE_H_PERIPHERALS = BIASING_H + PERIPHERY_H + PADS_H
NR_OF_ROWS_DEC = (
    TILE_H - TILE_H_PERIPHERALS - CHIPRINGEDGE_TO_CORE
) / PIXEL_H  # only 1 CHIPRINGEDGE_TO_CORE as PADS already has the other
NR_OF_ROWS_INT = math.floor(NR_OF_ROWS_DEC)
SPACE_FOR_ISOLATIONS_H = (
    NR_OF_ROWS_DEC - NR_OF_ROWS_INT
) * PIXEL_H  # not exacly sure where these isolations will be, but this is its space
MATRIX_SENSITIVE_H = NR_OF_ROWS_INT * PIXEL_H
MATRIX_H = NR_OF_ROWS_INT * PIXEL_H  # + ISOLATION?

ROW_ADDR_BITWIDTH = 1 + 9  # 20231003; fixed to max 512 rows
NR_OF_PINS_PER_DCOL = 16  # 20231003; fixed by architecture
# NR_OF_PINS_PER_DCOL_CONFIG # 20231003; missing config pins over the digital double column + ubias !
DCOL_PIN_SPACING = DDIGCOL_W / NR_OF_PINS_PER_DCOL

# Areas & sensitivity calculations
AREA_RSU = RSU_W * RSU_H
AREA_TILE = TILE_W * TILE_H
AREA_SENSITIVE_MATRIX = (
    MATRIX_SENSITIVE_W * MATRIX_SENSITIVE_H + MATRIX_SENSITIVE_H * POWER_STRIPE_W
)

SENSITIVE_TILE_PERC = 100 * AREA_SENSITIVE_MATRIX / AREA_TILE
SENSITIVE_RSU_PERC = 100 * (12 * AREA_SENSITIVE_MATRIX) / AREA_RSU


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

    out_str_list = [
        "# AUTOMATICALLY GENERATED.",
        f"\n# RSU_W                               : '{RSU_W}'",
        f"\n# RSU_H                               : '{RSU_H}'",
        f"\n# DIODE_OPENING                       : '{DIODE_OPENING}'",
        f"\n# PIXEL_H                             : '{PIXEL_H}'",
        f"\n# PIXEL_W                             : '{PIXEL_W}'",
        f"\n# SBB_W                               : '{SBB_W}'",
        f"\n# TILE_W                              : '{TILE_W}'",
        f"\n# TILE_H                              : '{TILE_H}'",
        f"\n# MATRIX_W                            : '{MATRIX_W}'",
        f"\n# MATRIX_H                            : '{MATRIX_H}'",
        f"\n# POWER_STRIPE_W                      : '{POWER_STRIPE_W}'",
        f"\n# BIAS_LINES_WIDTH                    : '{BIAS_LINES_WIDTH}'",
        f"\n# BIASING_H                           : '{BIASING_H}'",
        f"\n# PADS_H                              : '{PADS_H}'",
        f"\n# PERIPHERY_W                         : '{PERIPHERY_W}'",
        f"\n# PERIPHERY_H                         : '{PERIPHERY_H}'",
        f"\n# DCOL_W                              : '{DCOL_W}'",
        f"\n# ANALOGCOL_W                         : '{ANALOGCOL_W}'",
        f"\n# DDIGCOL_W                           : '{DDIGCOL_W}'",
        f"\n# NR_OF_DCOL_DEC                      : '{NR_OF_DCOL_DEC}'",
        f"\n# NR_OF_DCOL_INT                      : '{NR_OF_DCOL_INT}'",
        f"\n# NR_OF_ROWS_DEC                      : '{NR_OF_ROWS_DEC}'",
        f"\n# NR_OF_ROWS_INT                      : '{NR_OF_ROWS_INT}'",
        f"\n# DCOL_PIN_SPACING                    : '{DCOL_PIN_SPACING}'",
        f"\n# SPACE_FOR_ISOLATIONS_W              : '{SPACE_FOR_ISOLATIONS_W}'",
        f"\n# SPACE_FOR_ISOLATIONS_H              : '{SPACE_FOR_ISOLATIONS_H}'",
        f"\n# AREA_TILE                           : '{AREA_TILE}'",
        f"\n# AREA_RSU                            : '{AREA_RSU}'",
        f"\n# AREA_SENSITIVE_MATRIX               : '{AREA_SENSITIVE_MATRIX}'",
        f"\n# SENSITIVE_TILE_PERC                 : '{SENSITIVE_TILE_PERC}'",
        f"\n# SENSITIVE_RSU_PERC                  : '{SENSITIVE_RSU_PERC}'",
    ]
    for line_ in out_str_list:
        outfile_.write(line_)

    outfile_.write(pins_str)
