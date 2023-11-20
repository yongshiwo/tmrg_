# Implementation Details on sc_endpoint

sc_endpoint uses the clock generated in periphery. A data recovery scheme (e.g., oversampling) needs to be implemented at each sc_endpoint in order to align the received data from sc_phy.

![](./figures/slow_control/sc_endpoint_bd.png)
