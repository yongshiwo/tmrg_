# Left endcap

Piotr Dorosz

## Motivation
The left endcap (LEC) is a physical interface between repeated sensor units (RSU) and the off-chip domain.

LEC has two main functions to perform:
- Provide all control signals to RSUs, including clock and reset
- Collect data coming from RSUs and send it off-chip

### Slow control
Control signals are provided and managed by a slow control architecture. This is exaplained in more detail in a file dedicated to slow control.

### Data readout

![](figures/lec_readout_principle.png)

Features of incoming data:

- Data coming from RSU (repeating sensor unit) has unknown phase.
- Each of the transmission links (72 top and 72 bottom) has different phase.
- Rebuffering stages (BUF) on the transmission links are introducing additional jitter (50 ps per each BUF)
    - Worst case value for the longest link with 24 BUFs (2 per each RSU):
        - 24 x 50 ps = 1200 ps, which is 20% of eye opening @ 160 Mbit/s
        - This does not account with the accumulated jitter from the clock propagation (left to right)
- We would like to sample the data in the middle of an eye openning to account for jitter and phase shift

## Requirements

![](figures/lec_block_diagram.png)

Requirements:

- There are 144 independent transmission links in total, each one should have its own phase aligner
- Each transmission link is toggling at 160 Mbit/s rate
- The incoming data should be sampled in the middle of the eye opening
- The phase alignment should not modify the data
- After phase alignment the data is encoded, serialized and sent off-chip
