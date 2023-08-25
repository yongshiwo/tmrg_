`timescale 1 fs / 1 fs

module testbench;

  // base clk
  reg clk40M;
  initial clk40M = 0;
  localparam ClkPer40MFs = 25_000_000;
  always #(ClkPer40MFs / 2) clk40M = !clk40M;

  // tx - clkgen
  wire tb_tx_clk40M;
  wire tb_tx_clk80M;
  wire tb_tx_clk160M;
  wire tb_tx_clk320M;
  wire tb_tx_clk640M;
  wire tb_tx_clk1G28M;
  wire tb_tx_clk2G56M;
  wire tb_tx_clk5G12;
  wire tb_tx_clk10G24;
  poorsman_pll tb_tx_pll (
      .clk_i(clk40M),
      .skip_cycle(1'b0),
      .clk40M_o(tb_tx_clk40M),
      .clk80M_o(tb_tx_clk80M),
      .clk160M_o(tb_tx_clk160M),
      .clk320M_o(tb_tx_clk320M),
      .clk640M_o(tb_tx_clk640M),
      .clk1G28M_o(tb_tx_clk1G28M),
      .clk2G56M_o(tb_tx_clk2G56M),
      .clk5G12_o(tb_tx_clk5G12),
      .clk10G24_o(tb_tx_clk10G24)
  );

  // rx - clkgen
  reg skip_cycle;
  initial skip_cycle = 0;
  wire tb_rx_clk40M;
  wire tb_rx_clk80M;
  wire tb_rx_clk160M;
  wire tb_rx_clk320M;
  wire tb_rx_clk640M;
  wire tb_rx_clk1G28M;
  wire tb_rx_clk2G56M;
  wire tb_rx_clk5G12;
  wire tb_rx_clk10G24;
  poorsman_pll tb_rx_pll (
      .clk_i(clk40M),
      .skip_cycle(skip_cycle),
      .clk40M_o(tb_rx_clk40M),
      .clk80M_o(tb_rx_clk80M),
      .clk160M_o(tb_rx_clk160M),
      .clk320M_o(tb_rx_clk320M),
      .clk640M_o(tb_rx_clk640M),
      .clk1G28M_o(tb_rx_clk1G28M),
      .clk2G56M_o(tb_rx_clk2G56M),
      .clk5G12_o(tb_rx_clk5G12),
      .clk10G24_o(tb_rx_clk10G24)
  );

  // data
  reg [31:0] data_32b_320M_i;
  reg [31:0] data_32b_320M_i_old[5];
  reg rst;
  reg [5:0] dll_lock_threshold_i;
  reg [1:0] dll_confirm_count_select_i;
  wire dll_lock_o;
  reg startup_enable_i;
  wire data_out_o;
  wire data_out_bar_o;

  gwt_psi_wrapper gwt_psi_wrapper (
      .clk_gwt_psi_ref_40M_i     (clk40M),                      // 40M reference for GWT serializer
      .clk_fifo_wr_320M_i        (tb_tx_clk320M),               // fifo write clk at 320M
      .data_32b_320M_i           (data_32b_320M_i),             // fifo data to be written
      .reset_digital_i           (rst),
      .reset_fifo_i              (rst),
      .reset_analog_core_i       (rst),
      .gwt_psi_enable            (1'b1),
      .dll_lock_threshold_i      (dll_lock_threshold_i),
      .dll_confirm_count_select_i(dll_confirm_count_select_i),
      .dll_lock_o                (dll_lock_o),
      .startup_enable_i          (startup_enable_i),
      .data_out_o                (data_out_o),
      .data_out_bar_o            (data_out_bar_o)
  );

  initial begin
    data_32b_320M_i = 0;
    rst = 0;
    dll_lock_threshold_i = 0;
    dll_confirm_count_select_i = 0;
    startup_enable_i = 0;

    repeat (10) @(negedge clk40M);
    rst = 0;
    dll_lock_threshold_i = 10;
    dll_confirm_count_select_i = 1;
    startup_enable_i = 1;

    repeat (10) @(negedge clk40M);
    rst = 1;

    repeat (128) begin
      repeat (1000) begin
        @(posedge tb_tx_clk320M);
        data_32b_320M_i_old[5] = data_32b_320M_i_old[4];
        data_32b_320M_i_old[4] = data_32b_320M_i_old[3];
        data_32b_320M_i_old[3] = data_32b_320M_i_old[2];
        data_32b_320M_i_old[2] = data_32b_320M_i_old[1];
        data_32b_320M_i_old[1] = data_32b_320M_i_old[0];
        data_32b_320M_i_old[0] = data_32b_320M_i;
        data_32b_320M_i = $urandom;
        @(posedge tb_tx_clk320M);
        data_32b_320M_i_old[5] = data_32b_320M_i_old[4];
        data_32b_320M_i_old[4] = data_32b_320M_i_old[3];
        data_32b_320M_i_old[3] = data_32b_320M_i_old[2];
        data_32b_320M_i_old[2] = data_32b_320M_i_old[1];
        data_32b_320M_i_old[1] = data_32b_320M_i_old[0];
        data_32b_320M_i_old[0] = data_32b_320M_i;
        data_32b_320M_i = 0;
        @(posedge tb_tx_clk320M);
        data_32b_320M_i_old[5] = data_32b_320M_i_old[4];
        data_32b_320M_i_old[4] = data_32b_320M_i_old[3];
        data_32b_320M_i_old[3] = data_32b_320M_i_old[2];
        data_32b_320M_i_old[2] = data_32b_320M_i_old[1];
        data_32b_320M_i_old[1] = data_32b_320M_i_old[0];
        data_32b_320M_i_old[0] = data_32b_320M_i;
        data_32b_320M_i = 0;
        @(posedge tb_tx_clk320M);
        data_32b_320M_i_old[5] = data_32b_320M_i_old[4];
        data_32b_320M_i_old[4] = data_32b_320M_i_old[3];
        data_32b_320M_i_old[3] = data_32b_320M_i_old[2];
        data_32b_320M_i_old[2] = data_32b_320M_i_old[1];
        data_32b_320M_i_old[1] = data_32b_320M_i_old[0];
        data_32b_320M_i_old[0] = data_32b_320M_i;
        data_32b_320M_i = 0;
        @(posedge tb_tx_clk320M);
        data_32b_320M_i_old[5] = data_32b_320M_i_old[4];
        data_32b_320M_i_old[4] = data_32b_320M_i_old[3];
        data_32b_320M_i_old[3] = data_32b_320M_i_old[2];
        data_32b_320M_i_old[2] = data_32b_320M_i_old[1];
        data_32b_320M_i_old[1] = data_32b_320M_i_old[0];
        data_32b_320M_i_old[0] = data_32b_320M_i;
        data_32b_320M_i = 0;
      end
      @(negedge tb_rx_clk10G24);
      skip_cycle = 1;
      @(negedge tb_rx_clk10G24);
      skip_cycle = 0;
    end
    $finish();
  end

  // Deserializer
  reg [31:0] tb_rx_data_32b_320M;
  reg [31:0] tb_rx_data_32b_320M_des;
  reg [1:0] tb_load_;
  reg tb_load;
  always @(negedge tb_rx_clk10G24) begin
    tb_rx_data_32b_320M <= {tb_rx_data_32b_320M, data_out_o};
  end
  always @(posedge tb_rx_clk10G24) begin
    tb_load_ <= {tb_load_, tb_rx_clk320M};
    tb_load <= tb_load_[0] & ~tb_load_[1];
    tb_rx_data_32b_320M_des <= tb_load ? tb_rx_data_32b_320M : tb_rx_data_32b_320M_des;
  end

  wire [5:0] ok;
  assign ok[0] = tb_rx_data_32b_320M_des == data_32b_320M_i_old[0];
  assign ok[1] = tb_rx_data_32b_320M_des == data_32b_320M_i_old[1];
  assign ok[2] = tb_rx_data_32b_320M_des == data_32b_320M_i_old[2];
  assign ok[3] = tb_rx_data_32b_320M_des == data_32b_320M_i_old[3];
  assign ok[4] = tb_rx_data_32b_320M_des == data_32b_320M_i_old[4];
endmodule
