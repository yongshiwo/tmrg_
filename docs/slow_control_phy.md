# Slow Control Interface (Physical Layer Block)
Mosaix's configuration and monitoring registers will be accesed through a two-wire, serial communication protocol, namely slow control.

Slow control consists of two main interfaces:
 - Power Management (pm) (high voltage cells?)
 - Core slow control (sc)

Although independent, those interfaces are expected to have almost identical implementation (the main differences lie in the address space and data width?).
The block diagram below depicts a brief overview of the pm and sc interfaces (for the sake of simplicity, the presented architecture does not accurately represent mosaix's architecture).

![](./figures/slow_control/mosaix_db.png)

As shown, the user sends data to a slow control block at physical layer (sc_phy or pm_phy) which is placed at left end cap. Then, the sc_phy (or pm_phy) block transmits the received data/command to the proper endpoint (sc_endpoint or pm_endpoint) and receives back the response from the endpoints. In what follows, the architecture of the sc_phy block is described in a more detailed way.

## Slow Control Physical layer
The sc_phy block receives write input data from the outer world with a slow rate (e.g., 2.5MHz). However, those data are not aligned with the internal fast clock at 160MHz; and thus one of the primary goals of the sc_phy is to correctly receive the data and align them with the slow clock (e.g., 2.5MHz) which is used off-chip to send the write data. After aligning the write input data with the slow clock, the next step is to transmit the write data along with the slow clock to the endpoints (at readout periphery or power-management/unit-bias). Moreover, the sc_phy receives the reply from the endpoints and sends the corresponding data to the user off-chip.

The high-level architecture of the sc_phy block is depicted in the block diagram below:
![](./figures/slow_control/sc_phy_bd.png)

while the following table shows the input and outputs signals of the sc_phy along with their description.
| Signals   | Direction | Description                                                                                                                                                                      |
| --------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| clk_160_i | Input     | Fast global clock                                                                                                                                                                |
| wr_i  | Input     | Serial write input (manchester encoded). Multiple data rates are supported (baseline @ 2.5MHz)                                                                                   |
| rd_i      | Input     | Serial read input, non-return-to-zero (nrz) data (i.e., not manchestered encoded) from endpoints. Those data should be aligned with the fast clock (i.e., clk_160_i)                                                                |
| clk_2.5_o | Output    | The generated slow clock @ 2.5MHz (clock frequency changes along with the input data rate (i.e., when the user changes data transition rate, the output slow clock will follow). |
| wr_o      | Output    | Serial write output, nrz data. Need to be aligned with  clk_2.5_o                                                                                                                |
| rd_o  | Output    | Serial output read data (manchester encoded). Data sent off-chip. Need to be aligned with the clk_2.5_o       |


### Manchester encoding
Manchester coding is utilized to communicate with the outter world. Therefore, the binary data received (i.e., wr_i) and sent (i.e., rd_o) off-chip are not transmitted as nrz, but they follow the manchester coding technique explained below:

- Logical '0' is encoded as a fall tranzision (1 -> 0), i.e., from high to low ![](./figures/slow_control/manc_code_ft.png)
- Logical '1' is encoded as a rise tranzision (0 -> 1), i.e., from low to high ![](./figures/slow_control/manc_code_rt.png)


The scheme depicted in the sc_phy's block diagram is based on the overampling technique. In particular, the write input data are generated off-chip through a slow clock (e.g., slow clock frequency = 2.5MHz) and are transmited to the sc_phy. The sc_phy exploits a much faster clock (i.e., clk_160_i) to sample those manchester encoded data and correctly receive them (i.e., no data misses or wrongly encoded data).

## Write data
A 2-FF synchronizer (clocked at clk_160_i) is used to deal with potential metastability induced by timing errors in wr_i data (those data are trasfered from a slow clock to a faster clock). A third FF can be added to further minimize the probability of metastability in the wr_i. Then, an FSM is explored to generate the slow output clock (i.e., clk_2.5_o) as well as the nrz, serial, output data (i.e., wr_o). Please note that wr_o and clk_o are agreed to be sent to slow control enpoints for both power management (unit bias) and core (readout periphery) interface.
The FSM states are shown in the following figure:
![](./figures/slow_control/fsm_sc_phy.png)
The FSM 'locks' when a fixed yet parametrizable sequence of manchestern encoded '0's is detected. Then, the FSM moves to the transmission phase where wr_o and clk_2.5_o are transmitted to the sc_endpoints. The depicted FSM dynamically adjusts the frequency of clk_2.5_o and wr_o when the wr_i transmission rate changes. It is also able to support a wide range of wr_i transmission rates and input clock (clk_160_i) frequencies. It is importand to note that the following assumptions are made:
- After reseting the design, user should send a manchester encoded zero ("0"). In other words, the very first write input datum should be a manchester encoded 0.
- User should reset the design each time the input data transmission rate changes.

## Read data
Slow control enpoints' response (rd_i) are generated using the clk_2.5_o. However, due to the long distance between the sc_enpoints and sc_phy, those data need to be re-aligned with the clk_2.5_o. First, to avoid metastability issues in rd_i, a 2-FF synchronizer (clocked at clk_160_i) is utilized. Then, extra logic is used to manchester encode those data and send them offchip with a frequency of 2.5MHz (this frequency should be equal to the frequency of wr_man_i).

The described design has been evaluated by performing SDF-annotated post-place-and-route gatelevel simulation which shows that the glitches have been eliminated.
