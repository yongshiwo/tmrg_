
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

In the eventuality of an error (overflow in sync pulse FIFO...), a Readout_Status will be send after the Tile_Trailer.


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

### Protocol ErrorFlags

Table of error flags:
    ![](./figures/readout_periphery/Protocol_error_flags.png)

### Protocol StatusFlags

Table of status flags:
    ![](./figures/readout_periphery/Protocol_status_flags.png)

### DataExtension word allocated in protocol. Usage to be defined

Data extension word allocated in protocol to extend a Data word for consecutive hits in the priority encoder. When and how to send it to be defined.

### Bandwidth and FIFO depth consequences of sending a tile header for all packets

Tile header was requested to allocate the tile address. The impact in performance robustness can be seen in the following table:
    ![](./figures/readout_periphery/Protocol_comparison_tile_header.png)

## Periodically send a ReadoutStatus

Every 2^11 = 2048 sync pulses, a Readout status will be send by all the tiles readout.


## TRU (Top Readout Unit)
The TRU top module has the following in-out signals:
    ![](./figures/readout_periphery/TRU_top.png)

The TRU TRU diagram is:
    ![](./figures/readout_periphery/Readout_FSM_block_diagram.png)

## FSM specifications

In the TRU, 3 FSM types are used. These FSM are:
    - RRU_sm (Region Readout Unit FSM): In charge of reading the matrix and writing to the region FIFO.
       ![](./figures/readout_periphery/RRU_SM.png)
    - Integration_sm: In charge of coordinating the 3 RRU_sm. It will be in charge of receiving the sync pulses, count the integration windows dropped, send frame to matrix...
       ![](./figures/readout_periphery/frame_SM.png)
    - TRU_sm (Top Readout Unit): In charge of reading the different region FIFOs and building the words that are sent to the left endcap.
      ![](./figures/readout_periphery/TRU_SM.png)

(note that these diagrams are not clock accurate, further implementations to be done in RTL)

### Waveform between Integration periphery and pixel matrix

The process of reading the pixel matrix into the region FIFOs is managed by the *sync_pulse_generator* and the *integration_sm*.

The *sync_pulse_generator* receives the sync pulse from the out-chip services and generates the WINDOW_MARK to delimitate the integration windows. Internally, the signal TIMEBASE is used as a 24-bit counter which resets every time the sync pulse is received. When the TIMEBASE reaches a certain configurable value (TIMEBASE == n) the WINDOW_MARK signal is fired. If no sync pulse is received, the TIMEBASE counter continues counting until overflow, when will stop.

The *integration_sm* receives WINDOW_MARK from the *sync_pulse_generator* and propagates it to the pixel matrix. The *integration_sm* needs to check if the pixel matrix is busy with the previous frame to decide if it has to send a FRAME or a FRAME_DROP. Note that FRAME and FRAME_DROP are not sent immediately after the integration window due to the behavior of the digital pixel (more info in the digital pixel section of the specs).

A waveform showing the digital pixel together with the *sync_pulse_generator* and the *integration_sm* is:

```wavedrom
{ signal: [
  { name: "CLK_40",   wave: "p...................................." },
  ['sync pulse gen',
  { name: "SYNC_INTERNAL",   wave: "0..1..0...1..0...1..0...1..0...1..0..", node: "...a" },
  { name: "TIMEBASE",   wave: "2...222222222222222222222222222222222", data: "16h'FFFF 0 1 2 3 4 5 6 0 1 2 3 4 5 6 0 1 2 3 4 5 6 0 1 2 3 4 5 6 0 1 2 3 4",  node: "....bc"},
  { name: "WINDOW_MARK",   wave: "0....10.....10.....10.....10.....10..", node: ".....d......h......l......o......x"},
  ],
  ['Integ. FSM',
  { name: "INTEGRATION_FSM",   wave: "x23...54.....564....54.....564....564", data: ["Idle", "armed", "wait", "integrating", "wait", "frame", "integrating", "drop", "integrating", "wait", "frame", "integrating", "wait", "frame"], node: "......ef.....ij.....m......pq.....yw" },
  { name: "INTEGRATION_WINDOW",   wave: "x......3......4......5......6......7.", data: ["INTG_WINDOW_0", "INTG_WINDOW_1","INTG_WINDOW_2", "INTG_WINDOW_3", ""] },
  { name: "DROP_FRAME",   wave: "1......0............10..............." },
  { name: "FRAME",   wave: "0.............10............10.....10"  },
  ],
  ['Digital pixel',
  { name: "CLR_RO",   wave: "1......0............................." },
  { name: "CLR_INT",   wave: "1......0............10..............." , node: ".......g" },
  { name: "FRAME",   wave: "0.............10............10.....10"  },
  { name: "DISC_OUT",  wave: "x0......1....0..1..0.....1......0...." },
  { name: "INT_REG",   wave: "x0......1.....0.1...0....1..0........", node: "....................n"},
  { name: "RO_REG",   wave: "x0............1.......0.....1....0...", node: "..............k.............u......z"},
  { name: "PIX_RST",  wave: "x0....................pl.........pl.."  },
   ],

],
  edge: [
    'a~b ', 'c-~>d', 'd-~>e', 'f-g', 'h-~>i',  'j-k', 'l-~>m',  'm-n', 'o-~>p',  'q-u', 'x-~>y', 'w-z',
  ]

  }
```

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

- FIFO width is 17 bits, 2 for markers and 15 for pixel address: [window_start][window_end][15 bit address]
- Triplication only needed for [window_start] and [window_end] marker bits.

It is impossible to know which pixel address is the last one as the *any_valid_hit* and the *pixel_adress* change together. This means that only after writing the value to the FIFO, it will be possible to know if it was the last value or not.

To fix this problem, a pipeline state between matrix and region FIFO will be added, allowing the possibility to know in advance which is the last pixel address.

![](./figures/readout_periphery/Pixel_matrix_pipeline.png)

### Region FIFO depth and number of regions:

In the following plot, we show the performance of the readout in terms of fraction with collision information dropped over memory depth for 3 and 4 regions at 1 segment for an integration period of 2 us. The area and power numbers are extracted from draft implementations without clock gating:

![](./figures/readout_periphery/Fraction_collisions_lost_area_and_power.png)

For the 3 selected options, we can show the performance in terms of fraction of collisions dropped for various integration rates and cluster sizes:

![](./figures/readout_periphery/Fraction_collisions_various_cluster_rates.png)

Note that option 3 achieves the best performance in the case of cluster size 2.6 and interaction rate x0.75.

It is considered that with 11% more area and 6% more power consumption still possible to fit everything under the specified reticle. For this reason, the **region FIFO depth 160 with 4 regions** seems the best option possible.

## Others

### Definition of readout performance indicator:

The current performance indicator used is the **fraction of collisions dropped**. The selection of this performance indicator comes from the "crop" mode of operation. On it, the integration windows with no hits at all were always correctly read, while the integration windows with a high number of pile-up collisions were not. This caused that the number of integration windows with losses and the number of collisions with losses to be different.

However, in the drop operation mode this is no longer the case. Regardless of the number of hits in a integration window, it will always be read fully. The next integration window will be the one dropped regardless of its number of hits. Following this, the **fraction of collisions dropped and the fraction of integration windows dropped is the same**.

For simplicity, it is recommended to talk in terms of **integration windows dropped** instead of collisions dropped as a readout performance indicator.
