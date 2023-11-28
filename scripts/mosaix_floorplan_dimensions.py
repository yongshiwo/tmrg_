#!/usr/bin/env python3
"""RSU floorplanning"""

import math

# pylint: disable=line-too-long, unspecified-encoding

# General dimensions
RSU_W = 21666.0
RSU_H = 19564.0
DIODE_OPENING = 5
PIXEL_W = 22.8  # 20231022 ; z-width is 22.8um
PIXEL_H = 20.8  # 20231022 ; z-width is 22.8um
POWER_SWITCHES_W = 20  # 20231022 from Szymon
SBB_W = 60  # 20231127 ; from TDR
BIASING_H = 60  # 20231127 ; from TDR
PADS_H = 364  # 20231128 from MOSAIX_pads/aux_tile_pads_2pads ; includes isolations
PADS_W = 310  # 20231128 from MOSAIX_pads/aux_tile_pads_2pads ; includes isolations; 2 landing pads
BIAS_LINES_WIDTH = 6  # 20231022 from Simone; M4/0.3/0.3 bias lines. on each endcap we need BIAS_LINES_WIDTH/2

PERIPHERY_TOP_H = 100  # 20231127 attempting 100um T-shape periphery
PERIPHERY_TOP_W = 0  # 20231127 attempting 100um T-shape periphery
PERIPHERY_BOT_H = PADS_H  # 20231127 attempting 100um T-shape periphery
PERIPHERY_BOT_W = 0  # 20231127 attempting 100um T-shape periphery
PERIPHERY_H = PERIPHERY_TOP_H + PERIPHERY_BOT_H

TILE_W = (RSU_W - 2 * SBB_W) / 6  # tile does not include sbb
TILE_H = RSU_H / 2

# Biasing
BIASING_W = TILE_W - POWER_SWITCHES_W

# Pixel Matrix
DCOL_W = 2 * PIXEL_W  # double column width
ANALOGCOL_W = PIXEL_W / 2 + DIODE_OPENING / 2  # analog column width
HALF_DIGGCOL_W = PIXEL_W - ANALOGCOL_W  # half digital column width
DDIGCOL_W = 2 * HALF_DIGGCOL_W  # double digital column width
PIXEL_MATRIX_BLOCK_W = (
    TILE_W - POWER_SWITCHES_W
)  # pixel matrix block width; must include isolations
NR_OF_DCOL_DEC = (PIXEL_MATRIX_BLOCK_W - 2 * (BIAS_LINES_WIDTH / 2)) / (DCOL_W)
NR_OF_DCOL_INT = math.floor(NR_OF_DCOL_DEC)
MATRIX_SENSITIVE_W = NR_OF_DCOL_INT * DCOL_W
MATRIX_SPACE_FOR_ISOLATIONS_W = PIXEL_MATRIX_BLOCK_W - MATRIX_SENSITIVE_W

PIXEL_MATRIX_BLOCK_H = TILE_H - (BIASING_H + PERIPHERY_H)
NR_OF_ROWS_DEC = PIXEL_MATRIX_BLOCK_H / PIXEL_H
NR_OF_ROWS_INT = math.floor(NR_OF_ROWS_DEC)
MATRIX_SENSITIVE_H = NR_OF_ROWS_INT * PIXEL_H
MATRIX_SPACE_FOR_ISOLATIONS_H = PIXEL_MATRIX_BLOCK_H - MATRIX_SENSITIVE_H

ROW_ADDR_BITWIDTH = 1 + 9  # 20231003; fixed to max 512 rows
NR_OF_PINS_PER_DCOL = 16  # 20231003; fixed by architecture
# NR_OF_PINS_PER_DCOL_CONFIG # 20231003; missing config pins over the digital double column + ubias !
DCOL_PIN_SPACING = DDIGCOL_W / NR_OF_PINS_PER_DCOL

# stitched bacbone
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
AREA_TILE = TILE_W * TILE_H
AREA_SENSITIVE_MATRIX = (
    MATRIX_SENSITIVE_W
    * MATRIX_SENSITIVE_H
    # + MATRIX_SENSITIVE_H * POWER_SWITCHES_W # the area underneath the matrix can be made sensitive
)

SENSITIVE_TILE_PERC = 100 * AREA_SENSITIVE_MATRIX / AREA_TILE
SENSITIVE_RSU_PERC = 100 * (12 * AREA_SENSITIVE_MATRIX) / AREA_RSU

out_str = [
    "MOSAIX floorplan dimensions",
    f"\n# RSU_W                               : '{RSU_W}'",
    f"\n# RSU_H                               : '{RSU_H}'",
    f"\n# DIODE_OPENING                       : '{DIODE_OPENING}'",
    f"\n# PIXEL_H                             : '{PIXEL_H}'",
    f"\n# PIXEL_W                             : '{PIXEL_W}'",
    f"\n# SBB_H                               : '{SBB_H}'",
    f"\n# SBB_W                               : '{SBB_W}'",
    f"\n# TILE_W                              : '{TILE_W}'",
    f"\n# TILE_H                              : '{TILE_H}'",
    f"\n# PIXEL_MATRIX_BLOCK_W                : '{PIXEL_MATRIX_BLOCK_W}'",
    f"\n# PIXEL_MATRIX_BLOCK_H                : '{PIXEL_MATRIX_BLOCK_H}'",
    f"\n# MATRIX_SENSITIVE_W                  : '{MATRIX_SENSITIVE_W}'",
    f"\n# MATRIX_SENSITIVE_H                  : '{MATRIX_SENSITIVE_H}'",
    f"\n# MATRIX_SPACE_FOR_ISOLATIONS_W       : '{MATRIX_SPACE_FOR_ISOLATIONS_W}'",
    f"\n# MATRIX_SPACE_FOR_ISOLATIONS_H       : '{MATRIX_SPACE_FOR_ISOLATIONS_H}'",
    f"\n# POWER_SWITCHES_W                    : '{POWER_SWITCHES_W}'",
    f"\n# POWER_SWITCHES_H                    : '{POWER_SWITCHES_H}'",
    f"\n# BIAS_LINES_WIDTH                    : '{BIAS_LINES_WIDTH}'",
    f"\n# BIASING_W                           : '{BIASING_W}'",
    f"\n# BIASING_H                           : '{BIASING_H}'",
    f"\n# PADS_W                              : '{PADS_W}'",
    f"\n# PADS_H                              : '{PADS_H}'",
    f"\n# PERIPHERY_TOP_H                     : '{PERIPHERY_TOP_H}'",
    f"\n# PERIPHERY_TOP_W                     : '{PERIPHERY_TOP_W}'",
    f"\n# PERIPHERY_BOT_H                     : '{PERIPHERY_BOT_H}'",
    f"\n# PERIPHERY_BOT_W                     : '{PERIPHERY_BOT_W}'",
    f"\n# PERIPHERY_H                         : '{PERIPHERY_H}'",
    f"\n# DCOL_W                              : '{DCOL_W}'",
    f"\n# ANALOGCOL_W                         : '{ANALOGCOL_W}'",
    f"\n# DDIGCOL_W                           : '{DDIGCOL_W}'",
    f"\n# NR_OF_DCOL_DEC                      : '{NR_OF_DCOL_DEC}'",
    f"\n# NR_OF_DCOL_INT                      : '{NR_OF_DCOL_INT}'",
    f"\n# NR_OF_ROWS_DEC                      : '{NR_OF_ROWS_DEC}'",
    f"\n# NR_OF_ROWS_INT                      : '{NR_OF_ROWS_INT}'",
    f"\n# DCOL_PIN_SPACING                    : '{DCOL_PIN_SPACING}'",
    f"\n# ROW_ADDR_BITWIDTH                   : '{ROW_ADDR_BITWIDTH}'",
    f"\n# AREA_TILE                           : '{AREA_TILE}'",
    f"\n# AREA_RSU                            : '{AREA_RSU}'",
    f"\n# AREA_SENSITIVE_MATRIX               : '{AREA_SENSITIVE_MATRIX}'",
    f"\n# SENSITIVE_TILE_PERC                 : '{SENSITIVE_TILE_PERC}'",
    f"\n# SENSITIVE_RSU_PERC                  : '{SENSITIVE_RSU_PERC}'",
]


with open(
    "mosaix_floorplan_dimensions.rpt", "w"
) as outfile_:  # Use file to refer to the file object
    for line_ in out_str:
        outfile_.write(line_)
    outfile_.write("\n")
