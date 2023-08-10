#!/usr/bin/env python3
"""Generate stimuli for pixel matrix model sanity test"""

from string import Template
import random

# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string

DEST_FILE = "../vrf/verilog/sanity_test.stimuli"

NR_DOUBLE_COLUMNS = 32
NR_ROWS = 512
ADDR_BIT_WIDTH = 10

NR_FRAMES = 50
MIN_NR_HITS = 0
MAX_NR_HITS = int(NR_DOUBLE_COLUMNS * NR_ROWS * 0.13)


STIMULI_INJECT_FORCE_HIT = Template(
    """force   dut.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit = 1;
"""
)

STIMULI_INJECT_RELEASE_HIT = Template(
    """release dut.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit;
"""
)


STIMULI_PULSE_FRAME = """
@(posedge clk); pe_frame_pulse = ~0;
@(posedge clk); pe_frame_pulse = 0;
"""

STIMULI_READ_HIT = Template(
    """
@(posedge clk);
if (pe_valid_hit != ${dcol_check}) begin $$display("%h", dut.pe_valid_hit_o); $$error("wrong 'pe_valid_hit'"); $$finish; end
if (pe_pixel_addr != ${paddr_check}) begin $$display("%h", dut.pe_pixel_addr_o); $$error("wrong 'pe_pixel_addr'"); $$finish; end
pe_pixel_reset = 1 << ${dcol};
@(negedge clk); pe_pixel_reset = 0;
"""
)

STIMULI_CLK_CYCLE = """
@(posedge clk);
"""

STIMULI_CHECK_EMPTY_MATRIX = """
@(posedge clk);
if (pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b0,9'd0}) $error("wrong 'pe_pixel_addr'");
"""

STIMULI_TEMPLATE = Template(
    """
// start of disc_out
@(posedge clk);
force sanity_test.dut.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit = 1;

// end of disc_out
@(posedge clk);
release sanity_test.dut.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit;

// frame
@(posedge clk);
pe_frame_pulse = ~0;
@(posedge clk);
pe_frame_pulse = 0;

// read the hit
@(posedge clk);
if (pe_valid_hit != 1 << ${dcol}) $$error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b${left_right_bin},9'd${row}} << AddrBitWidth*${dcol}) $$error("wrong 'pe_pixel_addr'");
pe_pixel_reset = 1 << ${dcol};

@(negedge clk);
pe_pixel_reset = 0;

// recheck it was cleared
@(posedge clk);
if (pe_valid_hit != 0) $$error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b0,9'd0}) $$error("wrong 'pe_pixel_addr'");

repeat(2) @(posedge clk);
"""
)

with open(DEST_FILE, "w") as outfile_:
    outfile_.write("// Automatically generated. Edit at your own risk.\n")

    for _ in range(NR_FRAMES):
        # define hits
        multi_hit = random.choice([True, False])
        if multi_hit:
            nr_of_hits = random.randrange(start=MIN_NR_HITS, stop=MAX_NR_HITS)
        else:
            nr_of_hits = 1
        print("-------")
        print("nr_of_hits", nr_of_hits)

        hits = {}
        for _ in range(nr_of_hits):
            dcol = random.randrange(0, NR_DOUBLE_COLUMNS)
            row = random.randrange(0, NR_ROWS)
            left_right, left_right_bin = random.choice([["left", 0], ["right", 1]])

            # print(dcol, left_right_bin, row)
            if dcol not in hits:
                hits[dcol] = {}
            if row not in hits[dcol]:
                hits[dcol][row] = {}
            if left_right_bin not in hits[dcol][row]:
                hits[dcol][row][left_right_bin] = []
            if left_right not in hits[dcol][row][left_right_bin]:
                hits[dcol][row][left_right_bin].append(left_right)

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
        outfile_.write(STIMULI_CHECK_EMPTY_MATRIX)

        outfile_.write(STIMULI_CLK_CYCLE)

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
        outfile_.write(STIMULI_CLK_CYCLE)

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
        # pulse frame
        outfile_.write(STIMULI_PULSE_FRAME)
        pprint(paddr_check)
        # read all hits
        for dcol, row_lrb_lr in hits.items():
            for row, lrb_lr in row_lrb_lr.items():
                for lrb, lr in lrb_lr.items():

                    paddr_checky = 0x0
                    for dcoly in range(NR_DOUBLE_COLUMNS):
                        try:
                            print(dcoly, paddr_check[dcoly][0])
                            paddr_checky = (
                                paddr_checky
                                | paddr_check[dcoly][0] << (ADDR_BIT_WIDTH) * dcoly
                            )
                        except (KeyError, IndexError):
                            paddr_checky = (
                                paddr_checky | 0x0 << (ADDR_BIT_WIDTH) * dcoly
                            )

                    outfile_.write(
                        STIMULI_READ_HIT.substitute(
                            {
                                "dcol": dcol,
                                "dcol_check": str(NR_DOUBLE_COLUMNS)
                                + "'h{:02x}".format(dcol_check),
                                "paddr_check": str(NR_DOUBLE_COLUMNS * ADDR_BIT_WIDTH)
                                + "'h{:02x}".format(paddr_checky),
                            }
                        )
                    )
                    try:
                        paddr_check[dcol].pop(0)
                    except (KeyError, IndexError):
                        pass

            dcol_check = dcol_check & ~(1 << dcol)

        # check that it is empty
        outfile_.write(STIMULI_CHECK_EMPTY_MATRIX)
