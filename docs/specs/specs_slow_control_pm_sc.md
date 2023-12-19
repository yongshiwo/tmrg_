# Implementation Details on PM_SC

![](./figures/slow_control/pm_sc.png)

As shown, this is a bidirectional shift register which shifts data right side (write transaction) or left side (read transaction) based on the value of the "read" signal. If the read is high, then the data will be moved to the right side; and if the read is low, then data will be moved to the left side.
