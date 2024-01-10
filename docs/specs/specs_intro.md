Introduction

{==

This is work in progress!

==}

The **Design Specifications** section is to be used to hold the design specifications of the MOSAIX chip.

This section is to be used as reference during the chip design. It will allow the designers, stakeholders and users to discuss the design specifications of the chip. In summary, if it is on the main documentation branch, it is the current design specification. This means this is the perfect forum to challenge, discuss and modify within reason the design specifications of the chip.

This is to not be confused with system requirements.

A list of the subchapters description is below. The description is not extensive and should be used as guideline. It follows a flat index in order to facilitate finding the relevant blocks.

- The [Architecture](../specs_arch) chapter holds the physical dimensions of the MOASIX, including the wafer placement in ER2. It also includes the basic block diagram of the MOSAIX and its basic concepts.
- The [Interfaces](../specs_interfaces) chapter describes the chip interfaces: electrical, geographical, ..
- The [Left endcap](../specs_lec) chapter holds the specifications for the left endcap. However, it doesn't cover specific block details, such as the differential IOs, padring, serializer or lpGBTtx.
- The [GWT-PSI](../specs_gwt_psi) chapter describes the standalone 10.24 Gb/s GWT-PSI serializer block
- The [lpGBTtx](../specs_lpgbttx) chapter describes the lpGBTtx block.
- The [Right endcap](../specs_rec) chapter describes the right endcap design specifications.
- The [Repeated Sensor Unit](../specs_rsu) chapter describes the Repeated Sensor Unit (RSU) design specification.
- The [Tile](../specs_tile) chapter describes the tile design specification.
- The [Powering scheme](../specs_powering_scheme) chapter describes the powering scheme. This includes power domain, power pads, isolations, etc.
- The [Periphery](../specs_periphery) chapter describes the periphery.
- The [Hit Data Readout](../specs_hit_data_readout) chapter describes the readout scheme, from the pixel matrix to the tile's 160 Mb/s serializer.
- The Matrices chapter is divided in several subchapters:
    * The [Pixel Matrix](../specs_pixel_matrix)
    * The [Double Column](../specs_double_column)
    * The [Pixel](../specs_pixel)
- The [Unit Bias](../specs_unit_bias) chapter describes tile's unit bias.
- The [On-chip communication](../specs_sbb) chapter describes the on-chip communication over the stitched backbone.
- The [Slow Control](../slow_control) chapter describes the slow control. This includes the Chip Control and Power Management slow control.
- The [Implementation](../specs_implementation) chapter describes the implementation rules, constraints, techniques and conventions to be followed in the design.
- The [Radiation hardness](../specs_radhard) chapter describes the expected  radiation level and the radiation hardness the chip should cope with.
- The [Testability](../specs_testability) chapter describes the added testability. For example, testout mux or reference for the unit bias at the tile level.
- The [Functional verification](../specs_functional_verification) chapter describes the verification plan.
