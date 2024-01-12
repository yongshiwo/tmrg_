""" Inject stimuli into pixel matrix  """
import random
from string import Template
import sys

# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string, R0801

# Files names
if len(sys.argv) < 1:
    PIXEL_HITS_FILE = "pixel_hits.txt"
    STIMULI_FILE = "physics_data_test.stimuli"
else:
    PIXEL_HITS_FILE = sys.argv[1]
    STIMULI_FILE = sys.argv[2]

MAKE_PLOTS = True

NR_REGIONS = 4  # Number of regions
TOTAL_NR_DOUBLE_COLUMNS = (
    78  # 20240109 from https://mosaixdoc.docs.cern.ch/master/specs/specs_pixel_matrix/
)
NR_DOUBLE_COLUMNS_PER_RRUS = [
    19,
    19,
    19,
    21,
]  # Number of columns per region, 20240109 from https://mosaixdoc.docs.cern.ch/master/specs/specs_pixel_matrix/
INTEGRATION_PERIOD = 10  # Integration period in us
NR_ROWS = (
    444  # 20240109 from https://mosaixdoc.docs.cern.ch/master/specs/specs_pixel_matrix/
)
ADDR_BIT_WIDTH = 10

STIMULI_NUM_PIXEL_HIT = Template(
    """tb_tile_rx_inst.num_pixel_hits[${region}].push_back(${hits});
"""
)

STIMULI_INJECT_FORCE_HIT = Template(
    """force    `PIX_INJ_PATH_${left_right}(${row}, ${dcol}) = 1;
"""
)

STIMULI_INJECT_RELEASE_HIT = Template(
    """force    `PIX_INJ_PATH_${left_right}(${row}, ${dcol}) = 0;
"""
)

STIMULI_FRAME_PULSE_POSEDGE = """`FRAME_PULSE_POSEDGE
"""

STIMULI_FRAME_PULSE_NEGEDGE = """`FRAME_PULSE_NEGEDGE
"""

# Hits vector
pixel_hits = [
    # "pileup" : [],
    # "r_hits" : [], #[r0, r1, r2, ..., rn]
]

# Read pixel hits file
with open(PIXEL_HITS_FILE) as f_read:
    all_pixel_hits_raw = f_read.read().splitlines()

# Process pixel hit data
it_all_pixel_hits_raw = enumerate(all_pixel_hits_raw)
for idx, hits_raw in it_all_pixel_hits_raw:
    pileup_ = hits_raw
    nr_hits_ = []
    for _ in range(NR_REGIONS):
        _, hits_raw_ = next(it_all_pixel_hits_raw)
        nr_hits_.append(hits_raw_)
    pixel_hits.append({"pileup": pileup_, "r_hits": nr_hits_})

# Write stimuli to file
with open(STIMULI_FILE, "w") as outfile_:
    outfile_.write("// Automatically generated. Edit at your own risk.\n")

    # Write initial input all 0 to align with receiver
    for region in range(NR_REGIONS):
        outfile_.write(
            STIMULI_NUM_PIXEL_HIT.substitute(
                {
                    "region": region,
                    "hits": 0,
                }
            )
        )

    for intg_counter, pixel_hit in enumerate(pixel_hits):
        hits = {}
        outfile_.write(
            "// integration id %d pile-up: %s\n" % (intg_counter, pixel_hit["pileup"])
        )
        for region, r_hits in enumerate(pixel_hit["r_hits"]):
            for _ in range(int(r_hits)):
                dcol = random.randrange(
                    sum(NR_DOUBLE_COLUMNS_PER_RRUS[0:region]),
                    sum(NR_DOUBLE_COLUMNS_PER_RRUS[0 : region + 1]),
                )
                row = random.randrange(0, NR_ROWS)
                left_right, left_right_bin = random.choice([["LEFT", 0], ["RIGHT", 1]])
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

        # ###################################
        # Write stimuli
        # ###################################

        # frame pulse neg edge
        outfile_.write(STIMULI_FRAME_PULSE_NEGEDGE)

        # write data for checker
        for region, r_hits in enumerate(pixel_hit["r_hits"]):
            outfile_.write(
                STIMULI_NUM_PIXEL_HIT.substitute(
                    {
                        "region": region,
                        "hits": r_hits,
                    }
                )
            )

        # force hit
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

        # frame pulse pos edge
        outfile_.write(STIMULI_FRAME_PULSE_POSEDGE)

        # release hits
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

if MAKE_PLOTS:
    # check that we can plot
    try:
        import matplotlib.pyplot as plt
    except ModuleNotFoundError:
        print("No 'matplotlib.pyplot' found.")
        sys.exit()

    r_pixel_hit_dic = {}
    for region_nr_ in range(NR_REGIONS):
        r_pixel_hit_dic[region_nr_] = [0]

    for r_pixel_hit in pixel_hits:
        for region_nr_ in range(NR_REGIONS):
            r_pixel_hit_dic[region_nr_].append(
                r_pixel_hit_dic[region_nr_][-1] + int(r_pixel_hit["r_hits"][region_nr_])
            )

    for region_nr_ in range(NR_REGIONS):
        plt.plot(
            r_pixel_hit_dic[region_nr_],
            label="region"
            + str(region_nr_)
            + " total:"
            + str(r_pixel_hit_dic[region_nr_][-1]),
        )

    plt.legend()
    plt.xlabel("Integration window")
    plt.ylabel("Accumulative hits")
    plt.savefig(PIXEL_HITS_FILE + ".png")
