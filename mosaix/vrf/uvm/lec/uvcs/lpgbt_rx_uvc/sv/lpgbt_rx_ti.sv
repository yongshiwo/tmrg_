module lpgbt_rx_ti #(
    parameter string ENV_PATH = "*"
)(
    input logic clk,
    input logic dat
);

    import uvm_pkg::*;

    lpgbt_rx_if rx_if();
    initial uvm_config_db #(virtual lpgbt_rx_if)::set(null, ENV_PATH, "vif", rx_if);

    lpgbt_data_path lpgbt_data_path (
        .clkIn      (clk),
        .dataIn     (dat),
        .enable     (rx_if.enable),
        .dataRate   (rx_if.dataRate),
        .fecMode    (rx_if.fecMode),
        .G0         (rx_if.G0),
        .G1         (rx_if.G1),
        .G2         (rx_if.G2),
        .G3         (rx_if.G3),
        .G4         (rx_if.G4),
        .G5         (rx_if.G5),
        .G6         (rx_if.G6),
        .EC         (rx_if.EC),
        .IC         (rx_if.IC),
        .clkOut     (rx_if.clk)
    );

endmodule
