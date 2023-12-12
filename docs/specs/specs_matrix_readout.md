
# Matrix Readout

This chapter is dedicated to the matrix readout block, located in the periphery of the tiles. In other words, how the pixel hit addresses for the different integration windows are transmitted from the pixel matrix to the LEC.

## Readout protocol

Depending if the tile address is required or not, the protocol can have the following words:

![](./figures/readout_periphery/Protocol_proposed.png)

Protocol case scenarios and words sent:

### Hits on all 4 regions:

```packetdiag
packetdiag {
  colwidth = 16;
  node_height = 20;

  0-15: IDLE;
  16-31: TILE_HEADER;
  32-47: REGION_HEADER_0;
  48-63: DATA [colheight = 3];
  96-111: REGION_HEADER_1;
  112-127: DATA [colheight = 3];
  160-175: REGION_HEADER_2;
  176-191: DATA [colheight = 3];
  224-239: REGION_HEADER_3;
  240-255: DATA [colheight = 3];
  288-303: TILE_TRAILER;
  304-319: IDLE;

}
```

### Hits on 1 region

```packetdiag
packetdiag {
  colwidth = 16;
  node_height = 20;

  0-15: IDLE;
  16-31: TILE_HEADER;
  32-47: REGION_HEADER_0;
  48-63: DATA [colheight = 3];
  96-111: TILE_TRAILER;
  112-127: IDLE;

}
```

### No hits

```packetdiag
packetdiag {
  colwidth = 16;
  node_height = 20;

  0-15: IDLE;
  16-31: EMPTY_FRAME;
  32-47: IDLE;

}
```

### Integration window counter

The full counter will be send periodically.

```packetdiag
packetdiag {
  colwidth = 16;
  node_height = 20;

  0-15: READOUT_STATUS_1;
  16-31: READOUT_STATUS_2;
  32-47: READOUT_STATUS_3;
  48-63: IDLE;

}
```

### Errors

In the eventuality of an error (Frames dropped, overflow in frame FIFO...), a Readout_Status will be send after the Tile_Trailer.


```packetdiag
packetdiag {
  colwidth = 16;
  node_height = 20;

  0-15: TILE_TRAILER;
  16-31: READOUT_STATUS_1;
  32-47: READOUT_STATUS_2;
  48-63: READOUT_STATUS_3;
  64-79: IDLE;

}
```

### Open question 1: Comparison tile header

Tile header was requested to allocate the tile address. The impact in performance robustness can be seen in the following table:
    ![](./figures/readout_periphery/Protocol_comparison_tile_header.png)


### Open question 2: ErrorFlags definition

All the possible error flags to be defined. By now, the table of error flags looks like:
    ![](./figures/readout_periphery/Protocol_error_flags.png)

### Open question 3: StatusFlags definition

All the possible status flags to be defined. By now, the table of status flags looks like:
    ![](./figures/readout_periphery/Protocol_status_flags.png)

### Open question 4: DataExtension

Data extension word allocated in protocol to extend a Data word for consecutive hits in the priority encoder. When and how to send it to be defined.

### Open question 5: Periodicity of full frame counter send

To be defined under which conditions (internal counterm, when FIFOs are empty...) the full frame counter must be sent.

### Open question 6: IDLE word to be defined

IDLE word still need to be defined to have the required transitions for the left endcap and reduce the power consumption as much as possible.

## TRU top module (inputs/outputs)
The Readout process has the following pin-out:
    ![](./figures/readout_periphery/TRU_top.png)

## FSM specifications

The diagram of the readout process can be seen in:
    ![](./figures/readout_periphery/Readout_FSM_block_diagram.png)

In this diagram, 3 FSM types can be seen. These FSM are:
    - RRU_sm: In charge of reading the matrix and writing to the FIFO.
       ![](./figures/readout_periphery/RRU_SM.png)
    - frame_sm: In charge of coordinating the 3 RRU_sm. It will be in charge of the dropped frame counters, it will order the RRU_sm to load the new frame, to load a frame_lost...
       ![](./figures/readout_periphery/frame_SM.png)
    - TRU_sm: In charge of reading the different FIFOs and building the words that are sent to the left endcap.
      ![](./figures/readout_periphery/TRU_SM.png)

(note that these diagrams are not clock accurate, further implementations to be done in RTL)

### Sync pulse acknowledgement when dropping packets

The time required to read out a complete packet can be longer than multiple integration windows. As we need to acknowledge all integration windows (as a consequence of the [system level requirement](../../req/req_intro.md) to acknowledge all sync pulses), it is mandatory to keep track of the number of integration windows dropped during the readout of a packet. For doing this, a sync pulse FIFO must be added at the top level.

### Ordering of the regions readout:

- The region information is sent in order |1-2-3-4|1-2-3-4|1-2-3-4|...

<!---
FOR 2 us INTEGRATION PERIOD, I AM NOT SURE YET IF THE FOLLOWING TEXT IS CORRECT FOR THE READOUT PERFORMANCE. FOR BIGGER INTEGRATION PERIODS, IT IS RELEVANT.

- Following this new paradigma, it can be interesting to explore the usage of different FIFO depths for the regions in a tile. Similarly to the case of the regions accumulating more hits, with the frame drop it usually happens that the dropped frames are caused by **the FIFO of the last region getting full**.

- The following image shows the readout periphery simplified for 4 regions with the occupancies of the links in yellow, the average usage of the links and the FIFOs in blue and the maximum capacities in red:

As seen, the FIFO in the last region got higher average occupancy, which leads to higher chances of being blocked, causing more frames dropped. Extending the FIFO in the last region and decreasing the first one read is a solution which
--->

## Clock and throughtput specifications

### Tile Backbone Serializer
The tile backbone serializer must work with frequencies 160 Mbit/s or 80 Mbit/s. This means that:

-   System not capable to cope with base cluster size and interaction rate (2.1 cluster and 100 kHz interaction rate).
-   If interaction rate is reduced to 50 kHz, the system will be able to work.
-   The system can cope with 75 kHz interaction rate only if cluster also reduces to 1.6 in z=0 and for integration periods 5 us and 10 us.

### Readout periphery clock frequencies:

The matrix can be read at frequencies 40 MHz or 20 MHz. The same frequency selected for reading the matrix will be used for the different FSMs on the readout periphery.

## FIFO specifications

### Data written in FIFO, FIFO width:

- FIFO width is 17 bits: [frame_start][frame_end][15 bit address]
- Triplication only needed for [frame_start] and [frame_end] bits

It is impossible to know which pixel address is the last one as the *any_valid_hit* and the *pixel_adress* change together. This means that only after writing the value to the FIFO, it will be possible to know if it was the last value or not.

To fix this problem, a pipeline state between matrix and FIFO will be added, allowing the possibility to know in advance which is the last pixel address.

![](./figures/readout_periphery/Pixel_matrix_pipeline.png)

### FIFO depth and number of regions (Open question):

In the following plot, we show the performance of the readout in terms of fraction with collision information dropped over memory depth for 3 and 4 regions at 1 segment for an integration period of 2 us. The area and power numbers are extracted from draft implementations without clock gating:

![](./figures/readout_periphery/Fraction_collisions_lost_area_and_power.png)

For the 3 selected options, we can show the performance in terms of fraction of collisions dropped for various integration rates and cluster sizes:

![](./figures/readout_periphery/Fraction_collisions_various_cluster_rates.png)

Note that option 3 achieves the best performance in the case of cluster size 2.6 and interaction rate x0.75.

It is considered that with 11% more area and 6% more power consumption still possible to fit everything under the specified reticle. For this reason, the **FIFO depth 160 with 4 regions** seems the best option possible.

## Others

### Definition of readout performance indicator:

The current performance indicator used is the **fraction of collisions with some hits lost**. The selection of this performance indicator comes from the "crop" mode of operation. On it, the frames with no hits at all were always correctly read, while the frames with a high pile-up of collisions were not, causing the number of frames with losses and the number of collisions with losses to be different.

However, in the drop operation mode this is no longer the case. Regardless of the number of hits in a frame, it will always be read fully. The next frame will be the one dropped. Following this, the **fraction of collisions with hits lost and the fraction of frames with hits lost is the same**. The frames drop are not the ones with a big number of hits, but the ones AFTER a frame with a big amount of hits. This frame dropped is then random in terms of the number of collisions it contains.

For simplicity, it is recommended to talk in terms of **frames with hits lost is the same** instead of collisions with frames lost as a readout performance indicator.
