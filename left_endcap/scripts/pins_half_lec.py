#!/usr/bin/env python3
"""Pin placement script for half_lec"""

import os

# pylint: disable=line-too-long
# pylint: disable=unspecified-encoding

FILE_NAME = "../half_lec/config/half_lec/impl/config/half_lec_pin_placement.tcl"
LAYER_NAME = "M2"

PAD_HEIGHT = 60
GAP_HEIGHT = 110
FL_MARGIN = 14
FL_HEIGHT = 2500
FL_WIDTH = 1800
GWT_PSI_HEIGTH = 500

REF_PIN_RIGHT = 2420.00
PIN_PITCH_RIGHT = 33.00
REF_PIN_LEFT = (
    FL_HEIGHT - FL_MARGIN - (GWT_PSI_HEIGTH / 2 - PAD_HEIGHT / 2 - GAP_HEIGHT / 2)
)
PIN_PITCH_LEFT = 810.00
REF_PIN_BOTTOM = 100.00
PIN_PITCH_BOTTOM = 200.00

PIN_FIX_TYPE = "-fixed_pin true"

bottom_pin_list = [
    "top1_bottom0_i",
    "clk40fsm_i",
    "clk40_i",
    "clk80_i",
    "clk160_i",
    "clk320_i",
    "rst_i",
    "pm_clk_i",
    "pm_wr_i",
    "pm_rd_o",
    "sc_clk_i",
    "sc_wr_i",
    "sc_rd_o",
]

with open(FILE_NAME, "w") as file:
    file.write(f"# This file has been automatically generated{os.linesep}")

    for i in range(0, 3):
        position_p = REF_PIN_LEFT - i * PIN_PITCH_LEFT
        position_n = REF_PIN_LEFT - i * PIN_PITCH_LEFT - GAP_HEIGHT - PAD_HEIGHT
        file.write(
            f"edit_pin -snap mgrid -layer {LAYER_NAME} -side left {PIN_FIX_TYPE} -pin data_o[{i}] -assign 0.00 {position_p}{os.linesep}"
        )
        file.write(
            f"edit_pin -snap mgrid -layer {LAYER_NAME} -side left {PIN_FIX_TYPE} -pin data_o_n[{i}] -assign 0.00 {position_n}{os.linesep}"
        )

    for i in range(0, 13):
        position = REF_PIN_BOTTOM + i * PIN_PITCH_BOTTOM
        file.write(
            f"edit_pin -snap mgrid -layer {LAYER_NAME} -side bottom {PIN_FIX_TYPE} -pin {bottom_pin_list[i]} -assign {position} 0.00 {os.linesep}"
        )

    for i in range(0, 72):
        position = REF_PIN_RIGHT - i * PIN_PITCH_RIGHT
        file.write(
            f"edit_pin -snap mgrid -layer {LAYER_NAME} -side right {PIN_FIX_TYPE} -pin data_i[{i}] -assign 1800.00 {position} {os.linesep}"
        )
