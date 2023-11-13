# Slow Control Specifications
Mosaix's configuration and monitoring registers will be accessed through a two-wire (one input and one output), serial communication protocol, namely slow control.

```Requirement 1: Slow control should be a serial protocol running at a slow rate```

Slow control consists of two main interfaces:
 - Power Management (slow_control_pm)
 - Core slow control (slow_control_sc)

Although independent, those interfaces are expected to have similar slow control protocol  and architecture with different address space.

```Requirement 2: Slow control should support 2 independent interfaces, slow_control_pm and slow_control_sc```

The block diagram below depicts a brief overview of the pm and sc interfaces (for the sake of simplicity, the presented architecture does not accurately represent mosaix's architecture).

![](./figures/slow_control/slow_control_bd-slow_control_bd.png)

# Protocol
##
Slow control in mosaix is a serial protocol consisting of two protocol layers:


| Layer ID | Layer Name        | Protocol Data Unit | Description                                             |
| -------- | ----------------- | ------------------ | ------------------------------------------------------- |
| Layer 1  | Physical Layer    | Bits               | Specifies line encoding, signalling and bit ordering    |
| Layer 2  | Transaction Layer | Transaction        | Specifies transaction types, transaction ordering rules |

### Transaction Layer
A slow control transaction consists of the following fields:


| Field ID | Field Name | Width      | Description                                                                           |
| -------- | ---------- | ---------- | ------------------------------------------------------------------------------------- |
| A        | HDR        | 4          | Fixed 4bit (4'hA) value that indicates a start of transaction                         |
| B        | RW         | 1          | One bit field to indicate transaction type. 0: WRITE transaction, 1: READ transaction |
| C        | ADDR       | ADDR_BIT_W | Register address                                                                      |
| D        | DATA       | DATA_BIT_W | Register write or read data                                                           |

"ADDR_BIT_W" and "DATA_BIT_W" parameters are different between slow_control_sc and slow_control_pm slow-control interfaces.

| Parameter  | slow_control_sc  | slow_control_pm  |
| ---------- | ---------------- | ---------------- |
| ADDR_BIT_W | 18               | 9                |
| DATA_BIT_W | 16               | 8                |

Slow control initiator (a controller in DAQ or test system) may initiate a WRITE or a READ transaction over the slow control input port of the ASIC. WRITE transactions are always posted, i.e. ASIC doesn't send any response for a write transaction (Is this correct??). ASIC sends a READ response transaction on the slow control output port when it receives and decodes a valid READ transaction.

READ transactions from the initiator must not be pipelined. In other words, the initiator must wait for a response to READ transaction before initiating another READ/WRITE transaction. READ response transaction has the same format as READ transaction.

Table below shows example WRITE, READ and READ-response transactions:


| Transaction type | Direction         | HDR      | RW   | ADDR                                                                | DATA                          |
| ---------------- | ----------------- | -------- | ---- | ------------------------------------------------------------------- | ----------------------------- |
| WRITE            | Input to the ASIC | 4'b1010  | 1'b0 | Any valid register address                                          | Data to write to the register |
| READ             | Input to the ASIC | 4'b1010  | 1'b1 | Any valid register address                                          | 16'd0 (or 8'd0)               |
| READ-response    | Output of the ASIC | 4'b10101 | 1'b1 | Register address as specified in the corresponding READ transaction | Value of the register                              |


### Physical Layer

Transactions are always transmitted in MSB first order over the serial link. Bits are encoded using Manchester code.

```Requirement 3: Slow control inputs (pm_wr_i, sc_wr_i) and outputs (pm_rd_o, sc_rd_o) should be manchester encoded to achieve DC balance```

Manchester coding is utilized to communicate with the outer world. Therefore, the binary data received (i.e., wr_i) and sent (i.e., rd_o) off-chip are not transmitted as nrz, but they follow the manchester coding technique explained below:

- Logical '0' is encoded as a fall transition (1 -> 0), i.e., from high to low ![](./figures/slow_control/manc_code_ft.png)
- Logical '1' is encoded as a rise transition (0 -> 1), i.e., from low to high ![](./figures/slow_control/manc_code_rt.png)

SC and PD IOs to the ASIC are CLPS (CERN Low Power Signalling) compliant.

## Address space

Since PM and SC slow controls are independent, they present two independent address spaces to the user. Address space is word addressable. Word size for PM space is 1 byte and word size for SC space is 2 bytes. Tables below summarizes PM and SC address maps. Note that not all addresses within the address space are accessible.

PM address space (word size = 1 byte):
| Address range   | Entity                    |
| --------------- | ------------------------- |
| 9'h1D0 - 9'h1FF | Reserved                  |

SC address space (word size = 2 bytes):
| Address range         | Entity                         |
| --------------------- | ------------------------------ |
| 18'h3A000 - 18'h3FFFF | Reserved                       |

In what follows, the architecture of the slow_control_pm and slow_control_sc interfaces are described in a more detailed way.

# Slow control core interface (slow_control_sc)
As shown in the slow control block diagram, the user sends data to a block at physical layer (i.e., sc_phy) which is placed at left end cap. Then, the sc_phy block transmits the received data/command to the proper endpoint (sc_endpoint) and receives back the response from the endpoints. Please refer to "sc_phy.md" for implementation details of the sc_phy block.

***sc_phy:*** block receives write input data from the outer world with a slow rate (e.g., 2.5MHz).

```Open question 1: Should slow control support dynamic changes of the slow write input data rate or assume a fixed data transmission rate? ```

However, those data are not aligned with the internal fast clock at 160MHz; and thus one of the primary goals of the sc_phy is to correctly receive the data and align them with the slow clock (e.g., 2.5MHz) which is used off-chip to send the write data.

```Open question 2: What would be the clock frequency of the fast clock used in sc_phy? At the moment, fast clock runs at 160MHz ```

After aligning the write input data with the slow clock, the next step is to transmit the write data along with the slow clock to the endpoints (at readout periphery or power-management/unit-bias).

```Open question 3: Should sc_phy transmit the slow clock (apart from data) to the endpoints? ```

***sc_endpoint:*** block is fed by sc_phy. It is responsible for: 1) deserializing the data from sc|_phy, 2) writing/reading the target register, 3) receiving the read data from the target register, 4) serializing those data, and 5) sending the response back to the sc_phy.

Moreover, the sc_phy receives the reply from the endpoints and sends the corresponding data to the user off-chip.

```Open question 4: What will be the mechanism within the sc_phy to receive the read data form the endpoints? ```

## Potential answers to the the open questions
- ```Open question 1: Should slow control support dynamic changes of the slow write input data rate or assume a fixed data transmission rate? ```

| Answer  | Dynamic data transmission rate  | Fixed data transmission rate  |
| ------- | ------------------------------ | ---------------------------- |
| Pros    | Flexible scheme, user can adjust the transmission rate   | easier architecture, no need of sending the slow clock to the endpoints   |
| Cons_   | Complicated architecture, need of sending the slow clock from sc_phy to sc_endpoints | user should always send data at the same rate

- ```Open question 2: What would be the clock frequency of the fast clock used in sc_phy? At the moment, fast clock runs at 160MHz ```

Answer: The global input clock runs at 320MHz. The fast clock used in sc_phy in order to generate the slow clock as well as the write data, can run at X times faster than the write data transition rate. Given that the rate of transmission data is be very slow (2.5MHz, 5Mhz, 10Mhz), the clock frequency of the fast clock can be {40MHz, 80MHz, 160MHz, 320MHz}. A faster clock comes with an increase in power consumption of the sc_phy. It is important to mention that the clock management scheme that divides the global clock is part of the slow_control_sc

- ```Open question 3: Should sc_phy transmit the slow clock (apart from data) to the endpoints? ```

| Answer  | Yes  | No  |
| ------- | ------------------------------ | ---------------------------- |
| Pros    | Easier implementation of sc_endpoints (no need of data recovery scheme), Support of dynamic changes in data transmission rates (off-chip)  | Timing closure can be easier met, Power savings by reducing the amount of data transmitted through SBB, No need of reset sync within sc_endpoint   |
| Cons_   | Long timing arcs between LEC and tiles, Power overheads by sending slow clock through SBB | Each sc_endpoint needs a data recovery scheme, Hard to support dynamic changes of data transmission rate (off-chip)

-- Answer 1: Yes. If so, the architecture will be the one shown in the block diagram in the beginning of this document.

![](./figures/slow_control/sc_endpoint_clk_bd.png)

-- Answer 2: No. Then the sc_endpoints will use the clock generated in periphery, and a data recovery scheme (e.g., oversampling) needs to be implemented at each sc_enpoint. Please refer to the sc_endpoint diagram bellow:

![](./figures/slow_control/sc_endpoint_bd.png)

- ```Open question 4: What will be the mechanism within the sc_phy to receive the read data form the endpoints? ```

-- Answer: At the moment, a 2 FF-synchronizer is used, but this needs to be carefully reconsidered. We might use a similar data recovery mechanism that will be used in the sc_endpoints in the case where the slow clock is not transmitted by the sc_phy.

# Slow control power management interface (slow_control_pm)
The power management slow control interface follows a different approach the slow_control_sc. In particular, there are 2 power management main controllers (PM_MC), placed in the LEC, which propagate the data to the power management secondary controllers (PM_SC) in the tiles. This is achieved through a daisy chaining method where PM_MCs are connected in series. This is illustrated in the following block diagram.

![](./figures/slow_control/slow_control_pm_bd.png)

***pm_phy:*** block's architecture in the write-related part (receiving data off-chip) is similar to what explained above for the sc_phy. The first goal of this block is to recover clock and data from the manchester encoded data received by the user off-chip. Then, pm_phy configures some special registers at LEC through the pm_endpoints.

***pm_endpoint:***

***pm_mngt:*** block's architecture is similar to sc_mngt.

***pm_mc:*** block receives the response from the pm_endpoint and configures/monitors the target switches in the tiles. pm_mc drives the daisy chaining connection across the secondary controllers in the tiles. Further, it receives the read data from the the tiles and send those data to the pm_endpoint

```Open question 1: Do we send the slow clock from pm_mc to the first pm_sc block in the tile?```

***pm_sc:***
