# Left endcap data routing scheme
- Ola Slettevoll Groettvik
- Pedro Leitao
- Piotr Dorosz

## Motivation

### Reasons for having a data routing scheme:
  - Ensure redundancy of data paths inside LEC in case of a failure/malfunction of the off-chip uplink:
    - We assume that the entire VTRX+ can be damaged (4 uplinks) and cannot be replaced
  - The maximum possible bandwidth in the LEC should be ensured (160 Mb/s x 144 + encoding). This means a possibility to cope with ”black events” (triggering all pixels in the chip):
    - 100% of black event readout before any uplink goes down
    - In the eventuality of losing links, and the LEC output data bandwidth being less than the input data bandwidth, the entire tile can still be read by decreasing the tile's readout speed
  - Testing mode available:
    - Reading using only one uplink
    - This requires that data pushing can be paused on a tile level
    - Data flow is managed by slow control

## Design guidelines

### LEC data rates
#### Input:
  - Normal operation: 144 x 160 Mb/s = 23.04 Gb/s
  - Failure operation: in case of failure of more than 2 uplinks (5.12 Gb/s serializer mode) or more than 5 uplinks (10.24 Gb/s serializer mode):
    - 144 x 80 Mb/s = 11.52 Gb/s
    - 144 x 40 Mb/s = 5.76 Gb/s
#### Output:
  - 8 serializers available
  - 5.12 Gb/s serializer mode: 8 x 5.12 Gb/s = 40.96 Gb/s
  - 10.24 Gb/s serializer mode: 8 x 10.24 Gb/s = 81.92 Gb/s

### Data aggregator data rates
#### Input:
  - Normal operation:
    - 160 Mb/s input data rate: 24 x 160 Mb/s = 3.84 Gb/s
  - Failure operation:
    - 80 Mb/s input data rate: 24 x 80 Mb/s = 1.92 Gb/s
    - 40 Mb/s input data rate: 24 x 40 Mb/s = 0.96 Gb/s
#### Output:
  - Normal operation:
    - 4 bits @40MHz from each link need to be processed
    - **24 x 4 bits @40MHz** = 3.84 Gb/s
  - Failure operation (80 Mb/s input data rate):
    - 2 bits @40MHz from each link are redundant
    - **24 x 2 bits @ 40MHz** need to be processed
  - Failure operation (40 Mb/s input data rate):
    - 3 bits from each link are redundant
    - **24 x 1 bit @ 40MHz** need to be processed

### Off-chip links redundancy:
  - In normal operation to send all data off-chip without splitting the **24 x 4 bits @40MHz** data groups we need:
    - 6 uplinks (5.12 Gb mode)
    - 3 uplinks (10.24 Gb mode)
  - Therefore we have redundancy of 2 or 5 uplinks (depending on the mode) that can be turned off (if not needed) or rerouted (if any of the links gets damaged)

## Data routing scheme
![](figures/lec_static_data_router.png)

### Specifications

**Data router** is a set of switches that are configured through slow control

What can be configured by switches:

  - Bits read from the output of data aggregator based on the on-chip data rate:
    - 160 Mb/s: **24 x 4 bits @40MHz**
    - 80 Mb/s: **24 x 2 bits @40MHz**
    - 40 Mb/s: **24 x 1 bit @40MHz**
    - The bits are combined to form a **24 x 4 bits @40MHz** data group (in case of lower data rates)
  - Serializer mode:
    - 5.12 Gb/s
    - 10.24 Gb/s: two **24 x 4 bits @40MHz** data groups are combined into **48 x 4 bits @40MHz** data group
  - Assigning data groups to available Hi Speed channels

### RTL description
![](figures/lec_data_router_rtl_diagram.png)

## FEC5 vs FEC12

### Measurements
![](figures/lec_fec_compare.png)

  - Blue curve is a FEC counter (FEC/Bits)
  - Green curve is BER (Error/Bits)
  - The FEC coding gain is calculated by comparing the first occurrence of errors with FEC.

### On-chip links per lpGBT encoder
lpGBT encoder has data space available dependent on speed mode and chosen FEC mode.
Each input link sends 4/2/1 bits @ 40 MHz.

#### One lpGBT encoder can handle data from the following number of links (5Gb/s mode):
  - FEC12:
    - 96 bit / 4 bit = 24 links (160 Mb/s input data rate)
    - 96 bit / 2 bit = 48 links (80 Mb/s input data rate)
    - 96 bit / 1 bit = 96 links (40 Mb/s input data rate)
  - FEC5:
    - 112 bit / 4 bit = 28 links (160 Mb/s input data rate)
    - 112 bit / 2 bit = 56 links (80 Mb/s input data rate)
    - 112 bit / 1 bit = 112 links (40 Mb/s input data rate)

#### One lpGBT encoder can handle data from the following number of links (10Gb/s mode):
  - FEC12:
    - 192 bit / 4 bit = 48 links (160 Mb/s input data rate)
    - 192 bit / 2 bit = 96 links (80 Mb/s input data rate)
    - 192 bit / 1 bit = 192 links (40 Mb/s input data rate)
  - FEC5:
    - 224 bit / 4 bit = 56 links (160 Mb/s input data rate)
    - 224 bit / 2 bit = 112 links (80 Mb/s input data rate)
    - 224 bit / 1 bit = 224 links (40 Mb/s input data rate)

**The default chosen mode is FEC12.**

### Off-chip links per lpGBT encoder

#### 5Gb/s mode:
  - FEC12:
    - 144/24 = 6 (160 Mb/s input data rate)
    - 144/48 = 3 (80 Mb/s input data rate)
    - 144/96 = 1.5 (40 Mb/s input data rate)
  - FEC5:
    - 144/28 = 5.1 (160 Mb/s input data rate)
    - 144/56 = 2.6 (80 Mb/s input data rate)
    - 144/112 = 1.3 (40 Mb/s input data rate)

#### 10Gb/s mode:
  - FEC12:
    - 144/48 = 3 (160 Mb/s input data rate)
    - 144/96 = 1.5 (80 Mb/s input data rate)
    - 144/192 = 0.75 (40 Mb/s input data rate)
  - FEC5:
    - 144/56 = 2.6 (160 Mb/s input data rate)
    - 144/112 = 1.3 (80 Mb/s input data rate)
    - 144/224 = 0.6 (40 Mb/s input data rate)
