""" Inject stimuli into pixel matrix  """
import random
import os
from string import Template

# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string, R0801

# Files location
MOSAIX_ROOT = os.getenv("MOSAIX_GIT_ROOT")
VRF_ROOT = MOSAIX_ROOT + "/mosaix/vrf/verilog/"
VERIFICATION_ROOT = (
    MOSAIX_ROOT + "/mosaix/verification/periphery_no_sc/vrf/physics_data_test/"
)

STIMULI_FILE = VRF_ROOT + "physics_data_test_no_sc.stimuli"
PIXEL_HITS_FILE = VERIFICATION_ROOT + "pixel_hits.txt"


NR_REGIONS = 3  # This value is only used to calculate the average of hits in a region, as the sensitive area will be different depending on the number of regions
NR_DOUBLE_COLUMNS = 26  # Number of columns per region
INTEGRATION_PERIOD = 10  # Integration period in us
NR_ROWS = 427
ADDR_BIT_WIDTH = 10

NR_FRAMES = 50  # Depends on text file generated


STIMULI_INJECT_FORCE_HIT = Template(
    """force    `PIX_INJ_PATH_${left_right}(${row}, ${dcol}) = 1;
"""
)

STIMULI_INJECT_RELEASE_HIT = Template(
    """release  `PIX_INJ_PATH_${left_right}(${row}, ${dcol});
"""
)


STIMULI_READ_HIT = Template(
    """
@(posedge clk_i);
//if (pe_valid_hit != ${dcol_check}) begin $$display("%h", pixel_matrix.pe_valid_hit_o); $$error("wrong 'pe_valid_hit'"); $$finish; end
//if (pe_pixel_addr != ${paddr_check}) begin $$display("%h", pixel_matrix.pe_pixel_addr_o); $$error("wrong 'pe_pixel_addr'"); $$finish; end
@(negedge clk_i);
"""
)


STIMULI_CLK_POSEDGE = """
`ifdef TMR
  @(posedge physics_data_test_no_sc.dut.frame_pulseA);
`else
  @(posedge physics_data_test_no_sc.dut.frame_pulse);
`endif
"""

STIMULI_CLK_NEGEDGE = """
`ifdef TMR
  @(negedge physics_data_test_no_sc.dut.frame_pulseA);
`else
  @(negedge physics_data_test_no_sc.dut.frame_pulse);
`endif

"""

STIMULI_CHECK_EMPTY_MATRIX = """
if (any_pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b0,9'd0}) $error("wrong 'pe_pixel_addr'");
"""

nr_of_hits = [0, 0, 0]

with open(STIMULI_FILE, "w") as outfile_:
    outfile_.write("// Automatically generated. Edit at your own risk.\n")

    line_count = 0

    with open(
        (PIXEL_HITS_FILE),
        "r",
    ) as a:

        for line_r in a:

            if (line_count % (NR_REGIONS + 1)) == 0:

                hits = {}
                for j in range(NR_REGIONS):

                    for _ in range(nr_of_hits[j]):
                        hit_written = 0
                        while hit_written == 0:
                            dcol = random.randrange(
                                ((j * NR_DOUBLE_COLUMNS)), ((j + 1) * NR_DOUBLE_COLUMNS)
                            )
                            row = random.randrange(0, NR_ROWS)
                            left_right, left_right_bin = random.choice(
                                [["LEFT", 0], ["RIGHT", 1]]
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

                # ###################################
                # Write stimuli
                # ###################################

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

                line_r = line_r.rstrip()
                int_line = int(line_r)
            else:
                line_r = line_r.rstrip()
                int_line = int(line_r)
                nr_of_hits[(line_count % (NR_REGIONS + 1)) - 1] = int_line

            line_count = line_count + 1

        # Adding hits for the last period
        hits = {}
        for j in range(NR_REGIONS):
            for _ in range(nr_of_hits[j]):
                hit_written = 0
                while hit_written == 0:
                    dcol = random.randrange(
                        ((j * NR_DOUBLE_COLUMNS)), ((j + 1) * NR_DOUBLE_COLUMNS)
                    )
                    row = random.randrange(0, NR_ROWS)
                    left_right, left_right_bin = random.choice(
                        [["LEFT", 0], ["RIGHT", 1]]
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

        # ###################################
        # Write stimuli
        # ###################################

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

        line_r = line_r.rstrip()
        int_line = int(line_r)
