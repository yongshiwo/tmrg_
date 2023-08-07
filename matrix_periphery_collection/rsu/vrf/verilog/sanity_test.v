`timescale 1ps / 1ps


module sanity_test;

  // clock definition
  reg clk;
  localparam ClkPeriod = 6_250;  // 160 MHz
  always #(ClkPeriod / 2) clk = !clk;
  initial clk = 0;

  // sensor unit instantiation
  wire clk_i = clk;
  reg sc_wr_i;
  reg sc_strobe_i;
  reg rst_b_i;
  reg [9:0] rsu_thermometer_addr_i;
  sensor_unit #(
      .SensorUnitAddress(1)
  ) dut (
      .clk_i(clk_i),
      .sc_wr_i(sc_wr_i),
      .sc_rd_o(sc_rd_o),
      .sc_strobe_i(sc_strobe_i),
      .rst_b_i(rst_b_i),
      .tx_data_o(tx_data_o),
      .rsu_thermometer_addr_i(rsu_thermometer_addr_i),
      .tx_testout_o(tx_testout_o)
  );

  initial begin
    clk = 0;
    sc_strobe_i = 0;
    rst_b_i = 0;
    sc_wr_i = 0;
    rsu_thermometer_addr_i = 1;

    repeat (10) @(posedge clk);
    rst_b_i = 1;

    repeat (5000) @(posedge clk);

    for (int i = 0; i < 99; i = i + 1) begin
      $deposit(dut.pixel_matrix.gen_columns[0].column.pix_hit[i], 1);
    end

    repeat (50000) @(posedge clk);
    $finish();

  end


endmodule
