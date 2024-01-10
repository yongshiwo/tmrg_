# Slow Control Specifications

[Topical meetings on slow control](https://cernbox.cern.ch/files/spaces/eos/project/m/moss-proto/07-MOSS2-DESIGN/SHARED-SPECIFICATIONS/11-SLOW-CONTROL/meetings?items-per-page=100&view-mode=resource-table&tiles-size=1&sort-by=name&sort-dir=asc)

Mosaix's configuration and monitoring registers will be accessed through a two-wire (one input and one output), serial communication protocol, namely slow control.

Slow control consists of two independent interfaces:

 - Power Management (slow_control_pm)
 - Core slow control (slow_control_sc)

Although independent, those interfaces implement same slow control protocol and architecture while exposing different address spaces to the user.

The block diagram [below](@fig:slow_control_bd) depicts a brief overview of the slow_control_pm and slow_control_sc interfaces (for the sake of simplicity, the presented architecture does not accurately represent mosaix's architecture).

 ![Block Diagram](./figures/slow_control/slow_control_bd-slow_control_bd.png){#fig:slow_control_bd}
 *Slow control block diagram. slow_control_pm is highlighted in red while slow_control_sc in green*

- [ ] find out how to cross-reference figures and tables when using mkdocs.

## Protocol
Slow control in mosaix is a serial protocol consisting of two protocol layers:


| Layer ID | Layer Name        | Protocol Data Unit | Description                                             |
| -------- | ----------------- | ------------------ | ------------------------------------------------------- |
| Layer 2  | Transaction Layer | Transaction        | Specifies transaction types, transaction ordering rules |
| Layer 1  | Physical Layer    | Bits               | Specifies line encoding, signalling and bit ordering    |

### Transaction Layer
A slow control transaction consists of the following fields:


| Field ID | Field Name | Width      | Description                                                                           |
| -------- | ---------- | ---------- | ------------------------------------------------------------------------------------- |
| A        | HDR        | 4          | Fixed 4bit (4'hA) value that indicates a start of transaction                         |
| B        | RW         | 2          | Two bit field to indicate transaction type. 0: WRITE_posted transaction, 1: WRITE_non-posted transaction 2: READ transaction |
| C        | EP_ADDR    | 8          | Endpoint address                                                                      |
| D        | REG_ADDR   | 8          | Register address                                                                      |
| E        | REG_DATA   | 16         | Register write or read data                                                           |

Slow control initiator (a controller in DAQ or test system) may initiate a WRITE or a READ transaction over the slow control input port of the ASIC. While READ transactions are always non-posted (i.e., ASIC sends a READ response transaction on the slow control output port when it receives and decodes a valid READ transaction),WRITE transactions can be either posted (i.e., no response) or non-posted.

Transactions from the initiator must not be pipelined. In other words, the initiator must wait for a response to a transaction (in the case of READ and non-posted WRITE operations) before initiating another READ/WRITE transaction. READ response transaction has the same format as READ transaction.

Table below shows example WRITE, READ and READ-response transactions:


| Transaction type | Direction          | HDR      | RW    | ADDR                                                                | DATA                          |
| ---------------- | ------------------ | -------- | ----- | ------------------------------------------------------------------- | ----------------------------- |
| WRITE_posted     | Input to the ASIC  | 4'b1010  | 2'b00 | Any valid register address                                          | Data to write to the register |
| WRITE_non-posted | Input to the ASIC  | 4'b1010  | 2'b01 | Any valid register address                                          | Data to write to the register |
| WRITE-response   | Output of the ASIC | 4'b1010  | 2'b01 | Register address as specified in the corresponding WRITE_non-posted transaction | Value of the register                              |
| READ             | Input to the ASIC  | 4'b1010  | 2'b10 | Any valid register address                                          | 16'd0 (or 8'd0)               |
| READ-response    | Output of the ASIC | 4'b1010  | 2'b10 | Register address as specified in the corresponding READ transaction | Value of the register         |

The following figure visualizes the supported READ and WRITE operations.
![](./figures/slow_control/trans_format.png){#fig:slow_control_trans}
*The supported WRITE and READ transactions*

### Physical Layer
Transactions are always transmitted in MSB first order over the serial link. Bits of the slow control inputs (pm_wr_i, sc_wr_i) and outputs are encoded using Manchester code.

Manchester coding is utilized to communicate with the outer world. Therefore, the binary data received (i.e., wr_i) and sent (i.e., rd_o) off-chip are not transmitted as nrz, but they follow the manchester coding technique explained below:

- Logical '0' is encoded as a fall transition (1 -> 0), i.e., from high to low ![](./figures/slow_control/manc_code_ft.png)
- Logical '1' is encoded as a rise transition (0 -> 1), i.e., from low to high ![](./figures/slow_control/manc_code_rt.png)

Slow_control_sc and slow_control_pm IOs to the ASIC are CLPS (CERN Low Power Signalling) compliant.

## Network topology and Address Space

From a user perpective both *slow_control_pm* and *slow_control_sc* interfaces implement a modified shared bus network topology. All the network devices (A.K.A slow control endpoints) receive the same manchester-decoded input signal. The user must use the EP_ADDR field of the transaction to specify which endpoint is addressed in the current transaction. Each endpoint in MOSAIX has a unique endpoint address. Additionally, the protocol allows for posted broadcast writes which use special endpoint addresses.

Tables below summarize various endpoint flavors on PM and SC bus. The registers inside each endpoint flavor are listed in [Endpoints Register Map](gen/sc_tile_regs/) section. All the registers are word addressable (with word size being 2 bytes).

| Endpoint flavor | # instances | broadcast supported | Description                                                        |
|-----------------|-------------|---------------------|--------------------------------------------------------------------|
| `pm_lec`        | 2           | yes                 | Registers to control PM primary controller and read monitoring ADC |


| Endpoint flavour         | # instances | broadcast supported | Description                                                                                                        |
|--------------------------|-------------|---------------------|--------------------------------------------------------------------------------------------------------------------|
| `sc_tile`                | 144         | yes                 | Contains all periphery registers for controlling readout, matrix configuration, biasing etc. One instance per tile |
| `sc_lec`                 | 1           | no                  | Generic LEC confiruation. Mainly registers which control routing of tile data to HS channels                       |
| `sc_lec_data_aggregator` | 6           | yes                 |                                                                                                                    |
| `sc_lec_hs_channel`      | 8           | yes                 | One instance per output high-speed link                                                                            |

Encoding of EP_ADDR for various instances of endpoints is summarized in tables below.

![](./figures/slow_control/pm_ep_addr_encoding.PNG){#fig:pm_ep_addr_encoding}

![](./figures/slow_control/sc_ep_addr_encoding.PNG){#fig:sc_ep_addr_encoding}

In what follows, the architecture of the slow_control_pm and slow_control_sc interfaces are described in a more detailed way.

## Slow control core interface (slow_control_sc)
As shown in the slow control block diagram @fig-slow_control_db, the user sends data to a block at physical layer (i.e., SC_PHY) which is placed at left end cap. Then, SC_PHY block transmits the received data/command to the proper endpoint (SC_ENDPOINT) and receives back the response from the endpoints. Please refer to [Slow Control PHY](specs_slow_control_phy) for implementation details on the SC_PHY block.

***SC_PHY:*** block receives write input (manchester encoded) data from the outer world with a slow rate (at 10 Mbps). This rate is fixed and cannot be changed.

However, those data are not aligned with the internal fast clock at 160 MHz; and thus one of the primary goals of SC_PHY is to correctly receive the data and align them with the slow clock which is used off-chip to send the write data.

After aligning the manchester encoded data with the slow clock, the next step is to decode them and transmit the decoded data to the endpoints (at LEC and tiles).

***CLK_MNGT*** block divides the global clock or gclk_i_320MHz (running at 320 MHz) to the target clock frequency (160 MHz) used in the SC_PHY.

***RST_SYNC*** block receives the asynchronous global reset signal (gbrst_b_i) and synchronizes the reset de-assertion with the target clock.

![](./figures/slow_control/rst_sync.png)

*Reset synchronizer: asynchronous set, synchronous released set.*

***SC_ENDPOINT:*** block is fed by SC_PHY. It is responsible for: 1) deserializing the data from SC_PHY, 2) writing/reading the target register, 3) receiving the read data from the target register, 4) serializing those data, and 5) sending the response back to SC_PHY. The block diagram of SC_ENDPOINT is illustrated below:
![](./figures/slow_control/sc_endpoint_bd.png)
*Interaction between SC_PHY and SC_ENDPOINT*

Please refer to [Slow Control SC_ENDPOINT](specs_slow_control_sc_endpoint) for implementation details.

Moreover, SC_PHY receives the response from the endpoints, encodes them (using Manchester coding), and sends the corresponding data to the user off-chip.


## Slow control power management interface (slow_control_pm)
slow_control_pm is used to configure/monitor the following:
- switches on the tiles
- SBB
- power-up registers on the LEC
- analog monitoring on the unit bias
- ADC monitoring on the LEC

 The power management slow control interface follows a different approach than the slow_control_sc. In particular, there are several endpoints (PM_ENDPOINT) in the LEC responsible for configuring i) the special, power-up registers, ii) ADC monitoring registers. Additionally, there are 2 power management main controllers (PM_MC), placed in the LEC, which propagate the write data to the power management secondary controllers (PM_SC) in the tiles for configuring i) SBB, ii) power switches, and iii) analog monitoring in the unit bias. This is achieved through a daisy chaining method where PM_SCs are connected in series. This is illustrated in the following block diagram.

![](./figures/slow_control/slow_control_pm_bd.png)
*Daisy chaining connection across PM_MC in the LEC and PM_SCs in the tiles*

slow_control_pm architecture follows some consecutive steps, which are described in the following paragraphs.

***Step 1***: PM_PHY receives the serial, write data from the user. Following a similar approach with the one used in the SC_PHY, PM_PHY recovers the slow clock and data, and then, sends those data to the PM_ENDPOINTs which are placed in LEC.

***Step 2***:  PM_ENDPOINTs receive the write nrz data from PM_PHY and configure some special registers in the LEC.

***Step 3***: Once the special registers are configured, PM_ENDPOINTs send an acknowledge to PM_MC. Then, PM_MC is responsible to configure the target switches in the tiles by sending the proper data to the controllers located in the tiles.

***Step 4***: The data sent form the PM_MC to the first PM_SC found in the tile, are propagated to the rest of the PM_SCs though a serial manner. PM_SCs have serial input and output connections to allow for series connection (aka daisy chaining) of those controllers. This is achieved through daisy chained shift registers.

***Step 5***: Once a read transaction is executed, the values of the power management registers in the tiles, are read back through the whole chain of PM_SCs serially. The readback word is stored in the special registers at the LEC. This is done through PM_ENDPOINTs.

***Step 6***: The read data from the pm_endpoints are sent to PM_PHY which is responsible for manchester encoding and transmit them to the user offchip at the target slow control rate.

***PM_PHY*** block's architecture in the write-related part (receiving data offchip) is similar to what explained above for the sc_phy. The first goal of this block is to recover clock and data from the manchester encoded data received by the user offchip. Then, PM_PHY configures some special registers at LEC through the PM_ENDPOINTs.

***PM_ENDPOINT*** receives write data from PM_PHY and configures the special power management registers on the LEC. Then, it sends the appropriate data to the PM_MC. PM_ENDPOINT is also responsible for storing the readback word received by PM_SCs on the tiles. Implementation of this block is similar with the one described in the [SC_ENDPOINT](specs_slow_control_sc_endpoint).

***PM_MC:*** block receives the response from the PM_ENDPOINT and configures/monitors the target switches in the tiles. PM_MC drives the daisy chaining connection across the secondary controllers in the tiles. Further, it receives the read data from the the tiles and send those data to the PM_ENDPOINT. Implementation details on PM_MC can be found [here](specs_slow_control_pm_mc).

***PM_SC:*** block is used to configure switches, analog monitoring and SBB on the tiles. There are several PM_SCs blocks across the tiles connected through a serial type daisy-chain arrangement. Implementation details on PM_SC can be found [here](specs_slow_control_pm_sc).
