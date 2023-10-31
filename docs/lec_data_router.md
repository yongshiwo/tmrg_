# Left endcap data routing scheme
- Ola Slettevoll Groettvik
- Pedro Leitao
- Piotr Dorosz

## Motivation
Data routing scheme needs to be chosen for the following reasons:
- Ensure redundancy of data paths inside LEC in case:
  - Optical fiber gets broken and cannot be replaced
  - VTRx+ channel driver is damaged and operate below requirements
  - VTRx+ module (4 links) fails and cannot be replaced
- Guarantee maximum data rate in LEC (160 Mb/s x 144 + encoding)

## Design guidelines
- 144 x 160 Mb/s = 23.04 Gb/s of input data rate
- 24 x 4 bit @ 40 MHz = 3.84 Gb/s per group (data aggregator)
- We have 8 available serializers:
  - 5.12 Gb/s mode: 8 x 5.12 Gb/s = 40.96 Gb/s available data bandwidth
  - 10.24 Gb/s mode: 8 x 10.24 Gb/s = 81.92 Gb/s available data bandwdith
  - To send all data off-chip without splitting the groups we need 6 links (5.12 Gb mode) or 3 links (10.24 Gb mode)
  - Therefore we have redundancy of 2 or 5 links (depending on the mode) that can be turned off (if not needed) or rerouted (if any of the links gets damaged)

## Concept 1 - Static data routing
![](figures/lec_static_data_router.png)

### Specifications:
- **data_router** is a mux that is configured through slow control

### Pros
- Simple!
- No need for tile address in data protocol - tile connected to configurable e-port (bandwidth and complexity reduction)
- No buffering
- No need for rerouting of data on the backend
- Redundancy fulfilled by simply having access to more serializers than needed

### Cons
- Less redundancy:
  - 5Gb/s mode: can lose 2 links
  - 10 Gb/s mode: can lose 5 links
- In 5 Gb/s mode: cannot deal with a loss of a complete VTRx+ module (4 links)

## Concept 2 - Automatic data routing
![](figures/lec_automatic_data_router.png)

### Specifications:
- **data_router** operates in parallel for each **frame_storage** to ensure maximum data rate
- **data_router** is responsible for keeping track of which **hi speed channel** is busy to propagate data frame to an available link. **hi_speed_link** does not know where the data comes from.
- Data frame cannot be split between **hi_speed_channels**. Only full frame is sent to a given output link.

### Pros
- Maximizes redundancy: can potentially deal with the loss of a complete VTRx+ module (must be simulated and proven)

### Cons
- Complex chip implementation
- Data from tiles can be routed on different links => backend must reroute data to the appropriate lanes for processing
- LEC must be aware of what data is transmitted to ensure that packets are not split between different links
- Requires buffering => risk of buffer overflows
- Stripping mode to avoid loss of synchronization (e.g. avoid losing packet trailers with chip status information [FATAL, OVERRUN, BUSY_VIOLATION?])
- Simulations required to ensure how black events are dealt with with various numbers of links available

## FEC5 vs FEC12

### Measurements
![](figures/lec_fec_compare.png)
- Blue curve is a FEC counter (FEC/Bits)
- Green curve is BER (Error/Bits)

The FEC coding gain is calculated by comparing the first occurrence of errors with FEC.


### On-chip links per lpGBT encoder
lpGBT encoder has data space available dependent on speed mode and chosen FEC mode. Each input link sends 4 bits @ 40 MHz. One lpGBT encoder can handle data from the following number of links:
- 5Gb/s mode:
  - FEC12: 96 bit / 4 bit = 24 links
  - FEC5: 112 bit / 4 bit = 28 links
- 10Gb/s mode:
  - FEC12: 192 bit / 4 bit = 48 links
  - FEC5: 224 bit / 4 bit = 56 links

### Off-chip links per lpGBT encoder

#### Static data router
5Gb/s mode:
- FEC5: 144/28 = 5.1
- FEC12: 144/24 = 6
- To go to 5 links, one must be strip idles to reduce average data rate
- In the case of black events, stripping of idles will not reduce the data rate and we are stuck with 6 links unless we apply buffering => more complexity
- We also lose the benefit of hard-wiring tiles to eport => must add tile address

10Gb/s mode:
- FEC5: 144/56 = 2.5
- FEC12: 144/48 = 3
- Same as above

#### Automatic data router
5Gb/s mode:
- FEC5: 144/28 = 5.1
- FEC12: 144/24 = 6
- Adds more bandwidth to output link, reduces risk of overflow
- Less protected against radiation, link noise

10Gb/s mode:
- FEC5: 144/56 = 2.5
- FEC12: 144/48 = 3
- Same as above
