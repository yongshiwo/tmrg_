# Left endcap data routing scheme

Piotr Dorosz

## Motivation
Data routing scheme needs to be chosen for the following reasons:
- Ensure redundancy of data paths inside LEC in case any of the off-chip links gets broken during operation/mounting the ITS3 layer
- Gurantee maximum data rate in LEC (160 Mb/s x 144 + encoding)

Main highlights of the design:
- 144 tiles in MOSAIX
- 144 on-chip links between tiles and LEC (144 data inputs in LEC)
- 160 Mb/s data rate through on-chip links
- Data is

LEC has two main functions to perform:
- Provide all control signals to RSUs, including clock and reset
- Collect data coming from RSUs and send it off-chip

## Concept 1 - Automatic data routing
![](figures/lec_automatic_data_router.png)

### Specifications:

- **data_router** operates in parallel for each **frame_storage** to ensure maximum data rate
- **data_router** is responsible for keeping track of which **hi speed channel** is busy to propagate data frame to an available link. **hi_speed_link** does not know where the data comes froma slow control architecture.
- Data frame cannot be splitted between **hi_speed_channels**. Only full frame is sent to a given output link.

### Open questions:

- Is **data_router** aware of the tile protocol or is it controlled by flags to know when the packet ends?
- How the data from 1 **frame storage** is propagated to **hi speed channels**?
  - What is the fanout of routing? Is this configurable?
  - What are the trade-off of this routing?
- How can we reduce risk of buffer overflows? Stripping mode, etc?
- How to deal with buffer overflows?
- If we rely on protocol, how do we deal with protocol errors?
- How to we deal with massive events (black tiles, black RSUs, black segments) - black == 100% pixels fired

## Concept 2 - Static data routing
![](figures/lec_static_data_router.png)

### Specifications:
- **data_router** is a mux that is configured through slow control
