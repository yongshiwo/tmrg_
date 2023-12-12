LoI: [Letter of Intent for an ALICE ITS Upgrade in LS3](https://cds.cern.ch/record/2703140)
TDR: missing link

{==

Work in progress.

==}


# Left endcap
  - LEC must transfer data from 144 tiles to 8 high-speed links.
  - The LEC must support an output rate of 5.12 Gb/s and 10.24 Gb/s.
  - The LEC must support a tile input rate of 160 Mb/s (normal operation), 80 Mb/s (special operation) and 40 Mb/s (special operation).
  - The LEC must facilitate the transfer a complete black event (100 % of pixels fired) if at least 6 of 8 high-speed links are working at 5.12 Gb/s or 3 of 8 links are working at 10.24 Gb/s.
  - The LEC must be able to transfer data from all 144 tiles, even if a loss of all 4 links of a VTRx+ group (links 1-4 or links 5-8) or up to 2 links per group.
  - The LEC should, if possible, avoid having any scheme that requires data buffering.
  - The LEC must encode the data in the lpGBT scheme with FEC12 encoding.
  - The LEC must be able to transfer data from all tiles on a single high-speed link:
    - Token scheme managed by slow control where tiles' data pushing can be paused
    - Testing purpose only

# Scans

## DAC scan

A DAC scan is a procedure where every DAC configuration is set and the corresponding analog result is measured with an ADC. The steps are as follows:

1. Select tile
2. Select current/voltage
3. Set DAC value
4. Wait for voltage settling
5. Wait for ADC to sample value
6. Read ADC value
7. Repeat 3-6 for each DAC configuration

### Requirements

- The run time of a full segment DAC scan must be possible in less than 10 minutes.

# Analog peripherals

## DAC/ADC

- The DAC voltage settling time must be shorter than 100 us.
- Setting the DAC and reading back the resulting value through the ADC must be possible within 200 us (including slow control transaction times).
