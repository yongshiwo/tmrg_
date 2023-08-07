#!/usr/bin/env python3
"""Generate stimuli for pixel matrix model physics data test"""

from string import Template
import random

# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string

DEST_FILE = "../vrf/verilog/tru_with_pixel_model_physics_data_test.stimuli"

MODE_OF_OPERATION = (
    0  # Chose between mode of operation 0 = "Frame_crop" or 1 = "Frame_drop"
)

NR_REGIONS = 3  # This value is only used to calculate the average of hits in a region, as the sensitive area will be different depending on the number of regions
NR_DOUBLE_COLUMNS = 26  # Number of columns per region
TRIAL = 0
INTEGRATION_PERIOD = 10  # Integration period in us
NR_ROWS = 427
ADDR_BIT_WIDTH = 10

NR_FRAMES = 50  # Depends on text file generated


STIMULI_INJECT_FORCE_HIT = Template(
    """force    tru_with_pixel_model_physics_data_test.pixel_matrix.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit = 1;
"""
)

STIMULI_INJECT_RELEASE_HIT = Template(
    """release  tru_with_pixel_model_physics_data_test.pixel_matrix.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit;
"""
)


STIMULI_CLK_POSEDGE = """
`ifdef TMR
  @(posedge tru_with_pixel_model_physics_data_test.dut.frame_pulseA);
`else
  @(posedge tru_with_pixel_model_physics_data_test.dut.frame_pulse);
`endif
"""

STIMULI_CLK_NEGEDGE = """
`ifdef TMR
  @(negedge tru_with_pixel_model_physics_data_test.dut.frame_pulseA);
`else
  @(negedge tru_with_pixel_model_physics_data_test.dut.frame_pulse);
`endif

"""

STIMULI_CHECK_EMPTY_MATRIX = """
if (any_pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b0,9'd0}) $error("wrong 'pe_pixel_addr'");
"""

nr_of_hits = [0, 0, 0]

with open(DEST_FILE, "w") as outfile_:
    outfile_.write("// Automatically generated. Edit at your own risk.\n")

    line_count = 0

    with open(
        (
            "../../pixel_matrix/physics_data/"
            + str(NR_FRAMES)
            + "_frames/"
            + str(NR_REGIONS)
            + "_regions/"
            + str(INTEGRATION_PERIOD)
            + "_integration_time/trial_"
            + str(TRIAL)
            + ".txt"
        ),
        "r",
    ) as a:

        for line in a:

            if (line_count % (NR_REGIONS + 1)) == 0:

                hits = {}
                for j in range(NR_REGIONS):
                    print(
                        "Region trailer of region "
                        + str(j)
                        + " end after sending "
                        + str(nr_of_hits[j])
                        + " hits"
                    )
                    for _ in range(nr_of_hits[j]):
                        hit_written = 0
                        while hit_written == 0:
                            dcol = random.randrange(
                                ((j * NR_DOUBLE_COLUMNS)), ((j + 1) * NR_DOUBLE_COLUMNS)
                            )
                            row = random.randrange(0, NR_ROWS)
                            left_right, left_right_bin = random.choice(
                                [["left", 0], ["right", 1]]
                            )
                            if dcol not in hits:
                                hits[dcol] = {}
                            if row not in hits[dcol]:
                                hits[dcol][row] = {}
                            if left_right_bin not in hits[dcol][row]:
                                hits[dcol][row][left_right_bin] = []
                            if left_right not in hits[dcol][row][left_right_bin]:
                                hits[dcol][row][left_right_bin].append(left_right)
                                hit_written = 1

                # Sort the hits dictionary
                hits = dict(sorted(hits.items()))  # sort dcol
                for key in hits:
                    hits[key] = dict(sorted(hits[key].items()))  # sort row
                for key in hits:
                    for key_ in hits[key]:
                        hits[key][key_] = dict(
                            sorted(hits[key][key_].items())
                        )  # sort sort left, right

                # Print hits for debug, delete later
                from pprint import pprint

                pprint(hits)

                # ###################################
                # Write stimuli
                # ###################################

                # check that it is empty
                # if MODE_OF_OPERATION == 0:
                #    outfile_.write(STIMULI_CHECK_EMPTY_MATRIX)

                outfile_.write(STIMULI_CLK_POSEDGE)

                dcol_check = 0x0
                paddr_check = {}

                # inject all hits, force
                for dcol, row_lrb_lr in hits.items():
                    for row, lrb_lr in row_lrb_lr.items():
                        for lrb, lr in lrb_lr.items():

                            outfile_.write(
                                STIMULI_INJECT_FORCE_HIT.substitute(
                                    {
                                        "dcol": dcol,
                                        "row": row,
                                        "left_right": str(lr[0]),
                                    }
                                )
                            )
                            paddr = lrb << (ADDR_BIT_WIDTH - 1) | row
                            try:
                                paddr_check[dcol].append(paddr)
                            except KeyError:
                                paddr_check[dcol] = [paddr]

                    dcol_check = dcol_check | 1 << dcol

                # clk cyckle
                outfile_.write(STIMULI_CLK_NEGEDGE)

                # inject all hits, release
                for dcol, row_lrb_lr in hits.items():
                    for row, lrb_lr in row_lrb_lr.items():
                        for lrb, lr in lrb_lr.items():

                            outfile_.write(
                                STIMULI_INJECT_RELEASE_HIT.substitute(
                                    {
                                        "dcol": dcol,
                                        "row": row,
                                        "left_right": str(lr[0]),
                                    }
                                )
                            )

                line = line.rstrip()
                int_line = int(line)
                # print("Pileup of " + str(int_line) + " collisions in this frame")
            else:
                line = line.rstrip()
                int_line = int(line)
                nr_of_hits[(line_count % (NR_REGIONS + 1)) - 1] = int_line

            line_count = line_count + 1
