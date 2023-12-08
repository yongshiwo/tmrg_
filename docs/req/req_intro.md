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

# Hit data readout

-  Frame-based solution. The hits detected during an integration window are transferred together in a packet.
- This information must be transmitted in order (intg_win0, intg_win1, intg_wind2 ... and NOT intg_win0, intg_win2, intg_wind1).
- Every integration window (sync pulses) must be acknowledged.
- Corner case: integration window must be acknowledged even if there are no more subsequent sync pulses.
- Frame counter must be sent periodically.
- In case of trigger FIFO overflow, an error message must be sent.
- The readout protocol assumes 16-bit words.
- Operation mode, the readout should be able to ship out full frames regardless of the number of hits.
- The frame counter must not be interrupted for the entirety of the run, ~12 hours, although overflow is ok.
- Reset of readout must not touch frame counter.
- Frame counter must be reset with a separate command.
- There must be functionality to quickly pause/unpause the readout (including strobing of pixels) - to keep a tile stable(?) while recovering/resetting it. The frame counter must keep counting to ensure synchronization. This should ideally be done by simple commands.
- The above will facilitate the possibility for granular recovery (Recovering a tile while other tiles are running without interruption).

### Readout Mode of operation proposals

Drop integration registers or block connection between pixel front-end and integration registers?:

- **Idea: read two full blackout events, back to back** The idea of the frame drop mode of operation is to ensure that frames with interesting events that cause a high amount of pixel hits are read completely. However, due to timewalk, some pixel hits of these interesting events can fall in the next frame. To ensure both frames are read successfully, the integration registers from the next frame are frozen and kept until the read registers are read. To do so, the connection between the pixel front-end and integration register must be blocked while the readout registers are not read.

- **Option 1**: If hits remain in the read pixels once the integration period is over, the hits stored in the integration registers are flushed, and the state machine continues reading the data stored in the read flipflops
    - Front-end of the pixel (reset to the integration registers sent when dropping frame):

    ![](./../specs/figures/readout_periphery/Frontend_drop_int_reg.png)

    - Waveform (supposing 3 regions) in readout periphery option 1:

    ![](./../specs/figures/readout_periphery/Waveform_drop_int_reg.png)

- **Option 2**:

    -  If hits remain in the read pixels once the integration period is over, the pixel front-end will be disconnected from the integration registers, keeping the last integrated frame until the readout is complete.
    -  Front-end of the pixel (block_pixel_frontend signal sent for dropping frame):
    ![](./../specs/figures/readout_periphery/Frontend_block_int_reg.png)
    - Waveform (supposing 3 regions) in readout periphery option 2:
    ![](./../specs/figures/readout_periphery/Waveform_block_int_reg.png)


- Comparison among approaches:
    - Pros of option 2:
        - In case of a central collision or any other interesting event, we ensure that no pixel hits will be lost due to timewalk.
        - Same number of wires from the periphery to the pixel matrix are required (assuming that we can merge the reset of readout and integration registers).

    - Cons of option 2:
        - Front-end of option 1 is already done.
        - Option 2 needs 1 more gate in each pixel.
