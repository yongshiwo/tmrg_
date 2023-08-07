#!/usr/bin/env python3
"""Pin placement script for TRU trials"""

# pylint: disable=invalid-name, consider-using-f-string, unspecified-encoding

# Dimensions are um
START_X = 20
NR_OF_PINS_PER_PE = 15
NR_OF_RRU = 3
NR_OF_PE_PER_RRU = 26
NR_OF_PE_PER_MATRIX = NR_OF_RRU * NR_OF_PE_PER_RRU
POWER_TILE_WIDTH = (10833 - 126) / 3
TOTAL_NR_PINS = NR_OF_PINS_PER_PE * NR_OF_PE_PER_MATRIX
PIN_SPACING = (POWER_TILE_WIDTH - 2 * START_X) / TOTAL_NR_PINS
PIN_WIDTH = 2


for tmr, outfile_filenames in [
    [False, "../config/tru/impl/config/pin_placement.tcl"],
    [True, "../config/tru/tmr-impl/config/pin_placement.tcl"],
]:
    with open(
        outfile_filenames, "w"
    ) as outfile_:  # Use file to refer to the file object
        outfile_.write("# Automatically generated.\n")
        outfile_.write("# START_X : %f\n" % START_X)
        outfile_.write("# POWER_TILE_WIDTH : %f\n" % POWER_TILE_WIDTH)
        outfile_.write("# TOTAL_NR_PINS : %d\n" % TOTAL_NR_PINS)
        outfile_.write("# PIN_SPACING : %f\n" % PIN_SPACING)
        outfile_.write("# PIN_WIDTH : %f\n" % PIN_WIDTH)
        outfile_.write("# NR_OF_PINS_PER_PE   : %d\n" % NR_OF_PINS_PER_PE)
        outfile_.write("# NR_OF_RRU           : %d\n" % NR_OF_RRU)
        outfile_.write("# NR_OF_PE_PER_RRU    : %d\n" % NR_OF_PE_PER_RRU)
        outfile_.write("# NR_OF_PE_PER_MATRIX : %d\n" % NR_OF_PE_PER_MATRIX)

        idxpin = 0
        for idx in range(NR_OF_PE_PER_MATRIX):
            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "pe_frame_pulse_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "pe_pixel_reset_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "pe_clear_intg_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "pe_clear_ro_o[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            outfile_.write(
                "\nedit_pin -snap mgrid \
                -layer M2 -side top -fixed_pin true -pin {:s} \
                -assign {:.2f} 0.0".format(
                    "pe_valid_hit_i[" + str(idx) + "]", START_X + PIN_SPACING * idxpin
                )
            )
            idxpin += 1

            for idxn in range((idx) * 10, (idx + 1) * 10):
                outfile_.write(
                    "\nedit_pin -snap mgrid \
                    -layer M2 -side top -fixed_pin true -pin {:s} \
                    -assign {:.2f} 0.0".format(
                        "pe_pixel_addr_i[" + str(idxn) + "]",
                        START_X + PIN_SPACING * idxpin,
                    )
                )
                idxpin += 1
