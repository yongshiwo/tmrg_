interface lpgbt_rx_if();

    bit         clk;
    bit         enable;
    bit         dataRate; //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
    bit         fecMode;  //1'b0: FEC5, 1'b1: FEC12
    bit  [31:0] G0;
    bit  [31:0] G1;
    bit  [31:0] G2;
    bit  [31:0] G3;
    bit  [31:0] G4;
    bit  [31:0] G5;
    bit  [31:0] G6;
    bit   [1:0] EC;
    bit   [1:0] IC;

endinterface
