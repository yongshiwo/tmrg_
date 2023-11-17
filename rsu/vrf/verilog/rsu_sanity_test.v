`timescale 1ps / 1ps


module rsu_sanity_test;

  localparam NumberOfDoubleCols = 32;
  localparam NumberOfRows = 512;
  localparam FifoDepth = 160;

  localparam Clk2usPer = 2_010_000;
  localparam Clk160MPeriod = 6_250;
  localparam Clk2M5Period = 400_000;

  // clock definition
  reg clk160M;
  always #(Clk160MPeriod / 2) clk160M = !clk160M;
  initial clk160M = 0;

  // strobe sync
  reg clk_2u_clk;
  always #(Clk2usPer / 2) clk_2u_clk = !clk_2u_clk;
  initial clk_2u_clk = 0;

  // slow control clk
  reg clk2M5;
  always #(Clk2M5Period / 2) clk2M5 = !clk2M5;
  initial clk2M5 = 0;

  reg [4:0] t_sbb_addr_i;
  wire t_sbb_clk_i;
  reg t_sbb_rst_bar_i;
  reg t_sbb_sync_i;
  reg t_sbb_scwr_i;
  reg t_sbb_scrd_i;
  reg [72-1:0] t_sbb_tx_data_i;

  reg [4:0] b_sbb_addr_i;
  wire b_sbb_clk_i;
  reg b_sbb_rst_bar_i;
  reg b_sbb_sync_i;
  reg b_sbb_scwr_i;
  reg b_sbb_scrd_i;
  reg [72-1:0] b_sbb_tx_data_i;


  wire [4:0] t_sbb_addr_p_i = t_sbb_addr_i;
  wire [4:0] t_sbb_addr_n_i = ~t_sbb_addr_i;
  wire [4:0] t_sbb_addr_p_o;
  wire [4:0] t_sbb_addr_n_o;
  wire t_sbb_clk_p_i = t_sbb_clk_i;
  wire t_sbb_clk_n_i = ~t_sbb_clk_i;
  wire t_sbb_clk_p_o;
  wire t_sbb_clk_n_o;
  wire t_sbb_rst_bar_p_i = t_sbb_rst_bar_i;
  wire t_sbb_rst_bar_n_i = ~t_sbb_rst_bar_i;
  wire t_sbb_rst_bar_p_o;
  wire t_sbb_rst_bar_n_o;
  wire t_sbb_sync_p_i = t_sbb_sync_i;
  wire t_sbb_sync_n_i = ~t_sbb_sync_i;
  wire t_sbb_sync_p_o;
  wire t_sbb_sync_n_o;
  wire t_sbb_scwr_p_i = t_sbb_scwr_i;
  wire t_sbb_scwr_n_i = ~t_sbb_scwr_i;
  wire t_sbb_scwr_p_o;
  wire t_sbb_scwr_n_o;
  wire t_sbb_scrd_p_o;
  wire t_sbb_scrd_n_o;
  wire t_sbb_scrd_p_i = t_sbb_scrd_i;
  wire t_sbb_scrd_n_i = ~t_sbb_scrd_i;
  wire [72-1:0] t_sbb_tx_data_p_o;
  wire [72-1:0] t_sbb_tx_data_n_o;
  wire [72-1:0] t_sbb_tx_data_p_i = t_sbb_tx_data_i;
  wire [72-1:0] t_sbb_tx_data_n_i = ~t_sbb_tx_data_i;
  reg t_pm_sc_rst_i;
  wire t_pm_sc_rst_o;
  reg t_pm_sc_clk_i;
  wire t_pm_sc_clk_o;
  reg [1:0] t_pm_sc_ctr_i;
  wire [1:0] t_pm_sc_ctr_o;
  reg t_pm_sc_data_from_lec_side_i;
  wire t_pm_sc_data_from_lec_side_o;
  reg t_pm_sc_data_from_rec_side_i;
  wire t_pm_sc_data_from_rec_side_o;
  wire t_ubias_mon_volt_mon_io;
  wire t_ubias_mon_curr_mon_io;

  wire [4:0] b_sbb_addr_p_i = b_sbb_addr_i;
  wire [4:0] b_sbb_addr_n_i = ~b_sbb_addr_i;
  wire [4:0] b_sbb_addr_p_o;
  wire [4:0] b_sbb_addr_n_o;
  wire b_sbb_clk_p_i = b_sbb_clk_i;
  wire b_sbb_clk_n_i = ~b_sbb_clk_i;
  wire b_sbb_clk_p_o;
  wire b_sbb_clk_n_o;
  wire b_sbb_rst_bar_p_i = b_sbb_rst_bar_i;
  wire b_sbb_rst_bar_n_i = ~b_sbb_rst_bar_i;
  wire b_sbb_rst_bar_p_o;
  wire b_sbb_rst_bar_n_o;
  wire b_sbb_sync_p_i = b_sbb_sync_i;
  wire b_sbb_sync_n_i = ~b_sbb_sync_i;
  wire b_sbb_sync_p_o;
  wire b_sbb_sync_n_o;
  wire b_sbb_scwr_p_i = b_sbb_scwr_i;
  wire b_sbb_scwr_n_i = ~b_sbb_scwr_i;
  wire b_sbb_scwr_p_o;
  wire b_sbb_scwr_n_o;
  wire b_sbb_scrd_p_o;
  wire b_sbb_scrd_n_o;
  wire b_sbb_scrd_p_i = b_sbb_scrd_i;
  wire b_sbb_scrd_n_i = ~b_sbb_scrd_i;
  wire [72-1:0] b_sbb_tx_data_p_o;
  wire [72-1:0] b_sbb_tx_data_n_o;
  wire [72-1:0] b_sbb_tx_data_p_i = b_sbb_tx_data_i;
  wire [72-1:0] b_sbb_tx_data_n_i = ~b_sbb_tx_data_i;
  reg b_pm_sc_rst_i;
  wire b_pm_sc_rst_o;
  reg b_pm_sc_clk_i;
  wire b_pm_sc_clk_o;
  reg [1:0] b_pm_sc_ctr_i;
  wire [1:0] b_pm_sc_ctr_o;
  reg b_pm_sc_data_from_lec_side_i;
  wire b_pm_sc_data_from_lec_side_o;
  reg b_pm_sc_data_from_rec_side_i;
  wire b_pm_sc_data_from_rec_side_o;
  wire b_ubias_mon_volt_mon_io;
  wire b_ubias_mon_curr_mon_io;

  // rsu instantiation
  rsu dut (
      .t_sbb_addr_p_i(t_sbb_addr_p_i),
      .t_sbb_addr_n_i(t_sbb_addr_n_i),
      .t_sbb_addr_p_o(t_sbb_addr_p_o),
      .t_sbb_addr_n_o(t_sbb_addr_n_o),
      .t_sbb_clk_p_i(t_sbb_clk_p_i),
      .t_sbb_clk_n_i(t_sbb_clk_n_i),
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_rst_bar_p_i(t_sbb_rst_bar_p_i),
      .t_sbb_rst_bar_n_i(t_sbb_rst_bar_n_i),
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_p_o),
      .t_sbb_rst_bar_n_o(t_sbb_rst_bar_n_o),
      .t_sbb_sync_p_i(t_sbb_sync_p_i),
      .t_sbb_sync_n_i(t_sbb_sync_n_i),
      .t_sbb_sync_p_o(t_sbb_sync_p_o),
      .t_sbb_sync_n_o(t_sbb_sync_n_o),
      .t_sbb_scwr_p_i(t_sbb_scwr_p_i),
      .t_sbb_scwr_n_i(t_sbb_scwr_n_i),
      .t_sbb_scwr_p_o(t_sbb_scwr_p_o),
      .t_sbb_scwr_n_o(t_sbb_scwr_n_o),
      .t_sbb_scrd_p_o(t_sbb_scrd_p_o),
      .t_sbb_scrd_n_o(t_sbb_scrd_n_o),
      .t_sbb_scrd_p_i(t_sbb_scrd_p_i),
      .t_sbb_scrd_n_i(t_sbb_scrd_n_i),
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p_o),
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n_o),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .t_pm_sc_rst_i(t_pm_sc_rst_i),
      .t_pm_sc_rst_o(t_pm_sc_rst_o),
      .t_pm_sc_clk_i(t_pm_sc_clk_i),
      .t_pm_sc_clk_o(t_pm_sc_clk_o),
      .t_pm_sc_ctr_i(t_pm_sc_ctr_i),
      .t_pm_sc_ctr_o(t_pm_sc_ctr_o),
      .t_pm_sc_data_from_lec_side_i(t_pm_sc_data_from_lec_side_i),
      .t_pm_sc_data_from_lec_side_o(t_pm_sc_data_from_lec_side_o),
      .t_pm_sc_data_from_rec_side_i(t_pm_sc_data_from_rec_side_i),
      .t_pm_sc_data_from_rec_side_o(t_pm_sc_data_from_rec_side_o),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon_io),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon_io),

      .b_sbb_addr_p_i(b_sbb_addr_p_i),
      .b_sbb_addr_n_i(b_sbb_addr_n_i),
      .b_sbb_addr_p_o(b_sbb_addr_p_o),
      .b_sbb_addr_n_o(b_sbb_addr_n_o),
      .b_sbb_clk_p_i(b_sbb_clk_p_i),
      .b_sbb_clk_n_i(b_sbb_clk_n_i),
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_p_i),
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_n_i),
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_p_o),
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_n_o),
      .b_sbb_sync_p_i(b_sbb_sync_p_i),
      .b_sbb_sync_n_i(b_sbb_sync_n_i),
      .b_sbb_sync_p_o(b_sbb_sync_p_o),
      .b_sbb_sync_n_o(b_sbb_sync_n_o),
      .b_sbb_scwr_p_i(b_sbb_scwr_p_i),
      .b_sbb_scwr_n_i(b_sbb_scwr_n_i),
      .b_sbb_scwr_p_o(b_sbb_scwr_p_o),
      .b_sbb_scwr_n_o(b_sbb_scwr_n_o),
      .b_sbb_scrd_p_o(b_sbb_scrd_p_o),
      .b_sbb_scrd_n_o(b_sbb_scrd_n_o),
      .b_sbb_scrd_p_i(b_sbb_scrd_p_i),
      .b_sbb_scrd_n_i(b_sbb_scrd_n_i),
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p_o),
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n_o),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),
      .b_pm_sc_rst_i(b_pm_sc_rst_i),
      .b_pm_sc_rst_o(b_pm_sc_rst_o),
      .b_pm_sc_clk_i(b_pm_sc_clk_i),
      .b_pm_sc_clk_o(b_pm_sc_clk_o),
      .b_pm_sc_ctr_i(b_pm_sc_ctr_i),
      .b_pm_sc_ctr_o(b_pm_sc_ctr_o),
      .b_pm_sc_data_from_lec_side_i(b_pm_sc_data_from_lec_side_i),
      .b_pm_sc_data_from_lec_side_o(b_pm_sc_data_from_lec_side_o),
      .b_pm_sc_data_from_rec_side_i(b_pm_sc_data_from_rec_side_i),
      .b_pm_sc_data_from_rec_side_o(b_pm_sc_data_from_rec_side_o),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon_io),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon_io)
  );

  assign t_sbb_clk_i = clk160M;
  assign b_sbb_clk_i = ~clk160M;
  reg tb_tile_rx_rst;

  assign t_sbb_sync_i = clk_2u_clk;
  assign b_sbb_sync_i = ~clk_2u_clk;


  initial begin
    tb_tile_rx_rst = 1;
    t_sbb_addr_i = 4'd7;
    t_sbb_rst_bar_i = 0;
    t_sbb_scwr_i = 0;
    t_sbb_scrd_i = 0;
    t_sbb_tx_data_i = 72'd0;
    t_pm_sc_rst_i = 1;
    t_pm_sc_clk_i = 0;
    t_pm_sc_ctr_i = 0;
    t_pm_sc_data_from_lec_side_i = 0;
    t_pm_sc_data_from_rec_side_i = 0;

    b_sbb_addr_i = 4'd7;
    b_sbb_rst_bar_i = 0;
    b_sbb_scwr_i = 0;
    b_sbb_scrd_i = 0;
    b_sbb_tx_data_i = 72'd0;
    b_pm_sc_rst_i = 1;
    b_pm_sc_clk_i = 0;
    b_pm_sc_ctr_i = 0;
    b_pm_sc_data_from_lec_side_i = 0;
    b_pm_sc_data_from_rec_side_i = 0;

    repeat (10) @(posedge clk2M5);
    tb_tile_rx_rst  = 0;
    t_sbb_rst_bar_i = 1;
    b_sbb_rst_bar_i = 1;
    t_pm_sc_rst_i   = 0;
    b_pm_sc_rst_i   = 0;

    repeat (500) @(posedge clk2M5);
    $finish();

  end

  // tile receivers
  wire [5:0] tb_t_tile_rx_lock, tb_b_tile_rx_lock;
  generate
    for (genvar i = 0; i < 6; i = i + 1) begin : gen_tb_tile_rx
      tb_tile_rx #(
          .Filename($sformatf("t_tb_tile_rx_%0d.txt", i))
      ) t_tb_tile_rx_inst (
          .clk160M(clk160M),
          .rst_i  (tb_tile_rx_rst),
          .data_i (t_sbb_tx_data_p_o[i]),
          .lock_o (tb_t_tile_rx_lock[i])
      );

      tb_tile_rx #(
          .Filename($sformatf("b_tb_tile_rx_%0d.txt", i))
      ) b_tb_tile_rx_inst (
          .clk160M(clk160M),
          .rst_i  (tb_tile_rx_rst),
          .data_i (b_sbb_tx_data_p_o[i]),
          .lock_o (tb_b_tile_rx_lock[i])
      );
      final
        assert (tb_t_tile_rx_lock[i]);  // only checks that at the end of time simulation it is '1'
      final
        assert (tb_b_tile_rx_lock[i]);  // only checks that at the end of time simulation it is '1'

    end
  endgenerate


endmodule
