#!/usr/bin/env python3
"""Generate stimuli for pixel matrix model physics data test"""

from string import Template
import random

# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string

DEST_FILE = "../vrf/verilog/physics_data_test.stimuli"

MODE_OF_OPERATION = (
    0  # Chose between mode of operation 0 = "Frame_crop" or 1 = "Frame_drop"
)

NR_DOUBLE_COLUMNS = 32  # Number of columns per region
NR_REGIONS = 3  # This value is only used to calculate the average of hits in a region, as the sensitive area will be different depending on the number of regions
TRIAL = 0
INTEGRATION_PERIOD = 10  # Integration period in us
NR_ROWS = 512
ADDR_BIT_WIDTH = 10

NR_FRAMES = 50  # Depends on text file generated


STIMULI_INJECT_FORCE_HIT = Template(
    """force   dut.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit = 1;
"""
)

STIMULI_INJECT_RELEASE_HIT = Template(
    """release dut.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit;
"""
)


STIMULI_PULSE_FRAME = """
// frame
if (pe_valid_hit != 0) begin
  @(posedge clk); pe_frame_pulse = ~0;
  @(posedge clk); pe_frame_pulse = 0;

end else begin
  @(posedge clk); pe_clear_intg = ~0;
  @(posedge clk); pe_clear_intg = 0;
end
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

FORK_MODE_OF_OPERATION_CROP = """
@(posedge clk); pe_frame_pulse = ~0;
@(posedge clk); pe_frame_pulse = 0;

fork
begin
"""

FORK_MODE_OF_OPERATION_DROP = """

if (pe_valid_hit == 0) begin
  @(posedge clk); pe_frame_pulse = ~0;
  @(posedge clk); pe_frame_pulse = 0;
fork
begin
"""

JOIN_MODE_OF_OPERATION_CROP = """
end
join_none;
@(posedge frame_clk);
disable fork;
pe_pixel_reset = 0;

pe_clear_ro = ~0;
@(posedge clk);
pe_clear_ro = 0;

"""

JOIN_MODE_OF_OPERATION_DROP = """
end
join_none;

end else begin
  @(posedge clk); pe_clear_intg = ~0;
  @(posedge clk); pe_clear_intg = 0;
end

@(posedge frame_clk);




"""

STIMULI_CLK_CYCLE = """
@(posedge clk);
"""

STIMULI_CHECK_EMPTY_MATRIX = """
if (pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b0,9'd0}) $error("wrong 'pe_pixel_addr'");
"""

with open(DEST_FILE, "w") as outfile_:
    outfile_.write("// Automatically generated. Edit at your own risk.\n")

    line_count = 0

    with open(
        (
            "../physics_data/"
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
                line = line.rstrip()
                int_line = int(line)
                print("Pileup of " + str(int_line) + " collisions in this frame")
            elif (line_count % (NR_REGIONS)) == 0:
                line = line.rstrip()
                int_line = int(line)

                nr_of_hits = int_line
                print("Number of hits in 1 region of: " + str(int_line))

                hits = {}
                for _ in range(nr_of_hits):
                    dcol = random.randrange(0, NR_DOUBLE_COLUMNS)
                    row = random.randrange(0, NR_ROWS)
                    left_right, left_right_bin = random.choice(
                        [["left", 0], ["right", 1]]
                    )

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
                if MODE_OF_OPERATION == 0:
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
                if MODE_OF_OPERATION == 0:
                    outfile_.write(FORK_MODE_OF_OPERATION_CROP)
                elif MODE_OF_OPERATION == 1:
                    outfile_.write(FORK_MODE_OF_OPERATION_DROP)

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
                                        | paddr_check[dcoly][0]
                                        << (ADDR_BIT_WIDTH) * dcoly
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
                                        "paddr_check": str(
                                            NR_DOUBLE_COLUMNS * ADDR_BIT_WIDTH
                                        )
                                        + "'h{:02x}".format(paddr_checky),
                                    }
                                )
                            )
                            try:
                                paddr_check[dcol].pop(0)
                            except (KeyError, IndexError):
                                pass

                    dcol_check = dcol_check & ~(1 << dcol)

                # join frame period and read
                if MODE_OF_OPERATION == 0:
                    outfile_.write(JOIN_MODE_OF_OPERATION_CROP)
                elif MODE_OF_OPERATION == 1:
                    outfile_.write(JOIN_MODE_OF_OPERATION_DROP)

                # check that it is empty
                if MODE_OF_OPERATION == 0:
                    outfile_.write(STIMULI_CHECK_EMPTY_MATRIX)

            line_count = line_count + 1
