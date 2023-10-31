# Specifications introduction

{==

work in progress !

==}

The **Specifications section** is to be used to hold the specifications of the MOSAIX chip.

This section is to be used as reference during the chip design. It will allow the designers, stakeholders and users to discuss the specifications of the chip. In summary, if it is on the main documentation branch, it is the current specification. This means this is the perfect forum to challenge, discuss and modify within reason the specifications of the chip.

The `navigation` of the Specifications section follows a similar structure of the existent on CERNBox.

A list of the subchapter description is below. The description is not extensive and should be used as guideline. It is follow as flat index in order to facilitate finding the block.

- The [Architecture](../specs_arch) chapter holds the physical dimensions of the MOASIX, including the wafer placement in ER2. It also includes the basic block diagram of the MOSAIX and its basic concepts.
- The [Interfaces](../specs_interfaces) chapter describes the chip interfaces: electrical, geographical, ..
- The [Left endcap](../specs_lec) chapter holds the specifications for the left endcap. However, it doesn't cover specific block details, such as the differential IOs, padring, serializer or lpGBT-tx.
- The [GWT-PSI](../specs_interfaces) chapter describes the standalone 10.24 Gb/s GWT-PSI serializer block
- The [lpGBT-tx](../specs_lpgbttx) chapter ...
- The [Right endcap](../specs_rec) chapter ...
- The [Repeated Sensor Unit](../specs_rsu) chapter ...
- The [Tile](../specs_tile) chapter ...
- The [Powering scheme](../specs_powering_scheme) chapter ...
- The [Periphery](../specs_periphery) chapter ...
- The [Hit Data Readout](../specs_hit_data_readout) chapter ...
- The Matrices chapter is divided in several subchapters:
    * The [Pixel Matrix](../specs_pixel_matrix)
    * The [Double Column](../specs_double_column)
    * The [Pixel](../specs_pixel)
- The [Unit Bias](../specs_unit_bias)
- The [On-chip communication](../specs_sbb)
- The [Slow Control](../slow_control)
- The [Design-for-manufacturing](../specs_dfm)
- The [Radiation hardness](../specs_radhard)
- The [Testability](../specs_testability)
- The [Functional verification](../specs_functional_verification)
