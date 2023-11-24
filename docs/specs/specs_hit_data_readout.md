
# Hit Data Readout

This chapter is dedicated to the hit information on chip readout. In other words, how the pixel hit addresses for the different time windows are sent from the pixel matrix to the left endcap.

## 1) Requirements from system level

-  The solution must be frame-based. The hits detected during an integration period are transferred together.
- Information from every integration window must be sent (Except for error messages)
- This information must be continuous in time (intg_win0, intg_win1, intg_wind2 ... and NOT intg_win0, intg_win2, intg_wind1)
- The readout protocol assumes 16-bit words. This allows to have word delimitation, facilitating the receiver and decoder in the FPGAs
- In case of overflow or loss of coordination, the tile readout must recovers itself. This means that without any external reset, it must recover the time coordination among all components.
- Operation mode, full frame readout [name proposal: frame drop]. The readout should be able to ship out full frames regardless of the number of hits.

### 1.1) Mode of operation proposals

Drop integration registers or block connection between pixel front-end and integration registers?:

- **Idea: read two full blackout events, back to back** The idea of the frame drop mode of operation is to ensure that frames with interesting events that cause a high amount of pixel hits are read completely. However, due to timewalk, some pixel hits of these interesting events can fall in the next frame. To ensure both frames are read successfully, the integration registers from the next frame are frozen and kept until the read registers are read. To do so, the connection between the pixel front-end and integration register must be blocked while the readout registers are not read.

- **Option 1**: If hits remain in the read pixels once the integration period is over, the hits stored in the integration registers are flushed, and the state machine continues reading the data stored in the read flipflops
    - Front-end of the pixel (reset to the integration registers sent when dropping frame):

    ![](./figures/readout_periphery/Frontend_drop_int_reg.png)

    - Waveform in readout periphery option 1:

    ![](./figures/readout_periphery/Waveform_drop_int_reg.png)

- **Option 2** (supposing 3 regions):

    -  If hits remain in the read pixels once the integration period is over, the pixel front-end will be disconnected from the integration registers, keeping the last integrated frame until the readout is complete.
    -  Front-end of the pixel (block_pixel_frontend signal sent for dropping frame):
    ![](./figures/readout_periphery/Frontend_block_int_reg.png)
    - Waveform in readout periphery option 2:
    ![](./figures/readout_periphery/Waveform_block_int_reg.png)


- Comparison among approaches:
    - Pros of option 2:
        - In case of a central collision or any other interesting event, we ensure that no pixel hits will be lost due to timewalk.
        - Same number of wires from the periphery to pixel matrix are required (assuming that we can merge the reset of readout and integration registers).

    - Cons of option 2:
        - Front-end of option 1 is already done.
        - Option 2 needs 1 more gate in each pixel.

## 2) Readout protocol
Important specification questions:

- How many bits of the frame counter shall we send in each frame?
- Do we need to send the full frame counter periodically? only when there is an error? On-demand through slow control?
- Checksums help in detecting possible bit flips through the readout. How frequently and how many bits should it have? At the end of every frame packet? Only in frame packets with hits?
- Should we try to add at the end of every critical word (header, trailers, frame drop, empty frame and error message) a parity bit?
- Are tile addresses required for every packet?
- In the case that no tile address is sent in every packet, still should we send periodically or under demand through slow control the tile address?


Depending on these questions, 4 protocols are proposed. For explaining the protocols, it are assumed the usage of 3 regions:

### 2.1) Protocol 1, region header and tile trailer

This is the current baseline, as it can provide a good balance between checksum, integration counter and occupancy of the link with the left endcap.
Depending if the tile address is required or not, the protocol can have the following words:

- In case the tile address is needed in every frame packet:

![](./figures/readout_periphery/Protocol1_tile_address.png)


- In case the tile address is NOT needed in every frame packet:

![](./figures/readout_periphery/Protocol1_no_tile_address.png)



Protocol case scenarios and words sent:
- Hits on all 3 regions: |IDLE|RegionHeader|Data|RegionHeader|Data|RegionHeader|Data|TileTrailer|IDLE|

- Hits on 1 region: |IDLE|Region_header|Data|TileTrailer|IDLE|

- No hits: |IDLE|EmptyFrame|IDLE|
    - Alternatively, "TileTrailer" could be sent as well to send as well a checksum: |IDLE|EmptyFrame|TileTrailer|IDLE|

- In the eventuality that a FIFO gets full and frames are dropped, 2 possible messages can be sent:
    - Option 1, send as many "FrameDrop" words as frames were dropped: |FrameDrop|...|FrameDrop|IDLE|
    - Option 2, send a "Framejump", with the full frame counter (In the protocol tables, it will be like a special kind of error message): |Framejump|Framejump|IDLE|
    - Discussion of the implementation of these option in section 3.1).

- In the eventuality of an error, an error message composed of 2 words will be shipped. This allows to send the full frame counter: |ERROR_MSG_1|ERROR_MSG_2|IDLE|.

- If we want to send the full frame counter periodically or under demand through slow control, we can use a special ERROR message for doing this: |ERROR_MSG_1|ERROR_MSG_2|IDLE|


### 2.2) Protocol 2, region header only

If we want to improve the link occupancy and we do not care much about the checksum, the tile trailer could be removed:

Depending if the tile address is required or not, the protocol can have the following words:

- In case the tile address is needed in every frame packet:

![](./figures/readout_periphery/Protocol2_tile_address.png)

Protocol case scenarios and words sent:

- In case the tile address is NOT needed in every frame packet:

![](./figures/readout_periphery/Protocol2_no_tile_address.png)

Protocol case scenarios and words sent:

- Hits on all 3 regions: |IDLE|RegionHeader|Data|RegionHeader|Data|RegionHeader|Data|IDLE|

- Hits on 1 region: |IDLE|Region_header|Data|IDLE|

### 2.3) Protocol 3, tile header, region header and tile trailer

Similar to the protocol 1 alternative, but adding a tile header in every packet with hits.

Useful in the case we want to extend the frame counter and send the tile address at the same time:
   ![](./figures/readout_periphery/Protocol3.png)

Protocol case scenarios and words sent:

- Hits on all 3 regions: |IDLE|TileHeader|RegionHeader|Data|RegionHeader|Data|RegionHeader|Data|TileTrailer|IDLE|

- Hits on 1 region: |IDLE|TileHeader|Region_header|Data|TileTrailer|IDLE|




### 2.4) Protocol 4, region header and region trailer

If we want to ensure full independence of the regions and keep the tru as simple as possible, a RegionTrailer can be used, sending always independent messages for each region:

Depending if the tile address is required or not, the protocol can have the following words:

- In case the tile address is needed in every frame packet:

![](./figures/readout_periphery/Protocol4_tile_address.png)

- In case the tile address is NOT needed in every frame packet:

![](./figures/readout_periphery/Protocol4_no_tile_address.png)


Protocol case scenarios and words sent:

- Hits on all 3 regions: |IDLE|RegionHeader|Data|RegionTrailer|RegionHeader|Data|RegionTrailer|RegionHeader|Data|RegionTrailer|IDLE|

- Hits on 1 region: |IDLE|Region_header|Data|RegionTrailer|EmptyFrame|EmptyFrame|IDLE|

- No hits: |IDLE|EmptyFrame|EmptyFrame|EmptyFrame|IDLE|

- In the eventuality that a FIFO gets full and frames are dropped, 2 possible messages can be sent:
    - Option 1, send as many "FrameDrop" words as frames were dropped. Note that each FrameDrop will be per region and dropped frame: |FrameDrop|...|FrameDrop|IDLE|

    - Option 2, send a "Framejump", with the full frame counter. Note that each frame jump will be composed of 2 protocol words similar as the error message and that a different "FrameJump" will be required for each region: |Framejump|Framejump|Framejump|Framejump|Framejump|Framejump|IDLE|

- In the eventuality of error, like an overflow among the FIFOs. An error message composed of 2 words and a "frame_drop" will be shipped. This could be sent at region level or tile level: |FrameDrop|ERROR_MSG_1|ERROR_MSG_2|IDLE|

- If we want to send the full frame counter periodically or under demand through slow control, we can use the ERROR message with a special error code for doing this. This could be sent at region level or tile level: |ERROR_MSG_1|ERROR_MSG_2|IDLE|


### 2.5) Protocol comparison and discussion

The next table compares the different protocols proposed in terms of the percentage of occupancy of the 160 Mbit/s and 80 Mbit/s link with the left endcap for the worst-case tile in z=0.

![](./figures/readout_periphery/Protocol_comparison.png)

In the next table, the fraction of collisions with lost hits for 1 segment, 2 us integration period under various regions used, FIFO depths and protocols proposed are shown:

![](./figures/readout_periphery/Fraction_of_collisionsLost_protocols.png)

Advantages and disadvantages of each option:

Protocol 1:

- Current baseline
- Sends checksum and frame counter.
- Good link occupancy and losses

Protocol 2:

- No checksum at packet level
- Best link occupancy and losses

Protocol 3:

- Only useful if tile address is required in every packet and frame counter needs more than 3 bits in each frame.
- Less readout performance than the current baseline.

Protocol 4:

- Redundant information
- Worst performance in readout
- Allow complete independence of the RRU_sm, which can write the packet directly in the FIFO which is read out directly in the tru.

After analysing them, the **protocol 1** seems the best possible option.

## 3) FSM specifications

The diagram of the readout process can be seen in:
    ![](./figures/readout_periphery/Readout_FSM_block_diagram.png)

The 3 FSMs proposed are shown in section 3.3.

### 3.1) Coordination among FIFOs

The duration of a frame readout can be multiple time windows. As we need to send a packet for all time windows (system level requirement), it is mandatory to keep track of the number of time windows dropped during the readout of a frame. This can be done by having a frame dropped counter.

The option of keeping a special part of the FIFO only for frame start/end and avoiding the frame-dropped counter was studied. However, as the FIFO will be busy waiting for more hits from the selected frame, an unknown number of dropped frames can occur. Those frames dropped cannot be added to the FIFO while it is committed to the current frame, making this solution unfeasible.

As a result, there are 3 options on how to do this coordination:

- **Option 1**:
    Coordinated the regions with a drop frame counter in each rru_sm. In this option, as many drop markers as dropped frames need to be added to the FIFO.

    This option is easy to implement, robust and best in terms of resources.

- **Option 2**:
    Coordinated the regions with a frame counter in each rru_sm and distributed a global frame counter to all rru as reference. In this option, as many drop markers as dropped frames need to be added to the FIFO.

    This option requires more resources and bigger counters.

- **Option 3**:
    Add at tru_sm level a frame dropped counter and a local FIFO of dropped memories. No markers were written at region FIFO level.

    This option allows the best FIFO usage and fewer repeated resources in rru_sm. However, it is the hardest to implement as it will require a FIFO of dropped frames at tru level.

### 3.2) Ordering of the regions:

- In previous meetings, when the "crop" mode of operation was used, the order in which the regions were read was important. This was because the last region to be read tended to accumulate more "cropped" hits than the other ones.

- Now, with only the "drop" mode of operation considered, this is **no longer** the case as **all regions will drop all its hits**. It is proposed then to use the easiest to implement and predictable solution, a simple **round robin order**. Sending the regions in order |1-2-3-4|1-2-3-4|1-2-3-4|...


### 3.3) FSM proposals

- The readout periphery has 3 FSM types (note that these diagrams are not clock accurate, further implementations to be done in RTL):
    - RRU_sm: In charge of reading the matrix and writing to the FIFO.
       ![](./figures/readout_periphery/RRU_SM.png)

    - frame_sm: In charge of coordinating the 3 RRU_sm. It will be in charge of the dropped frame counters, it will order the RRU_sm to load the new frame, to load a frame_lost...
       ![](./figures/readout_periphery/frame_SM.png)

    - TRU_sm: In charge of reading the different FIFOs and building the words that are sent to the left endcap.
      ![](./figures/readout_periphery/TRU_SM.png)

<!---
FOR 2 us INTEGRATION PERIOD, I AM NOT SURE YET IF THE FOLLOWING TEXT IS CORRECT FOR THE READOUT PERFORMANCE. FOR BIGGER INTEGRATION PERIODS, IT IS RELEVANT.

- Following this new paradigma, it can be interesting to explore the usage of different FIFO depths for the regions in a tile. Similarly to the case of the regions accumulating more hits, with the frame drop it usually happens that the dropped frames are caused by **the FIFO of the last region getting full**.

- The following image shows the readout periphery simplified for 4 regions with the occupancies of the links in yellow, the average usage of the links and the FIFOs in blue and the maximum capacities in red:

![](./figures/readout_periphery/1linkpertile_12stitch_6p3r.png)

As seen, the FIFO in the last region got higher average occupancy, which leads to higher chances of being blocked, causing more frames dropped. Extending the FIFO in the last region and decreasing the first one read is a solution which
--->








## 4) Clock and throughtput specifications

### 4.1) Serializer clock frequencies:
The serializer must work with frequencies 160 Mbit/s or 80 Mbit/s. Its consequences are:

-   System not capable to cope with base cluster size and interaction rate (2.1 cluster and 100 kHz interaction rate).
-   If interaction rate is reduced to 50 kHz, the system will be able to work.
-   The system can cope with 75 kHz interaction rate only if cluster also reduces to 1.6 in z=0 and for integration periods 5 us and 10 us.


### 4.2) Readout periphery clock frequencies:
-  Option 1: The clock frequency of the readout periphery logic is fixed at 4 times less than the link with the left endcap (maximum 40 MHz).
-  Option 2: As a matter of security, a clock divider can be allocated in the chip allowing to work at 40 MHz and 20 MHz while keeping in both cases the link between tile and left endcap at 160 MHz or 80 MHz.

Comparison:

- Advantages option 2:
    - Robustness in case priority encoder cannot work at 40 MHz.
- Disadvantages option 2:
    - Extra logic in RTL, more power and area.
    - If readout logic works at 20 MHz, integration periods of 2 us cannot cope with 100kHz Pb-Pb interaction rate. Integration periods of 5 us and 10 us will be the only ones possible.
    - Reduction of cluster size or interaction rate will also help the system to cope with 2 us integration period (not tested)



## 5) FIFO specifications

### 5.1) Data written in FIFO, FIFO width:

What to write in the FIFO? We propose 2 options:

- Option 1 (Write in the FIFO the exact word to be sent later on through the link):
    - 16 bits width (same as protocol)
    - Complex triplication (What to protect?)
    - Logic repeated redundantly for each region
    - More need for depth as both frame start and frame end cannot include pixel hit positions in the same word

- Option 2 (Write in the FIFO start of frame, data, and end of frame encoded in 2 bits):
    - Current baseline
    - FIFO width is 17 bits: [frame_start][frame_end][15 bit address]
    - Triplication only needed for [frame_start] and [frame_end] bits
    - Simplified logic in the region, more complex logic in the top level

In the case of option 2, we can store frame start and end together with data. However, it is impossible to know which pixel address is the last one as the *any_valid_hit* and the *pixel_adress* change together. This means that only after writing the value to the FIFO, it will be possible to know if it was the last value or not. This behavior brings two possibilities:

- Add a pipeline state between matrix and FIFO, allowing the possibility to know in advance which is the last pixel address
- Write together with the end of frame word a checksum of the frame. This solution allows the detection of possible bit flips occurring in the FIFO.

The **option 2 with adding a checksum in the FIFO** with the frame end marker is considered the best option in terms of robustness and resource usage.

### 5.2) FIFO depth and number of regions (Supposing protocols 1):

In the following plot, we show the performance of the readout in terms of fraction with collision information dropped over memory depth for 3 and 4 regions at 1 segment for an integration period of 2 us. The area and power numbers are extracted from draft implementations without clock gating:

![](./figures/readout_periphery/Fraction_collisions_lost_area_and_power.png)

For the 3 selected options, we can show the performance in terms of fraction of collisions dropped for various integration rates and cluster sizes:

![](./figures/readout_periphery/Fraction_collisions_various_cluster_rates.png)

Note that option 3 achieves the best performance in the case of cluster size 2.6 and interaction rate x0.75.

It is considered that with 11% more area and 6% more power consumption still possible to fit everything under the specified reticle. For this reason, the **FIFO depth 160 with 4 regions** seems the best option possible.

## 6)Others

### 6.1) Definition of readout performance indicator:

- The current performance indicator used is the **fraction of collisions with some hits lost**. The selection of this performance indicator comes from the "crop" mode of operation. On it, the frames with no hits at all were always correctly read, while the frames with a high pile-up of collisions were not, causing the number of frames with losses and the number of collisions with losses to be different.

- However, in the drop operation mode this is no longer the case. Regardless of the number of hits in a frame, it will always be read fully. The next frame will be the one dropped. Following this, the **fraction of collisions with hits lost and the fraction of frames with hits lost is the same**. The frames drop are not the ones with a big number of hits, but the ones AFTER a frame with a big amount of hits. This frame dropped is then random in terms of the number of collisions it contains.

- For simplicity, it is recommended to talk in terms of **frames with hits lost is the same** instead of collisions with frames lost as a readout performance indicator.
