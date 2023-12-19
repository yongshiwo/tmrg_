#!/usr/bin/env python3
"""RSU floorplanning"""

# pylint: disable=line-too-long, unspecified-encoding

# Rendering
NR_DIGITS = 4

# General dimensions
RSU_W = 21666.0
RSU_H = 19564.0
DIODE_OPENING = 5
PIXEL_W = 22.8  # 20231022 ; z-width is 22.8um
PIXEL_H = 20.8  # 20231022 ; z-width is 20.8um
POWER_SWITCHES_W = 20  # 20231022 from Szymon
SBB_W = 60  # 20231127 ; from TDR
BIASING_H = 60  # 20231127 ; from TDR
PADS_H = 364  # 20231128 from MOSAIX_pads/aux_tile_pads_2pads ; includes isolations
PADS_W = 310  # 20231128 from MOSAIX_pads/aux_tile_pads_2pads ; includes isolations; 2 landing pads
BIAS_LINES_WIDTH = 3  # 20231218 from Simone; M4/0.3/0.3 bias lines. on each endcap we need BIAS_LINES_WIDTH/2,

# Periphery
PERIPHERY_TOP_H = 100  # 20231127 attempting 100um T-shape periphery
PERIPHERY_TOP_W = 0  # 20231127 attempting 100um T-shape periphery
PERIPHERY_BOT_H = PADS_H  # 20231127 attempting 100um T-shape periphery
PERIPHERY_BOT_W = 0  # 20231127 attempting 100um T-shape periphery
PERIPHERY_H = PERIPHERY_TOP_H + PERIPHERY_BOT_H

# Tile
TILE_W = (RSU_W - 2 * SBB_W) / 6  # tile does not include sbb
TILE_H = RSU_H / 2

# Biasing
BIASING_W = TILE_W - POWER_SWITCHES_W  # 20231218 Simone requests as wide as possible

# Pixel Matrix
# After topical of https://indico.cern.ch/event/1356644 some dimensions were fixed, hence the update of this script
# For previous versions of this file, check file history on gitlab
DCOL_W = 2 * PIXEL_W  # double column width
ANALOGCOL_W = PIXEL_W / 2 + DIODE_OPENING / 2  # analog column width
HALF_DIGGCOL_W = PIXEL_W - ANALOGCOL_W  # half digital column width
DDIGCOL_W = 2 * HALF_DIGGCOL_W  # double digital column width
NR_OF_DCOL_INT = 78  # fixed on https://indico.cern.ch/event/1356644
MATRIX_SENSITIVE_W = NR_OF_DCOL_INT * DCOL_W
PIXEL_MATRIX_BLOCK_W = (
    MATRIX_SENSITIVE_W + 2 * BIAS_LINES_WIDTH / 2
)  # dimension of pixel_matrix OA layout

NR_OF_ROWS_INT = 444  # fixed on https://indico.cern.ch/event/1356644
MATRIX_SENSITIVE_H = NR_OF_ROWS_INT * PIXEL_H
PIXEL_MATRIX_BLOCK_H = MATRIX_SENSITIVE_H  # dimension of pixel_matrix OA layout

# stitched backbone
SBB_H = TILE_H - PERIPHERY_H

# stitched backbone
POWER_SWITCHES_H = TILE_H - PERIPHERY_H

# periphery
PERIPHERY_TOP_W = PIXEL_MATRIX_BLOCK_W
PERIPHERY_BOT_W = (
    PIXEL_MATRIX_BLOCK_W - 2 * PADS_W
)  # 20231127 attempting 100um T-shape periphery

# Areas & sensitivity calculations
AREA_RSU = RSU_W * RSU_H
AREA_SENSITIVE_MATRIX = MATRIX_SENSITIVE_W * (
    MATRIX_SENSITIVE_H + POWER_SWITCHES_W
)  # the area underneath the matrix can be made sensitive
SENSITIVE_RSU_PERC = 100 * (12 * AREA_SENSITIVE_MATRIX) / AREA_RSU

# Isolation blocks ; 20231219
ISO_UBIAS_MATRIX_H = 5  # isolation between unit bias and matrix
ISO_UBIAS_MATRIX_W = PIXEL_MATRIX_BLOCK_W  # isolation between unit bias and matrix
ISO_MATRIX_PERIPHERY_H = 5  # isolation between and matrix and periphery
ISO_MATRIX_PERIPHERY_W = (
    PIXEL_MATRIX_BLOCK_W  # isolation between and matrix and periphery
)

# Left over space
LEFTOVER_SPACE_PER_TILE_H = TILE_H - (
    PERIPHERY_H
    + PIXEL_MATRIX_BLOCK_H
    + BIASING_H
    + ISO_UBIAS_MATRIX_H
    + ISO_MATRIX_PERIPHERY_H
)
LEFTOVER_SPACE_PER_TILE_W = TILE_W - (PIXEL_MATRIX_BLOCK_W + POWER_SWITCHES_W)

LEFTOVER_SPACE_PER_RSU_H = RSU_H - (
    2 * PERIPHERY_H
    + 2 * PIXEL_MATRIX_BLOCK_H
    + 2 * BIASING_H
    + 2 * ISO_UBIAS_MATRIX_H
    + 2 * ISO_MATRIX_PERIPHERY_H
)
LEFTOVER_SPACE_PER_RSU_W = RSU_W - (
    6 * PIXEL_MATRIX_BLOCK_W + 6 * POWER_SWITCHES_W + 2 * SBB_W
)

# Block correction, accounting with leftover spacing
SBB_W_CORR = (
    SBB_W + LEFTOVER_SPACE_PER_RSU_W / 2
)  # allocate remainder of spacing to the ssb; this includes necessary isolations

PERIPHERY_TOP_H_CORR = PERIPHERY_TOP_H + LEFTOVER_SPACE_PER_RSU_H / 2
PERIPHERY_H_CORR = PERIPHERY_TOP_H_CORR + PERIPHERY_BOT_H


out_str = [
    "MOSAIX floorplan dimensions",
    f"\n# RSU_W                               : '{round(RSU_W,NR_DIGITS)}'",
    f"\n# RSU_H                               : '{round(RSU_H,NR_DIGITS)}'",
    f"\n# PIXEL_H                             : '{round(PIXEL_H,NR_DIGITS)}'",
    f"\n# PIXEL_W                             : '{round(PIXEL_W,NR_DIGITS)}'",
    f"\n# DIODE_OPENING                       : '{round(DIODE_OPENING,NR_DIGITS)}'",
    f"\n# SBB_H                               : '{round(SBB_H,NR_DIGITS)}'",
    f"\n# SBB_W                               : '{round(SBB_W,NR_DIGITS)}'",
    f"\n# TILE_W                              : '{round(TILE_W,NR_DIGITS)}'",
    f"\n# TILE_H                              : '{round(TILE_H,NR_DIGITS)}'",
    f"\n# PIXEL_MATRIX_BLOCK_W                : '{round(PIXEL_MATRIX_BLOCK_W,NR_DIGITS)}'",
    f"\n# PIXEL_MATRIX_BLOCK_H                : '{round(PIXEL_MATRIX_BLOCK_H,NR_DIGITS)}'",
    f"\n# MATRIX_SENSITIVE_W                  : '{round(MATRIX_SENSITIVE_W,NR_DIGITS)}'",
    f"\n# MATRIX_SENSITIVE_H                  : '{round(MATRIX_SENSITIVE_H,NR_DIGITS)}'",
    f"\n# POWER_SWITCHES_W                    : '{round(POWER_SWITCHES_W,NR_DIGITS)}'",
    f"\n# POWER_SWITCHES_H                    : '{round(POWER_SWITCHES_H,NR_DIGITS)}'",
    f"\n# BIAS_LINES_WIDTH                    : '{round(BIAS_LINES_WIDTH,NR_DIGITS)}'",
    f"\n# BIASING_W                           : '{round(BIASING_W,NR_DIGITS)}'",
    f"\n# BIASING_H                           : '{round(BIASING_H,NR_DIGITS)}'",
    f"\n# PADS_W                              : '{round(PADS_W,NR_DIGITS)}'",
    f"\n# PADS_H                              : '{round(PADS_H,NR_DIGITS)}'",
    f"\n# PERIPHERY_TOP_H                     : '{round(PERIPHERY_TOP_H,NR_DIGITS)}'",
    f"\n# PERIPHERY_TOP_W                     : '{round(PERIPHERY_TOP_W,NR_DIGITS)}'",
    f"\n# PERIPHERY_BOT_H                     : '{round(PERIPHERY_BOT_H,NR_DIGITS)}'",
    f"\n# PERIPHERY_BOT_W                     : '{round(PERIPHERY_BOT_W,NR_DIGITS)}'",
    f"\n# PERIPHERY_H                         : '{round(PERIPHERY_H,NR_DIGITS)}'",
    f"\n# DCOL_W                              : '{round(DCOL_W,NR_DIGITS)}'",
    f"\n# ANALOGCOL_W                         : '{round(ANALOGCOL_W,NR_DIGITS)}'",
    f"\n# DDIGCOL_W                           : '{round(DDIGCOL_W,NR_DIGITS)}'",
    f"\n# NR_OF_DCOL_INT                      : '{round(NR_OF_DCOL_INT,NR_DIGITS)}'",
    f"\n# NR_OF_ROWS_INT                      : '{round(NR_OF_ROWS_INT,NR_DIGITS)}'",
    f"\n# AREA_RSU                            : '{round(AREA_RSU,NR_DIGITS)}'",
    f"\n# AREA_SENSITIVE_MATRIX               : '{round(AREA_SENSITIVE_MATRIX,NR_DIGITS)}'",
    f"\n# SENSITIVE_RSU_PERC                  : '{round(SENSITIVE_RSU_PERC,NR_DIGITS)}'",
    f"\n# ISO_UBIAS_MATRIX_H                  : '{round(ISO_UBIAS_MATRIX_H,NR_DIGITS)}'",
    f"\n# ISO_UBIAS_MATRIX_W                  : '{round(ISO_UBIAS_MATRIX_W,NR_DIGITS)}'",
    f"\n# ISO_MATRIX_PERIPHERY_H              : '{round(ISO_MATRIX_PERIPHERY_H,NR_DIGITS)}'",
    f"\n# ISO_MATRIX_PERIPHERY_W              : '{round(ISO_MATRIX_PERIPHERY_W,NR_DIGITS)}'",
    f"\n# LEFTOVER_SPACE_PER_TILE_H           : '{round(LEFTOVER_SPACE_PER_TILE_H,NR_DIGITS)}'",
    f"\n# LEFTOVER_SPACE_PER_TILE_W           : '{round(LEFTOVER_SPACE_PER_TILE_W,NR_DIGITS)}'",
    f"\n# LEFTOVER_SPACE_PER_RSU_H            : '{round(LEFTOVER_SPACE_PER_RSU_H,NR_DIGITS)}'",
    f"\n# LEFTOVER_SPACE_PER_RSU_W            : '{round(LEFTOVER_SPACE_PER_RSU_W,NR_DIGITS)}'",
    "\n==========================================",
    f"\n# SBB_W_CORR                          : '{round(SBB_W_CORR,NR_DIGITS)}'",
    f"\n# PERIPHERY_TOP_H_CORR                : '{round(PERIPHERY_TOP_H_CORR,NR_DIGITS)}'",
    f"\n# PERIPHERY_H_CORR                    : '{round(PERIPHERY_H_CORR,NR_DIGITS)}'",
]


with open(
    "mosaix_floorplan_dimensions.rpt", "w"
) as outfile_:  # Use file to refer to the file object
    for line_ in out_str:
        outfile_.write(line_)
    outfile_.write("\n")
