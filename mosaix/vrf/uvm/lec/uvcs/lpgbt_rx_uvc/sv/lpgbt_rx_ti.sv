module lpgbt_rx_ti #(
    parameter string ENV_PATH = "*"
)(
    input  bit       enable,
    input  bit       rx_datarate, //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
    input  bit[1:0]  tile_datarate[24], //2'b00: 0Mbps, 2'b01: 40Mbps, 2'b10: 80Mbps, 2'b11: 160Mbps
    input  logic     clk_i,
    input  logic     dat_i,
    output bit[23:0] dat_o,
    output bit[23:0] clk_o
);

    import uvm_pkg::*;

    bit         clk40;
    bit  [31:0] G0;
    bit  [31:0] G1;
    bit  [31:0] G2;
    bit  [31:0] G3;
    bit  [31:0] G4;
    bit  [31:0] G5;
    bit  [31:0] G6;
    bit   [1:0] EC;
    bit   [1:0] IC;

    lpgbt_data_path lpgbt_data_path (
        .clkIn      (clk_i),
        .dataIn     (dat_i),
        .enable     (enable),
        .dataRate   (rx_datarate),
        .G0         (G0),
        .G1         (G1),
        .G2         (G2),
        .G3         (G3),
        .G4         (G4),
        .G5         (G5),
        .G6         (G6),
        .EC         (EC),
        .IC         (IC),
        .clkOut     (clk40)
    );


    //TODO: logic to serialize data from lpgbt_data_path module to produce serial data

endmodule
