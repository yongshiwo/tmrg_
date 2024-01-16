`timescale 1ps / 1ps


module rsu_sanity_test;

  localparam NumberOfDoubleCols = 78;
  localparam NumberOfRows = 444;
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

  // //////////////////////////////////////////////////////
  // wire definitions

  wire [5:0] tb_t_tile_rx_lock, tb_b_tile_rx_lock;
  reg tb_tile_rx_rst;

  reg [71:0] tx_data;
  reg sc_rst;
  reg sc_wr;
  reg sc_rd;
  reg sr_rst;
  reg sr_clk;
  reg [1:0] sr_ctr;
  reg sr_sel;
  reg sr_data_from_lec;
  reg sr_data_from_rec;
  reg [4:0] sbb_addr;

  wire sc_clk = clk2M5;
  wire t_sbb_clk_n_i = ~clk160M;
  wire t_sbb_clk_p_i = clk160M;
  wire t_sbb_clk_p_o;
  wire t_sbb_clk_n_o;
  wire [72-1:0] t_sbb_tx_data_p_o;
  wire [72-1:0] t_sbb_tx_data_n_o;
  wire [72-1:0] t_sbb_tx_data_p_i = tx_data;
  wire [72-1:0] t_sbb_tx_data_n_i = ~tx_data;
  wire [4:0] t_sbb_addr_i = sbb_addr;
  wire [4:0] t_sbb_addr_o;
  wire t_sc_rst_i = sc_rst;
  wire t_sc_clk_i = sc_clk;
  wire t_sc_clk_o;
  wire t_sc_rst_o;
  wire t_sc_sync_i = clk_2u_clk;
  wire t_sc_sync_o;
  wire t_sc_wr_i = sc_wr;
  wire t_sc_wr_o;
  wire t_sc_rd_o;
  wire t_sc_rd_i = sc_rd;
  wire t_srv_sr_rst_i = sr_rst;
  wire t_srv_sr_rst_o;
  wire t_srv_sr_clk_i = sr_clk;
  wire t_srv_sr_clk_o;
  wire t_srv_sr_sel_i = sr_sel;
  wire t_srv_sr_sel_o;
  wire [1:0] t_srv_sr_ctr_i = sr_ctr;
  wire [1:0] t_srv_sr_ctr_o;
  wire t_srv_sr_data_from_lec_i = sr_data_from_lec;
  wire t_srv_sr_data_from_lec_o;
  wire t_srv_sr_data_from_rec_i = sr_data_from_rec;
  wire t_srv_sr_data_from_rec_o;
  wire t_ubias_mon_volt_mon_io;
  wire t_ubias_mon_curr_mon_io;
  wire b_sbb_clk_p_i = ~clk160M;
  wire b_sbb_clk_n_i = clk160M;
  wire b_sbb_clk_p_o;
  wire b_sbb_clk_n_o;
  wire [72-1:0] b_sbb_tx_data_p_o;
  wire [72-1:0] b_sbb_tx_data_n_o;
  wire [72-1:0] b_sbb_tx_data_p_i = tx_data;
  wire [72-1:0] b_sbb_tx_data_n_i = ~tx_data;
  wire [4:0] b_sbb_addr_i = sbb_addr;
  wire [4:0] b_sbb_addr_o;
  wire b_sc_rst_i = sc_rst;
  wire b_sc_clk_i = sc_clk;
  wire b_sc_clk_o;
  wire b_sc_rst_o;
  wire b_sc_sync_i = ~clk_2u_clk;
  wire b_sc_sync_o;
  wire b_sc_wr_i = sc_wr;
  wire b_sc_wr_o;
  wire b_sc_rd_o;
  wire b_sc_rd_i = sc_rd;
  wire b_srv_sr_rst_i = sr_rst;
  wire b_srv_sr_rst_o;
  wire b_srv_sr_clk_i = sr_clk;
  wire b_srv_sr_clk_o;
  wire [1:0] b_srv_sr_ctr_i = sr_ctr;
  wire [1:0] b_srv_sr_ctr_o;
  wire b_srv_sr_sel_i = sr_sel;
  wire b_srv_sr_sel_o;
  wire b_srv_sr_data_from_lec_i = sr_data_from_lec;
  wire b_srv_sr_data_from_lec_o;
  wire b_srv_sr_data_from_rec_i = sr_data_from_rec;
  wire b_srv_sr_data_from_rec_o;
  wire b_ubias_mon_volt_mon_io;
  wire b_ubias_mon_curr_mon_io;

  // //////////////////////////////////////////////////////
  // dut instantiation
  rsu dut (
      .t_sbb_clk_p_i(t_sbb_clk_p_i),
      .t_sbb_clk_n_i(t_sbb_clk_n_i),
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p_o),
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n_o),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .t_sbb_addr_i(t_sbb_addr_i),
      .t_sbb_addr_o(t_sbb_addr_o),
      .t_sc_clk_i(t_sc_clk_i),
      .t_sc_clk_o(t_sc_clk_o),
      .t_sc_rst_i(t_sc_rst_i),
      .t_sc_rst_o(t_sc_rst_o),
      .t_sc_sync_i(t_sc_sync_i),
      .t_sc_sync_o(t_sc_sync_o),
      .t_sc_wr_i(t_sc_wr_i),
      .t_sc_wr_o(t_sc_wr_o),
      .t_sc_rd_o(t_sc_rd_o),
      .t_sc_rd_i(t_sc_rd_i),
      .t_srv_sr_rst_i(t_srv_sr_rst_i),
      .t_srv_sr_rst_o(t_srv_sr_rst_o),
      .t_srv_sr_clk_i(t_srv_sr_clk_i),
      .t_srv_sr_clk_o(t_srv_sr_clk_o),
      .t_srv_sr_sel_i(t_srv_sr_sel_i),
      .t_srv_sr_sel_o(t_srv_sr_sel_o),
      .t_srv_sr_ctr_i(t_srv_sr_ctr_i),
      .t_srv_sr_ctr_o(t_srv_sr_ctr_o),
      .t_srv_sr_data_from_lec_i(t_srv_sr_data_from_lec_i),
      .t_srv_sr_data_from_lec_o(t_srv_sr_data_from_lec_o),
      .t_srv_sr_data_from_rec_i(t_srv_sr_data_from_rec_i),
      .t_srv_sr_data_from_rec_o(t_srv_sr_data_from_rec_o),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon_io),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon_io),
      .b_sbb_clk_p_i(b_sbb_clk_p_i),
      .b_sbb_clk_n_i(b_sbb_clk_n_i),
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p_o),
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n_o),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),
      .b_sbb_addr_i(b_sbb_addr_i),
      .b_sbb_addr_o(b_sbb_addr_o),
      .b_sc_clk_i(b_sc_clk_i),
      .b_sc_clk_o(b_sc_clk_o),
      .b_sc_rst_i(b_sc_rst_i),
      .b_sc_rst_o(b_sc_rst_o),
      .b_sc_sync_i(b_sc_sync_i),
      .b_sc_sync_o(b_sc_sync_o),
      .b_sc_wr_i(b_sc_wr_i),
      .b_sc_wr_o(b_sc_wr_o),
      .b_sc_rd_o(b_sc_rd_o),
      .b_sc_rd_i(b_sc_rd_i),
      .b_srv_sr_rst_i(b_srv_sr_rst_i),
      .b_srv_sr_rst_o(b_srv_sr_rst_o),
      .b_srv_sr_clk_i(b_srv_sr_clk_i),
      .b_srv_sr_clk_o(b_srv_sr_clk_o),
      .b_srv_sr_ctr_i(b_srv_sr_ctr_i),
      .b_srv_sr_ctr_o(b_srv_sr_ctr_o),
      .b_srv_sr_sel_i(b_srv_sr_sel_i),
      .b_srv_sr_sel_o(b_srv_sr_sel_o),
      .b_srv_sr_data_from_lec_i(b_srv_sr_data_from_lec_i),
      .b_srv_sr_data_from_lec_o(b_srv_sr_data_from_lec_o),
      .b_srv_sr_data_from_rec_i(b_srv_sr_data_from_rec_i),
      .b_srv_sr_data_from_rec_o(b_srv_sr_data_from_rec_o),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon_io),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon_io)
  );

  initial begin
    tb_tile_rx_rst   = 1'b1;
    sbb_addr         = 5'b1_0000;
    tx_data          = 1'b0;
    sc_rst           = 1'b0;
    sc_wr            = 1'b0;
    sc_rd            = 1'b0;
    sr_rst           = 1'b0;
    sr_clk           = 1'b0;
    sr_ctr           = 2'b00;
    sr_sel           = 1'b0;
    sr_data_from_lec = 1'b0;
    sr_data_from_rec = 1'b0;

    repeat (2) @(posedge clk2M5);
    sc_rst = 1'b1;
    sr_rst = 1'b1;

    repeat (2) @(posedge clk2M5);
    sc_rst = 1'b0;
    sr_rst = 1'b0;

    // random stimuli, rely on assertions for correct signal propagation
    repeat (50) begin
      @(posedge clk2M5) begin
        sbb_addr         = $urandom_range(0, 29);
        sc_rst           = $urandom();
        sc_wr            = $urandom();
        sc_rd            = $urandom();
        sr_rst           = $urandom();
        sr_clk           = $urandom();
        sr_ctr           = {2{$urandom()}};
        sr_sel           = $urandom();
        sr_data_from_lec = $urandom();
        sr_data_from_rec = $urandom();
        tx_data          = {72{$urandom()}};
      end
    end

    // ///////////////////////////////////////////////////////////////
    // reset everything
    @(posedge clk2M5);
    tb_tile_rx_rst   = 1'b0;
    sbb_addr         = 5'b1_0000;
    tx_data          = 1'b0;
    sc_rst           = 1'b0;
    sc_wr            = 1'b0;
    sc_rd            = 1'b0;
    sr_rst           = 1'b0;
    sr_clk           = 1'b0;
    sr_ctr           = 2'b00;
    sr_sel           = 1'b0;
    sr_data_from_lec = 1'b0;
    sr_data_from_rec = 1'b0;

    repeat (2) @(posedge clk2M5);
    sc_rst = 1'b1;
    sr_rst = 1'b1;

    repeat (2) @(posedge clk2M5);
    sc_rst = 1'b0;
    sr_rst = 1'b0;

    repeat (2) @(posedge clk2M5);
    tb_tile_rx_rst = 1'b0;
    // ///////////////////////////////////////////////////////////////

    repeat (20) @(posedge clk2M5);
    $finish();

  end

  // tile receivers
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

  // assertions to check signal propagation
  property a_signal_propagation(clk, a, b);
    @(posedge clk) ($rose(
        a
    ) || $fell(
        a
    ) || $stable(
        a
    )) |-> ##[0:5] (a === b);
  endproperty
  property a_addr_incr(clk, a, b);
    @(posedge clk) ($rose(
        a
    ) || $fell(
        a
    ) || $stable(
        a
    )) |-> ##[0:5] (a + 2 === b);
  endproperty
  assert property (a_addr_incr(t_sc_clk_i, t_sbb_addr_i, t_sbb_addr_o))
  else $display("assertion failed: t_sbb_addr");
  assert property (a_signal_propagation(t_sc_clk_i, t_sc_clk_i, t_sc_clk_o))
  else $display("assertion failed: t_sc_clk");
  assert property (a_signal_propagation(t_sc_clk_i, t_sc_rst_i, t_sc_rst_o))
  else $display("assertion failed: t_sc_rst");
  assert property (a_signal_propagation(t_sc_clk_i, t_sc_sync_i, t_sc_sync_o))
  else $display("assertion failed: t_sc_sync");
  assert property (a_signal_propagation(t_sc_clk_i, t_sc_wr_i, t_sc_wr_o))
  else $display("assertion failed: t_sc_wr");
  assert property (a_signal_propagation(t_srv_sr_clk_i, t_srv_sr_rst_i, t_srv_sr_rst_o))
  else $display("assertion failed: t_srv_sr_rst");
  assert property (a_signal_propagation(t_srv_sr_clk_i, t_srv_sr_clk_i, t_srv_sr_clk_o))
  else $display("assertion failed: t_srv_sr_clk");
  assert property (a_signal_propagation(t_srv_sr_clk_i, t_srv_sr_sel_i, t_srv_sr_sel_o))
  else $display("assertion failed: t_srv_sr_sel");
  assert property (a_signal_propagation(t_srv_sr_clk_i, t_srv_sr_ctr_i, t_srv_sr_ctr_o))
  else $display("assertion failed: t_srv_sr_ctr");
  assert property (a_signal_propagation(t_srv_sr_clk_i, t_srv_sr_ctr_i, t_srv_sr_ctr_o))
  else $display("assertion failed: t_srv_sr_ctr");

  assert property (a_addr_incr(b_sc_clk_i, b_sbb_addr_i, b_sbb_addr_o))
  else $display("assertion failed: b_sbb_addr");
  assert property (a_signal_propagation(b_sc_clk_i, b_sc_clk_i, b_sc_clk_o))
  else $display("assertion failed: b_sc_clk");
  assert property (a_signal_propagation(b_sc_clk_i, b_sc_rst_i, b_sc_rst_o))
  else $display("assertion failed: b_sc_rst");
  assert property (a_signal_propagation(b_sc_clk_i, b_sc_sync_i, b_sc_sync_o))
  else $display("assertion failed: b_sc_sync");
  assert property (a_signal_propagation(b_sc_clk_i, b_sc_wr_i, b_sc_wr_o))
  else $display("assertion failed: b_sc_wr");
  assert property (a_signal_propagation(b_srv_sr_clk_i, b_srv_sr_rst_i, b_srv_sr_rst_o))
  else $display("assertion failed: b_srv_sr_rst");
  assert property (a_signal_propagation(b_srv_sr_clk_i, b_srv_sr_clk_i, b_srv_sr_clk_o))
  else $display("assertion failed: b_srv_sr_clk");
  assert property (a_signal_propagation(b_srv_sr_clk_i, b_srv_sr_sel_i, b_srv_sr_sel_o))
  else $display("assertion failed: b_srv_sr_sel");
  assert property (a_signal_propagation(b_srv_sr_clk_i, b_srv_sr_ctr_i, b_srv_sr_ctr_o))
  else $display("assertion failed: b_srv_sr_ctr");
  assert property (a_signal_propagation(b_srv_sr_clk_i, b_srv_sr_ctr_i, b_srv_sr_ctr_o))
  else $display("assertion failed: b_srv_sr_ctr");


endmodule
