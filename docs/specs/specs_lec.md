# Left endcap

Piotr Dorosz

## Motivation
The left endcap (LEC) is a physical interface between tiles and the off-chip domain.

LEC has two main functions to perform:
- Provide all control signals to tiles, including clock and reset
- Collect data coming from tiles and send it off-chip

### Slow control
Control signals are provided and managed by a slow control architecture. This is exaplained in more detail in a file dedicated to slow control.

### Data readout

![](figures/lec_readout_principle.png)

Features of incoming data:

- The data rate is 160 Mb/s
- Each of the transmission links (72 top and 72 bottom) has its own dedicated input.
- Rebuffering stages (BUF) on the transmission links are ensuring correct sampling at 160 MHz of the data on the way to the left endcap

## Requirements

![](figures/lec_block_diagram.png)

Requirements:

- There are 144 independent transmission links in total
- Each transmission link is toggling at 160 Mbit/s rate
- The data is encoded, serialized and sent off-chip
