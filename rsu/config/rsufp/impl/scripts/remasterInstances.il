/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
 *  www.cern.ch/mosaix                                                         *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *                                                                             *
 *  History:                                                                   *
 *  2024/01/15 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

load("../scripts/CCSchangeCells.il")

cv = dbOpenCellViewByType("rsufp" "rsufp" "layout" "maskLayout" "a")
dbSave(cv "rsufp" "rsufp" "layout_rinst")
dbClose(cv)

CCSchangeCells("pixel_matrix_wrapper" "pixel_matrix"
  ?oldLib "rsufp" ?oldView "layout_abstract"
  ?newLib "MOSAIX_pixel_matrix_test" ?newView "layout"
  ?cv dbOpenCellViewByType("rsufp" "rsufp" "layout_rinst" "maskLayout" "a")
)

CCSchangeCells("unit_bias_wrapper" "MOSAIX_biasing"
  ?oldLib "rsufp" ?oldView "layout_abstract"
  ?newLib "MOSAIX_biasing" ?newView "layout"
  ?cv dbOpenCellViewByType("rsufp" "rsufp" "layout_rinst" "maskLayout" "a")
)

CCSchangeCells("mosaix_matrix_per_iso" "mosaix_matrix_per_iso"
  ?oldLib "rsufp" ?oldView "layout_abstract"
  ?newLib "MOSAIX_isolations" ?newView "layout"
  ?cv dbOpenCellViewByType("rsufp" "rsufp" "layout_rinst" "maskLayout" "a")
)

CCSchangeCells("mosaix_ubias_matrix_iso" "mosaix_ubias_matrix_iso"
  ?oldLib "rsufp" ?oldView "layout_abstract"
  ?newLib "MOSAIX_isolations" ?newView "layout"
  ?cv dbOpenCellViewByType("rsufp" "rsufp" "layout_rinst" "maskLayout" "a")
)

CCSchangeCells("sbb_buffer_wrapper" "stiched_backbone"
  ?oldLib "rsufp" ?oldView "layout_abstract"
  ?newLib "stitched_backbone" ?newView "layout"
  ?cv dbOpenCellViewByType("rsufp" "rsufp" "layout_rinst" "maskLayout" "a")
)
