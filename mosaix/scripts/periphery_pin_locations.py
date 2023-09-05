#!/usr/bin/env python3
"""Pin placement script for periphery trials"""

# pylint: disable=invalid-name, consider-using-f-string, unspecified-encoding

# Dimensions are um
START_X = 0
POWER_TILE_WIDTH = (10833 - 22.6 * 10) / 3 - 10
PIN_WIDTH = 2

NR_OF_ROWS = 427
NR_OF_COLS = 156
NR_OF_DCOL = int(NR_OF_COLS / 2)

NR_OF_PINS_PER_DCOL = 16
TOTAL_NR_PINS = NR_OF_PINS_PER_DCOL * NR_OF_DCOL

PIN_SPACING = (POWER_TILE_WIDTH - 2 * START_X) / TOTAL_NR_PINS

for tmr, outfile_filenames in [
    [False, "../config/peripheryFloorplan/impl/config/pin_placement.tcl"],
    [True, "../config/peripheryFloorplan/tmr-impl/config/pin_placement.tcl"],
]:
    with open(
        outfile_filenames, "w"
    ) as outfile_:  # Use file to refer to the file object
        outfile_.write("# Automatically generated.\n")
        outfile_.write("# START_X : %f\n" % START_X)
        outfile_.write("# POWER_TILE_WIDTH : %f\n" % POWER_TILE_WIDTH)
        outfile_.write("# PIN_WIDTH : %f\n" % PIN_WIDTH)
        outfile_.write("# NR_OF_ROWS : %f\n" % NR_OF_ROWS)
        outfile_.write("# NR_OF_COLS : %f\n" % NR_OF_COLS)
        outfile_.write("# NR_OF_DCOL : %f\n" % NR_OF_DCOL)

        outfile_.write("# NR_OF_PINS_PER_DCOL : %f\n" % NR_OF_PINS_PER_DCOL)
        outfile_.write("# PIN_SPACING : %f\n" % PIN_SPACING)

        outfile_.write("# TOTAL_NR_PINS : %d\n" % TOTAL_NR_PINS)

        idxpin = 0
        for idx in range(NR_OF_DCOL):
            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "perip_frame_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "perip_pix_rst_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "perip_clr_int_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "perip_clr_ro_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "perip_pulse_cmd_o[" + str(idx) + "]",
                    START_X + PIN_SPACING * idxpin,
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "perip_hit_valid_i[" + str(idx) + "]",
                    START_X + PIN_SPACING * idxpin,
                )
            )
            idxpin += 1

            for idxn in range((idx) * 10, (idx + 1) * 10):
                outfile_.write(
                    "\nedit_pin -snap mgrid \
                    -layer M2 -side top -fixed_pin true -pin {:s} \
                    -assign {:.2f} 0.0".format(
                        "perip_hit_row_addr_i[" + str(idxn) + "]",
                        START_X + PIN_SPACING * idxpin,
                    )
                )
                idxpin += 1
