- Slow control should be a serial protocol running at a slow rate (10 Mbps)
  - This allows us to: remove timing constraints, yield a simpler design, and implement a lower power protocol at the expense of slow control speed

- System level requirement opts for separate pads for power management and slow control inputs/outputs
  - Slow control should consist of two independent interfaces:
    - Power management interface (slow_control_pm)
    - Slow core control interface (slow_control_sc)
  - Both the slow control interfaces must implement the same protocol

- The main inputs/output of slow control should be differential CLPS (CERN Low Power Signaling) compliant at 10 Mbps (to be evaluated)

- MOSAIX should receive/transmit DC-balanced data from/to the outer world
  - Use of Manchester encoded data on the main inputs and outputs of the slow control
