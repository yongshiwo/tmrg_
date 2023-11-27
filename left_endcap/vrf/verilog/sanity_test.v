/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/08/07 Piotr Dorosz    : Created sanity check testbench                     *
 *                                                                                  *
 ***********************************************************************************/

`timescale 1 fs / 1 fs

// verilog_lint: waive-start module-filename

module sanity_test;

  parameter ClkPeriod40 = 25_000_000;
  reg clk40, clk80, clk160, clk320, clk5G12, clk10G24;
  wire clk320_n;
  assign clk320_n = !clk320;
  reg clk160sr;
  reg rst;
  wire rst_b, rst_b_n;
  assign rst_b   = !rst;
  assign rst_b_n = rst;
  wire [143:0] data_from_rsu, data_from_rsu_n;
  assign data_from_rsu_n = ~data_from_rsu;
  wire [  7:0] data_off_chip;
  wire [  7:0] data_off_chip_n;
  reg  [143:0] channel_locked;

  reg tb_PMWR_p, tb_PMWR_n;
  wire tb_PMRD_p, tb_PMRD_n;
  reg tb_SYNC_p, tb_SYNC_n;
  reg tb_SCWR_p, tb_SCWR_n;
  wire tb_SCRD_p, tb_SCRD_n;
  wire [4:0] tb_t_sbb_addr_p, tb_t_sbb_addr_n;
  wire tb_t_sbb_clk_p, tb_t_sbb_clk_n;
  wire tb_t_sbb_rst_bar_p, tb_t_sbb_rst_bar_n;
  wire tb_t_sbb_sync_p, tb_t_sbb_sync_n;
  wire tb_t_sbb_scwr_p, tb_t_sbb_scwr_n;
  reg tb_t_sbb_scrd_p, tb_t_sbb_scrd_n;

  reg tb_t_sbb_pmrd_p, tb_t_sbb_pmrd_n;
  wire [4:0] tb_b_sbb_addr_p, tb_b_sbb_addr_n;
  wire tb_b_sbb_clk_p, tb_b_sbb_clk_n;
  wire tb_b_sbb_rst_bar_p, tb_b_sbb_rst_bar_n;
  wire tb_b_sbb_sync_p, tb_b_sbb_sync_n;
  wire tb_b_sbb_scwr_p, tb_b_sbb_scwr_n;
  reg tb_b_sbb_scrd_p, tb_b_sbb_scrd_n;
  wire tb_b_sbb_pmclk_p, tb_b_sbb_pmclk_n;
  wire tb_b_sbb_pmrstb_p, tb_b_sbb_pmrstb_n;
  wire tb_b_sbb_pmwr_p, tb_b_sbb_pmwr_n;
  reg tb_b_sbb_pmrd_p, tb_b_sbb_pmrd_n;

  wire t_pm_sc_rst_o;
  wire t_pm_sc_clk_o;
  wire [1:0] t_pm_sc_ctr_o;
  wire t_pm_sc_data_from_lec_side_o;
  wire t_pm_sc_data_from_rec_side_i;
  wire t_ubias_mon_volt_mon_io;
  wire t_ubias_mon_curr_mon_io;
  wire b_pm_sc_rst_o;
  wire b_pm_sc_clk_o;
  wire [1:0] b_pm_sc_ctr_o;
  wire b_pm_sc_data_from_lec_side_o;
  wire b_pm_sc_data_from_rec_side_i;
  wire b_ubias_mon_volt_mon_io;
  wire b_ubias_mon_curr_mon_io;

  reg data_for_man_enc;
  always @(*) begin
    tb_PMWR_n <= ~tb_PMWR_p;
    tb_SCWR_n <= ~tb_SCWR_p;
    tb_SYNC_n <= ~tb_SYNC_p;
    tb_t_sbb_scrd_n <= ~tb_t_sbb_scrd_p;
    tb_t_sbb_pmrd_n <= ~tb_t_sbb_pmrd_p;
    tb_b_sbb_scrd_n <= ~tb_b_sbb_scrd_p;
    tb_b_sbb_pmrd_n <= ~tb_b_sbb_pmrd_p;

    tb_SCWR_p <= #data_for_man_enc ^clk40;
    tb_PMWR_p <= #data_for_man_enc ^clk40;
  end

  always @(posedge clk40) begin
    if (rst) begin
      data_for_man_enc <= 0;
    end else begin
      data_for_man_enc <= ~data_for_man_enc;
    end
  end

  //serializers
  parameter IdleWord = 8'hA5;
  parameter WordWidth = 8;
  reg [3:0] ser_data_in[144];
  wire [95:0] ser_data_grouped[8];
  wire [95:0] data_grouped[8];
  wire [5:0] cnt_sr[144];

  // deserializer
  parameter FEC12WIDTH = 128;
  wire [7:0] data_avail;

  // prbs
  reg [143:0] prbs_on_sr;
  reg [143:0] prbs_valid;
  wire [7:0] prbs_word[144];

  integer j;
  genvar i;
  generate
    for (i = 0; i < 144; i = i + 1) begin : g_sr
      tb_lec_serializer #(
          .WordWidth(WordWidth),
          .IdleWord (IdleWord)
      ) sr (
          .clk_160_i(clk160sr),
          .rst_i(rst),
          .prbs_on_i(prbs_on_sr[i]),
          .prbs_word_i(prbs_word[i]),
          .channel_locked_i(channel_locked[i]),
          .data_i({ser_data_in[i], ser_data_in[i]}),
          .data_o(data_from_rsu[i]),
          .cnt_o(cnt_sr[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 144; i = i + 1) begin : g_prbs
      tb_lec_prbs_gen prbs_gen (
          .clk_i(clk160sr),
          .rst_i(rst),
          .prbs_on_i(prbs_on_sr[i]),
          .cnt_i(cnt_sr[i]),
          .prbs_o(prbs_word[i])
      );
    end
  endgenerate

`ifdef LECFP
  lecfp
`else
  lec
`endif
 dut (
      .HSDATATOP_p_o(data_off_chip[7:4]),
      .HSDATATOP_n_o(data_off_chip_n[7:4]),
      .PMWR_p_i(tb_PMWR_p),
      .PMWR_n_i(tb_PMWR_n),
      .PMRD_p_o(tb_PMRD_p),
      .PMRD_n_o(tb_PMRD_n),
      .GCLK_p_i(clk320),
      .GCLK_n_i(clk320_n),
      .GRSTB_p_i(rst_b),
      .GRSTB_n_i(rst_b_n),
      .SYNC_p_i(tb_SYNC_p),
      .SYNC_n_i(tb_SYNC_n),
      .SCWR_p_i(tb_SCWR_p),
      .SCWR_n_i(tb_SCWR_n),
      .SCRD_p_o(tb_SCRD_p),
      .SCRD_n_o(tb_SCRD_n),
      .HSDATABOT_p_o(data_off_chip[3:0]),
      .HSDATABOT_n_o(data_off_chip_n[3:0]),

      // top mosaix connections
      .t_sbb_addr_p_o(tb_t_sbb_addr_p),
      .t_sbb_addr_n_o(tb_t_sbb_addr_n),
      .t_sbb_clk_p_o(tb_t_sbb_clk_p),
      .t_sbb_clk_n_o(tb_t_sbb_clk_n),
      .t_sbb_rst_bar_p_o(tb_t_sbb_rst_bar_p),
      .t_sbb_rst_bar_n_o(tb_t_sbb_rst_bar_n),
      .t_sbb_sync_p_o(tb_t_sbb_sync_p),
      .t_sbb_sync_n_o(tb_t_sbb_sync_n),
      .t_sbb_scwr_p_o(tb_t_sbb_scwr_p),
      .t_sbb_scwr_n_o(tb_t_sbb_scwr_n),
      .t_sbb_scrd_p_i(tb_t_sbb_scrd_p),
      .t_sbb_scrd_n_i(tb_t_sbb_scrd_n),
      .t_sbb_tx_data_p_i(data_from_rsu[143:72]),
      .t_sbb_tx_data_n_i(data_from_rsu_n[143:72]),
      .t_pm_sc_rst_o(),
      .t_pm_sc_clk_o(),
      .t_pm_sc_ctr_o(),
      .t_pm_sc_data_from_lec_side_o(),
      .t_pm_sc_data_from_rec_side_i(),
      .t_ubias_mon_volt_mon_io(),
      .t_ubias_mon_curr_mon_io(),

      // bottom mosaix connections
      .b_sbb_addr_p_o(tb_b_sbb_addr_p),
      .b_sbb_addr_n_o(tb_b_sbb_addr_n),
      .b_sbb_clk_p_o(tb_b_sbb_clk_p),
      .b_sbb_clk_n_o(tb_b_sbb_clk_n),
      .b_sbb_rst_bar_p_o(tb_b_sbb_rst_bar_p),
      .b_sbb_rst_bar_n_o(tb_b_sbb_rst_bar_n),
      .b_sbb_sync_p_o(tb_b_sbb_sync_p),
      .b_sbb_sync_n_o(tb_b_sbb_sync_n),
      .b_sbb_scwr_p_o(tb_b_sbb_scwr_p),
      .b_sbb_scwr_n_o(tb_b_sbb_scwr_n),
      .b_sbb_scrd_p_i(tb_b_sbb_scrd_p),
      .b_sbb_scrd_n_i(tb_b_sbb_scrd_n),
      .b_sbb_tx_data_p_i(data_from_rsu[71:0]),
      .b_sbb_tx_data_n_i(data_from_rsu_n[71:0]),
      .b_pm_sc_rst_o(),
      .b_pm_sc_clk_o(),
      .b_pm_sc_ctr_o(),
      .b_pm_sc_data_from_lec_side_o(),
      .b_pm_sc_data_from_rec_side_i(),
      .b_ubias_mon_volt_mon_io(),
      .b_ubias_mon_curr_mon_io()

  );

  generate
    for (i = 0; i < 8; i = i + 1) begin : g_dsr
      tb_lec_deserializer #(
          .WordWidth(FEC12WIDTH)
      ) dsr (
          .clk_i(clk5G12),
          .rst_i(rst),
          .data_i(data_off_chip[i]),
          .data_word_i(ser_data_grouped[i]),
          .channel_locked_i(24'hFF_FFFF),
          .data_o(data_grouped[i]),
          .data_avail_o(data_avail[i])
      );
    end
  endgenerate

  always #(ClkPeriod40 / 2) clk40 = !clk40;
  always #(ClkPeriod40 / 4) clk80 = !clk80;
  always #(ClkPeriod40 / 8) clk160 = !clk160;
  always #(ClkPeriod40 / 16) clk320 = !clk320;
  always #(ClkPeriod40 / 256) clk5G12 = !clk5G12;
  always #(ClkPeriod40 / 512) clk10G24 = !clk10G24;

  initial begin
    clk160sr = 0;
    #1ns;
    forever begin
      #(ClkPeriod40 / 8) clk160sr = !clk160sr;
    end
  end

  initial begin

    tb_SYNC_p = 1;
    tb_t_sbb_scrd_p = 1;
    tb_t_sbb_pmrd_p = 1;
    tb_b_sbb_scrd_p = 1;
    tb_b_sbb_pmrd_p = 1;

    // data
    ser_data_in = {144{8'h44}};
    prbs_on_sr = 144'h0000_0000_0000_0000_0000_0000_0000_0000_0000;

    clk40 = 0;  // when starts from "1", pll in gwt-psi does not start (to be investigated)
    clk80 = 0;
    clk160 = 0;
    clk320 = 0;
    clk5G12 = 0;
    clk10G24 = 0;
    channel_locked = 144'd0;

    rst = 1;

    tb_t_sbb_scrd_p = 0;
    tb_b_sbb_scrd_p = 0;

    #100ns;
    rst = 0;

`ifndef COMPLETE_SIM
    fork
      @(posedge dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.rst_ref_i) begin
        #100ns;
        // reducing simulation time by getting an instant pll lock
        force dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[6].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[6].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[7].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[7].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
      end
    join
    fork
      @(posedge dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.rst_dll_i) begin
        #100ns;
        // reducing simulation time by getting an instant dll lock
        force dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[6].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[6].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
        force dut.lec_core_inst.gen_hsch[7].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_dll_w = dut.lec_core_inst.gen_hsch[7].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_dll_w;
      end
    join
    #3us;
`else
    #25us;
`endif

    $display("Test PASSED");
    $finish;
  end

  initial begin
`ifndef COMPLETE_SIM
    #5us;
`else
    #30us;
`endif
    $error("Timeout");
    $finish;
  end

  // checking if all enabled channels send data
  property data_avail_prop(clk_i, signal_o);
    @(posedge clk_i) (##[1:5_000] signal_o);
  endproperty


  generate
    for (genvar i = 0; i < 8; i++) begin : g_data_avail
      initial begin
`ifndef COMPLETE_SIM
        #2us;
`else
        #20us;
`endif
        assert property (data_avail_prop(clk5G12, data_off_chip[i]))
        else $error("No data CH%d", i);
      end
    end
  endgenerate

  generate
    for (genvar i = 0; i < 8; i++) begin : g_n_data_avail
      initial begin
`ifndef COMPLETE_SIM
        #2us;
`else
        #20us;
`endif
        assert property (data_avail_prop(clk5G12, !data_off_chip_n[i]))
        else $error("No n_data CH%d", i);
      end
    end
  endgenerate


  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("lecTMR.sdf", dutTMR,, "sdf.log", "MINIMUM");
`else
  $sdf_annotate("lec.sdf", dut,, "sdf.log", "MINIMUM");
`endif
`endif

  // - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -
`ifdef VCD
`ifdef TMR
  initial begin
    $dumpfile("lecTMR.vcd");
    $dumpvars(0, lecTMR);
  end
`else
  initial begin
    $dumpfile("lec.vcd");
    $dumpvars(0, lec);
  end
`endif
`endif

  assign ser_data_grouped[5] = {
    ser_data_in[143][3:0],
    ser_data_in[142][3:0],
    ser_data_in[141][3:0],
    ser_data_in[140][3:0],
    ser_data_in[139][3:0],
    ser_data_in[138][3:0],
    ser_data_in[137][3:0],
    ser_data_in[136][3:0],
    ser_data_in[135][3:0],
    ser_data_in[134][3:0],
    ser_data_in[133][3:0],
    ser_data_in[132][3:0],
    ser_data_in[131][3:0],
    ser_data_in[130][3:0],
    ser_data_in[129][3:0],
    ser_data_in[128][3:0],
    ser_data_in[127][3:0],
    ser_data_in[126][3:0],
    ser_data_in[125][3:0],
    ser_data_in[124][3:0],
    ser_data_in[123][3:0],
    ser_data_in[122][3:0],
    ser_data_in[121][3:0],
    ser_data_in[120][3:0]
  };

  assign ser_data_grouped[4] = {
    ser_data_in[119][3:0],
    ser_data_in[118][3:0],
    ser_data_in[117][3:0],
    ser_data_in[116][3:0],
    ser_data_in[115][3:0],
    ser_data_in[114][3:0],
    ser_data_in[113][3:0],
    ser_data_in[112][3:0],
    ser_data_in[111][3:0],
    ser_data_in[110][3:0],
    ser_data_in[109][3:0],
    ser_data_in[108][3:0],
    ser_data_in[107][3:0],
    ser_data_in[106][3:0],
    ser_data_in[105][3:0],
    ser_data_in[104][3:0],
    ser_data_in[103][3:0],
    ser_data_in[102][3:0],
    ser_data_in[101][3:0],
    ser_data_in[100][3:0],
    ser_data_in[99][3:0],
    ser_data_in[98][3:0],
    ser_data_in[97][3:0],
    ser_data_in[96][3:0]
  };

  assign ser_data_grouped[3] = {
    ser_data_in[95][3:0],
    ser_data_in[94][3:0],
    ser_data_in[93][3:0],
    ser_data_in[92][3:0],
    ser_data_in[91][3:0],
    ser_data_in[90][3:0],
    ser_data_in[89][3:0],
    ser_data_in[88][3:0],
    ser_data_in[87][3:0],
    ser_data_in[86][3:0],
    ser_data_in[85][3:0],
    ser_data_in[84][3:0],
    ser_data_in[83][3:0],
    ser_data_in[82][3:0],
    ser_data_in[81][3:0],
    ser_data_in[80][3:0],
    ser_data_in[79][3:0],
    ser_data_in[78][3:0],
    ser_data_in[77][3:0],
    ser_data_in[76][3:0],
    ser_data_in[75][3:0],
    ser_data_in[74][3:0],
    ser_data_in[73][3:0],
    ser_data_in[72][3:0]
  };

  assign ser_data_grouped[2] = {
    ser_data_in[71][3:0],
    ser_data_in[70][3:0],
    ser_data_in[69][3:0],
    ser_data_in[68][3:0],
    ser_data_in[67][3:0],
    ser_data_in[66][3:0],
    ser_data_in[65][3:0],
    ser_data_in[64][3:0],
    ser_data_in[63][3:0],
    ser_data_in[62][3:0],
    ser_data_in[61][3:0],
    ser_data_in[60][3:0],
    ser_data_in[59][3:0],
    ser_data_in[58][3:0],
    ser_data_in[57][3:0],
    ser_data_in[56][3:0],
    ser_data_in[55][3:0],
    ser_data_in[54][3:0],
    ser_data_in[53][3:0],
    ser_data_in[52][3:0],
    ser_data_in[51][3:0],
    ser_data_in[50][3:0],
    ser_data_in[49][3:0],
    ser_data_in[48][3:0]
  };

  assign ser_data_grouped[1] = {
    ser_data_in[47][3:0],
    ser_data_in[46][3:0],
    ser_data_in[45][3:0],
    ser_data_in[44][3:0],
    ser_data_in[43][3:0],
    ser_data_in[42][3:0],
    ser_data_in[41][3:0],
    ser_data_in[40][3:0],
    ser_data_in[39][3:0],
    ser_data_in[38][3:0],
    ser_data_in[37][3:0],
    ser_data_in[36][3:0],
    ser_data_in[35][3:0],
    ser_data_in[34][3:0],
    ser_data_in[33][3:0],
    ser_data_in[32][3:0],
    ser_data_in[31][3:0],
    ser_data_in[30][3:0],
    ser_data_in[29][3:0],
    ser_data_in[28][3:0],
    ser_data_in[27][3:0],
    ser_data_in[26][3:0],
    ser_data_in[25][3:0],
    ser_data_in[24][3:0]
  };

  assign ser_data_grouped[0] = {
    ser_data_in[23][3:0],
    ser_data_in[22][3:0],
    ser_data_in[21][3:0],
    ser_data_in[20][3:0],
    ser_data_in[19][3:0],
    ser_data_in[18][3:0],
    ser_data_in[17][3:0],
    ser_data_in[16][3:0],
    ser_data_in[15][3:0],
    ser_data_in[14][3:0],
    ser_data_in[13][3:0],
    ser_data_in[12][3:0],
    ser_data_in[11][3:0],
    ser_data_in[10][3:0],
    ser_data_in[9][3:0],
    ser_data_in[8][3:0],
    ser_data_in[7][3:0],
    ser_data_in[6][3:0],
    ser_data_in[5][3:0],
    ser_data_in[4][3:0],
    ser_data_in[3][3:0],
    ser_data_in[2][3:0],
    ser_data_in[1][3:0],
    ser_data_in[0][3:0]
  };

endmodule

module tb_lec_serializer #(
    parameter WordWidth = 8,
    parameter IdleWord  = 8'hA5
) (
    input wire clk_160_i,
    input wire rst_i,
    input wire channel_locked_i,
    input wire prbs_on_i,
    input wire [WordWidth-1:0] prbs_word_i,
    input wire [WordWidth-1:0] data_i,
    output wire data_o,
    output wire [5:0] cnt_o
);

  //real variable_delay = $dist_uniform(1,0,100);
  integer random_delay;

  reg [WordWidth-1:0] data_d = 0;
  reg [WordWidth-1:0] data_init = 0;
  assign data_o = data_d[WordWidth-1];
  reg [5:0] cnt = 0;
  assign cnt_o = cnt;

  always @(*) begin
    if (channel_locked_i) begin
      if (prbs_on_i) data_init <= prbs_word_i;
      else data_init <= data_i;
    end else data_init <= IdleWord;
  end

  always @(posedge clk_160_i) begin
    if (rst_i) begin
      data_d <= #1 0;
      cnt <= #1 0;
    end else begin
      random_delay = $urandom_range(100_000, 1_000_000);  // values in fs
      if (!cnt) begin
        data_d <= #random_delay data_init;
        cnt <= #random_delay cnt + 1;
      end else if (cnt < WordWidth - 1) begin
        data_d <= #random_delay{data_d[WordWidth-2:0], 1'b0};
        cnt <= #random_delay cnt + 1;
      end else begin
        cnt <= #random_delay 0;
        data_d <= #random_delay{data_d[WordWidth-2:0], 1'b0};
      end
    end
  end
endmodule

module tb_lec_prbs_gen #(
) (
    input wire clk_i,
    input wire rst_i,
    input wire prbs_on_i,
    output wire [5:0] cnt_i,
    output wire [7:0] prbs_o
);

  reg [7:0] prbs;
  assign prbs_o = prbs;

  always @(posedge clk_i) begin
    if (rst_i || !prbs_on_i) prbs <= #1{8'b11111111};
    else if (cnt_i != 0) prbs <= #1 prbs;
    else prbs <= #1{prbs[6:0], prbs[7] ^ prbs[5] ^ prbs[4] ^ prbs[3]};
  end

endmodule

module tb_lec_deserializer #(
    parameter WordWidth = 128
) (
    input wire clk_i,
    input wire rst_i,
    input wire data_i,
    input wire [95:0] data_word_i,
    input wire [23:0] channel_locked_i,
    output wire [95:0] data_o,
    output wire data_avail_o
);

  reg [WordWidth-1:0] data_d = 0, data_d_next;
  reg data_avail_d = 0;
  reg [WordWidth-1:0] fec_word_decoded;
  reg fec_match;
  reg [3:0] data_per_channel[24];
  reg [15:0] data_per_channel_16b[24];
  reg [15:0] data_per_channel_16b_fix[24];
  reg [95:0] data_per_channel_16b_fix_grouped;

  integer i;

  assign data_o = data_per_channel_16b_fix_grouped;
  assign data_avail_o = data_avail_d;

  //De-serializer
  always @(*) begin
    data_d_next = {data_i, data_d[WordWidth-1:1]};
    fec_word_decoded = fec_decoded(data_d);
  end

  always @(posedge clk_i) begin
    if (rst_i) data_d <= #1{WordWidth{1'b0}};
    else data_d <= #1 data_d_next;
  end

  //Identifying FEC frames:
  //fec_word = {
  //  2'b10,  // Header
  //  2'b11,  // txIC
  //  2'b11,  // txEC
  //  2'b00,
  //  data[95:0], // 24ch x 4bits
  //  {24{1'b0}}
  //};
  always @(posedge clk_i) begin
    if (rst_i) begin
      fec_match <= #1 0;
      data_per_channel <= #1{24{4'd0}};
      data_per_channel_16b <= #1{24{16'd0}};
    end else if ((fec_word_decoded[127:120] == 8'b1011_1100) && (fec_word_decoded[23:0] == 24'h00_0000))
      //end else if ((fec_word_decoded[127:120] == 8'b1011_1111) && (fec_word_decoded[23:0] == 24'h00_0000))
      fec_match <= #1 1;
    else fec_match <= #1 0;
  end

  always @(*) begin
    if ((fec_word_decoded[127:120] == 8'b1011_1100) && (fec_word_decoded[23:0] == 24'h00_0000)) begin
      for (i = 0; i < 24; i = i + 1) begin
        data_per_channel[i] <= #1 fec_word_decoded[24+(4*(i))+:4];
      end
    end
  end

  //Forming 16bits word
  always @(posedge clk_i) begin
    if (fec_match) begin
      for (i = 0; i < 24; i = i + 1) begin
        data_per_channel_16b[i] <= #1{data_per_channel[i], data_per_channel_16b[i][15:4]};
      end
    end
  end

  //Correcting the bit placement if it is skewed within a word
  always @(*) begin
    for (i = 0; i < 24; i = i + 1) begin
      if (data_per_channel_16b[i] == {4{data_word_i[4*(i)+:4]}}) begin
        data_per_channel_16b_fix[i] = data_per_channel_16b[i];
        data_avail_d <= #1 1;
      end else if (data_per_channel_16b[i] == {data_word_i[4*(i)+:1], {3{data_word_i[4*(i)+:4]}},data_word_i[4*(i)+:3]}) begin
        data_per_channel_16b_fix[i] = {data_per_channel_16b[i][14:0], data_per_channel_16b[i][15]};
        data_avail_d <= #1 1;
      end else if (data_per_channel_16b[i] == {data_word_i[4*(i)+:2], {3{data_word_i[4*(i)+:4]}} ,data_word_i[4*(i)+:2]}) begin
        data_per_channel_16b_fix[i] = {
          data_per_channel_16b[i][13:0], data_per_channel_16b[i][15:14]
        };
        data_avail_d <= #1 1;
      end else if (data_per_channel_16b[i] == {data_word_i[4*(i)+:3], {3{data_word_i[4*(i)+:4]}}, data_word_i[4*(i)+:1]}) begin
        data_per_channel_16b_fix[i] = {
          data_per_channel_16b[i][12:0], data_per_channel_16b[i][15:13]
        };
        data_avail_d <= #1 1;
      end else data_avail_d <= #1 0;
    end

    for (i = 0; i < 24; i = i + 1) begin
      data_per_channel_16b_fix_grouped[4*(i)+:4] = data_per_channel_16b_fix[i][3:0];
    end
  end

endmodule

function static [7:0] next_prbs;  // prbs word generator
  input [7:0] prbs_i;
  begin
    next_prbs = {prbs_i[6:0], prbs_i[7] ^ prbs_i[5] ^ prbs_i[4] ^ prbs_i[3]};
  end
endfunction

function static [127:0] fec_decoded;
  input [127:0] fec_word_encoded;
  begin
    fec_decoded = {
      fec_word_encoded[15],  //15
      fec_word_encoded[7],  //14
      fec_word_encoded[14],  //13
      fec_word_encoded[6],  //12
      fec_word_encoded[13],
      fec_word_encoded[5],
      fec_word_encoded[12],
      fec_word_encoded[4],
      fec_word_encoded[11],
      fec_word_encoded[3],
      fec_word_encoded[10],
      fec_word_encoded[2],
      fec_word_encoded[9],
      fec_word_encoded[1],  //2
      fec_word_encoded[8],  //1
      fec_word_encoded[0],  //0
      fec_word_encoded[31],  //31
      fec_word_encoded[23],  //30
      fec_word_encoded[30],  //29
      fec_word_encoded[22],  //28
      fec_word_encoded[29],
      fec_word_encoded[21],
      fec_word_encoded[28],
      fec_word_encoded[20],
      fec_word_encoded[27],
      fec_word_encoded[19],
      fec_word_encoded[26],
      fec_word_encoded[18],
      fec_word_encoded[25],
      fec_word_encoded[17],
      fec_word_encoded[24],
      fec_word_encoded[16],  //16
      fec_word_encoded[47],  //47
      fec_word_encoded[39],  //46
      fec_word_encoded[46],  //45
      fec_word_encoded[38],  //44
      fec_word_encoded[45],
      fec_word_encoded[37],
      fec_word_encoded[44],
      fec_word_encoded[36],
      fec_word_encoded[43],
      fec_word_encoded[35],
      fec_word_encoded[42],
      fec_word_encoded[34],
      fec_word_encoded[41],
      fec_word_encoded[33],
      fec_word_encoded[40],
      fec_word_encoded[32],  //32
      fec_word_encoded[63],  //63
      fec_word_encoded[55],  //62
      fec_word_encoded[62],  //61
      fec_word_encoded[54],  //60
      fec_word_encoded[61],
      fec_word_encoded[53],
      fec_word_encoded[60],
      fec_word_encoded[52],
      fec_word_encoded[59],
      fec_word_encoded[51],
      fec_word_encoded[58],
      fec_word_encoded[50],
      fec_word_encoded[57],
      fec_word_encoded[49],
      fec_word_encoded[56],
      fec_word_encoded[48],  //48
      fec_word_encoded[79],  //79
      fec_word_encoded[71],  //78
      fec_word_encoded[78],  //77
      fec_word_encoded[70],  //76
      fec_word_encoded[77],
      fec_word_encoded[69],
      fec_word_encoded[76],
      fec_word_encoded[68],
      fec_word_encoded[75],
      fec_word_encoded[67],  //70
      fec_word_encoded[74],
      fec_word_encoded[66],
      fec_word_encoded[73],
      fec_word_encoded[65],
      fec_word_encoded[72],  //65
      fec_word_encoded[64],  //64
      fec_word_encoded[95],  //95
      fec_word_encoded[87],  //94
      fec_word_encoded[94],  //93
      fec_word_encoded[86],  //92
      fec_word_encoded[93],  //91
      fec_word_encoded[85],  //90
      fec_word_encoded[92],  //89
      fec_word_encoded[84],  //88
      fec_word_encoded[91],
      fec_word_encoded[83],  //86
      fec_word_encoded[90],
      fec_word_encoded[82],  //84
      fec_word_encoded[89],
      fec_word_encoded[81],  //82
      fec_word_encoded[88],
      fec_word_encoded[80],  //80
      fec_word_encoded[111],  //111
      fec_word_encoded[103],  //110
      fec_word_encoded[110],  //109
      fec_word_encoded[102],  //108
      fec_word_encoded[109],  //107
      fec_word_encoded[101],  //106
      fec_word_encoded[108],  //105
      fec_word_encoded[100],  //104
      fec_word_encoded[107],  //103
      fec_word_encoded[99],  //102
      fec_word_encoded[106],  //101
      fec_word_encoded[98],  //100
      fec_word_encoded[105],  //99
      fec_word_encoded[97],  //98
      fec_word_encoded[104],  //97
      fec_word_encoded[96],  //96
      fec_word_encoded[127],  //127
      fec_word_encoded[119],  //126
      fec_word_encoded[126],  //125
      fec_word_encoded[118],  //124
      fec_word_encoded[125],  //123
      fec_word_encoded[117],  //122
      fec_word_encoded[124],  //121
      fec_word_encoded[116],  //120
      fec_word_encoded[123],  // 119
      fec_word_encoded[115],  //118
      fec_word_encoded[122],  //117
      fec_word_encoded[114],  //116
      fec_word_encoded[121],  //115
      fec_word_encoded[113],  //114
      fec_word_encoded[120],  //113
      fec_word_encoded[112]  //112
    };
  end
endfunction
