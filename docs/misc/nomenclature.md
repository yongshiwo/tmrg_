LEC : Left End Cap
REC : Right End Cap
RSU : Repeated Sensor Unit

## Matrix Readout

* Matrix Readout: Digital block in charge of transferring the pixel hit addresses for the different integration windows to the LEC.

* Integration window: Period during which the pixel hits recorded are transmitted together as a packet.

* Integration window packet: Information of all the pixel hit addresses detected during an integration window plus the protocol words required for sending all this information.

* Region: Section of the pixel matrix of a tile linked with 1 FIFO in the periphery for storing the pixel addresses. Each region has its own independent FIFO.

* `sync_pulse`: External input signal which requests the generation of a `window_mark` pulse.

* `window_mark`: Internal signal of the Matrix Readout that delimitates an integration window.

* Interaction rate: Frequency in which particle collisions occur in the LHC.

* `FRAME`: Digital pixel signal that transfers the pixel hits from the Integration Register to the Readout Register.

* `DISC_OUT`: Output of the pixel front-end discriminator.

* TRU: Top Readout Unit.

* RRU: Region Readout Unit.

* _sm: State Machine.
