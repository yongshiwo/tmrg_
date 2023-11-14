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

Slow control initiator (a controller in DAQ or test system) may initiate a WRITE or a READ transaction over the slow control input port of the ASIC. While WRITE transactions are always posted, ASIC sends a READ response transaction on the slow control output port when it receives and decodes a valid READ transaction.

```Open question: Are WRITE  transactions always posted (i.e., ASIC doesn't send any response for a write transaction)? ```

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

Slow_control_sc and slow_control_pm IOs to the ASIC are CLPS (CERN Low Power Signalling) compliant.

## Address space

Since power management and core slow controls are independent, they present two independent address spaces to the user. Address space is word addressable. Word size for PM space is 1 byte and word size for SC space is 2 bytes. https://mosaixdoc.docs.cern.ch/master/gen/sc_lec_regs/ summarizes slow_control_pm and slow_control_sc address maps. Note that not all addresses within the address space are accessible.


```Open question: Do the power management registers in the tile have address space (I would assume no due to the serial type daisy-chain arrangement of those)? ```

In what follows, the architecture of the slow_control_pm and slow_control_sc interfaces are described in a more detailed way.

# Slow control core interface (slow_control_sc)
As shown in the slow control block diagram, the user sends data to a block at physical layer (i.e., sc_phy) which is placed at left end cap. Then, the sc_phy block transmits the received data/command to the proper endpoint (sc_endpoint) and receives back the response from the endpoints. Please refer to "specs_slow_control_phy.md" for implementation details of the sc_phy block.

***sc_phy:*** block receives write input data from the outer world with a slow rate (e.g., 2.5MHz).

```Open question 1: Should slow control support dynamic changes of the slow write input data rate or assume a fixed (offchip) data transmission rate? ```

However, those data are not aligned with the internal fast clock at 160MHz; and thus one of the primary goals of the sc_phy is to correctly receive the data and align them with the slow clock (e.g., 2.5MHz) which is used off-chip to send the write data.

```Open question 2: What would be the clock frequency of the fast clock used in sc_phy? At the moment, fast clock runs at 160MHz ```

After aligning the write input data with the slow clock, the next step is to transmit the write data along with the slow clock to the endpoints (at readout periphery or power-management/unit-bias).

```Open question 3: Should sc_phy transmit the slow clock (apart from data) to the endpoints? ```

***sc_endpoint:*** block is fed by sc_phy. It is responsible for: 1) deserializing the data from sc_phy, 2) writing/reading the target register, 3) receiving the read data from the target register, 4) serializing those data, and 5) sending the response back to the sc_phy.

Moreover, the sc_phy receives the reply from the endpoints and sends the corresponding data to the user off-chip.

```Open question 4: What will be the mechanism within the sc_phy to receive the read data form the endpoints? ```

## Potential answers to the the open questions
- ```Open question 1: Should slow control support dynamic changes of the slow write input data rate or assume a fixed (offchip) data transmission rate? ```

| Answer  | Dynamic data transmission rate  | Fixed data transmission rate  |
| ------- | ------------------------------ | ---------------------------- |
| Pros    | Flexible scheme, user can adjust the transmission rate   | easier architecture, no need of sending the slow clock to the endpoints   |
| Cons    | Complicated architecture, need of sending the slow clock from sc_phy to sc_endpoints | user should always send data at the same rate

- ```Open question 2: What would be the clock frequency of the fast clock used in sc_phy? At the moment, fast clock runs at 160MHz ```

Answer: The global input clock runs at 320MHz. The fast clock used in sc_phy in order to generate the slow clock as well as the write data (that will be sent to sc_endpoints), can run at X times faster than the write data transmission rate (off-chip). Given that the rate of transmission data is be very slow (2.5MHz, 5Mhz, 10Mhz), the clock frequency of the fast clock can be {40MHz, 80MHz, 160MHz, 320MHz}. A faster clock comes with an increase in power consumption of the sc_phy. It is important to mention that the clock management scheme that divides the global clock is part of the slow_control_sc

- ```Open question 3: Should sc_phy transmit the slow clock (apart from data) to the endpoints? ```

| Answer  | Yes  | No  |
| ------- | ------------------------------ | ---------------------------- |
| Pros    | Easier implementation of sc_endpoints (no need of data recovery scheme), Support of dynamic changes in data transmission rates (off-chip)  | Timing closure can be easier met, Power savings by reducing the amount of data transmitted through SBB, No need of reset sync within sc_endpoint   |
| Cons    | Long timing arcs between LEC and tiles, Power overheads by sending slow clock through SBB | Each sc_endpoint needs a data recovery scheme, Hard to support dynamic changes of data transmission rate (off-chip)

-- Answer 1: Yes. If so, the architecture will be the one shown in the block diagram in the beginning of this document.

![](./figures/slow_control/sc_endpoint_clk_bd.png)

-- Answer 2: No. Then the sc_endpoints will use the clock generated in periphery, and a data recovery scheme (e.g., oversampling) needs to be implemented at each sc_endpoint. This scheme becomes more complicated if dynamic change of write input data (refer to open question 1) is allowed (then we need a clock recovery scheme to extract the slow clock used in the sc_serdes). Please refer to the sc_endpoint diagram bellow (it assumes a fixed write data transmission rate):

![](./figures/slow_control/sc_endpoint_bd.png)

- ```Open question 4: What will be the mechanism within the sc_phy to receive the read data form the endpoints? ```

-- Answer: At the moment, a 2 FF-synchronizer is used, but this needs to be carefully reconsidered. We might use a similar data recovery mechanism that will be used in the sc_endpoints in the case where the slow clock is not transmitted by the sc_phy.

# Slow control power management interface (slow_control_pm)
The power management slow control interface follows a different approach than the slow_control_sc. In particular, there are 2 power management main controllers (PM_MC), placed in the LEC, which propagate the write data to the power management secondary controllers (PM_SC) in the tiles. This is achieved through a daisy chaining method where PM_SCs are connected in series. This is illustrated in the following block diagram.

![](./figures/slow_control/slow_control_pm_bd.png)

slow_control_pm architecture follows some consecutive steps, which are described in the following paragraphs.

***Step 1***: pm_phy receives the serial, write data from the user. Following a similar approach with the one used in the sc_phy, pm_phy recovers the clock and slow data, and then, it sends those data to the pm_endpoint which is placed in LEC.

***Step 2***:  pm_endpoints receive the write nrz data from pm_phy and configure some special registers (responsible for powering up the chip??) in the LEC.

***Step 3***: Once the special registers are configured, pm_endpoints send an acknowledge to the pm_mc. Then, the pm_mc is responsible to configure the target switch in the tiles by sending the proper data to the controllers located in the tiles.

***Step 4***: The data sent form the PM_MC to the first PM_SC found in the tile, are propagated to the rest of the PM_SCs though a serial manner. PM_SCs have serial input and output connections to allow for series connection (aka daisy chaining) of those controllers. This is achieved through daisy chained shift registers.

***Step 5***: Once a read transaction is executed, the values of the power management registers in the tiles, are read back through the whole chain of PM_SCs again serially. The readback word is stored in a slow_control_pm register at the LEC. This is done through pm_endpoints.

***Step 6***: The read data from the pm_endpoints are sent to the pm_phy which is responsible for manchester encoding and transmit them to the user offchip at the target slow control rate.

***pm_mngt*** block's architecture is similar to sc_mngt.

***pm_phy*** block's architecture in the write-related part (receiving data offchip) is similar to what explained above for the sc_phy. The first goal of this block is to recover clock and data from the manchester encoded data received by the user offchip. Then, pm_phy configures some special registers at LEC through the pm_endpoints.

***pm_endpoint*** receives write data from the pm_phy and configures the special power management registers on the LEC. Then, it sends the appropriate data to the pm_mc. pm_endpoint is also responsible for storing the readback word received by PM_SCs on the tiles.

***pm_mc:*** block receives the response from the pm_endpoint and configures/monitors the target switches in the tiles. pm_mc drives the daisy chaining connection across the secondary controllers in the tiles. Further, it receives the read data from the the tiles and send those data to the pm_endpoint.

***pm_sc*** block is used to configure switches and SBB on the tiles. There are several PM_SCs blocks across the tiles connected through a serial type daisy-chain arrangement which is shown next:

![](./figures/slow_control/pm_sc.png)

As shown, this is a bidirectional shift register which shifts data right side (write transaction) or left side (read transaction) based on the value of the "read" signal. If the read is high, then the data will be moved to the right side; and if the read is low, then data will be moved to the left side.

- ```Open question 1: Do we really need the latch in the PM_SC? A single FF may suffice.```

- ```Open question 2: Implementation of slow_control_pm using the available high voltage library?```
