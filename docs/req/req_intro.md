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

# Matrix Readout

-  Packet-based solution based on the integration window. The hits detected during an integration window are transferred together in a packet.
- The packets must be transmitted in order (intg_win0, intg_win1, intg_wind2 ... and NOT intg_win0, intg_win2, intg_wind1).
- N x `sync` signal pulses must generate N-1 integration windows and N-1 corresponding data packets.
- Following dropped packets, a status message must be sent with the integration window counter, allowing the back-end to understand how many packets were dropped. Even if no more sync pulses are received after the last dropped packet.
- The full 32-bit integration window counter must be sent periodically to the backend from every TILE data link.
- In case of sync pulse FIFO overflow, an error message must be sent.
- The readout protocol must only use 16-bit words. The parsing of each word must be possible by looking at single 16-bit words (i.e. sequence-specific words are not allowed).
- Operation mode, the readout should be able to ship out full frames regardless of the number of hits.
- The frame counter must not be interrupted for the entirety of the run, ~12 hours, although overflow is ok.
- Reset of readout must not touch frame counter.
- Integration window counter must be resettable by unique command, i.e. the command resets the integration window counter and nothing else.
- There must be functionality to quickly pause/unpause the readout (including strobing of pixels) - to keep a tile stable(?) while recovering/resetting it. The frame counter must keep counting to ensure synchronization. This should ideally be done by simple commands.
- The above will facilitate the possibility for granular recovery (Recovering a tile while other tiles are running without interruption).
- Every pixel hit must be associated with a single clearly defined integration window. This also means that the first packet cannot contain stray pixel hits from the period before the first sync pulse.
- It must be possible to read out complete events, even if it takes longer to read them out than the integration window period.
- Dropping complete packets is okay if the readout is busy with the previous integration window packet. However, the information that an integration window was dropped must be acknowledged.
- It should be possible to readout 2 consecutive integration windows without any loss regardless of number of hits. (To be discussed whether possible)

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
