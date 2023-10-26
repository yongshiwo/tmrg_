# Left endcap data routing scheme

Piotr Dorosz

## Motivation
Data routing scheme needs to be chosen for the following reasons:
- Ensure redundancy of data paths inside LEC in case any of the off-chip links gets broken during operation/mounting the ITS3 layer
- Gurantee maximum data rate in LEC (160 Mb/s x 144 + encoding)

## Design guidelines
- 144 x 160 Mb/s = 23.04 Gb/s of input data rate
- 24 x 4 bit @ 40 MHz = 3.84 Gb/s per group (data aggregator)
- lpGBT encoder has 96 bits of data space in FEC12 (5.12 Gb/s mode) -> 96 bit / 4bit (input from 1 channel) = 24 channels
- lpGBT encoder has 112 bits of data space in FEC5 (5.12 Gb/s mode) -> 112 bit / 4bit (input from 1 channel) = 28 channels
  - This means that in FEC5 mode we can encode and send data from 28 channels instead of only 24 channels
- We have 8 available serializers:
  - 5.12 Gb/s mode: 8 x 5.12 Gb/s = 40.96 Gb/s available data bandwith
  - 10.24 Gb/s mode: 8 x 10.24 Gb/s = 81.92 Gb/s available data bandwith
  - To send all data off-chip without splitting the groups we need 6 links (5.12 Gb mode) or 3 links (10.24 Gb mode)
  - Therefore we have redundancy of 2 or 5 links (depending on the mode) that can be turned off (if not needed) or rerouted (if any of the links gets damaged)

## Concept 1 - Static data routing
![](figures/lec_static_data_router.png)

### Specifications:
- **data_router** is a mux that is configured through slow control

## Concept 2 - Automatic data routing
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
