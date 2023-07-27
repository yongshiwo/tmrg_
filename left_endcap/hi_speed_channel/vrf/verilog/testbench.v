/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/07/06 Piotr Dorosz    : Created sanity check testbench                     *
 *  To be added:                                                                    *
 *              - currently only 4 bits from each channel are compared with reference
 *                this needs to be broaden to longer words                          *
 *              - data checking when not all channels are enabled                   *
 *              - data checking when fec, interleaving and scrambling are enabled   *
 *                                                                                  *
 ***********************************************************************************/

`timescale 1 fs / 1 fs

module testbench;

  parameter ClkPeriod40 = 25_000_000;

  reg clk40, clk80, clk160, clk320, clk5G12, clk10G24;
  reg clk160sr;
  reg rst;
  reg [1:0] track_mode;
  reg [23:0] enable_channel;
  reg [3:0] train_channel;
  wire [23:0] channel_locked;
  wire [23:0] data_from_rsu;
  wire data_off_chip;
  wire n_data_off_chip;
  reg [15:0] phase_set;
  reg uplink_scrambler_bypass;
  reg uplink_fec_bypass;
  reg uplink_interleaver_bypass;
  reg [3:0] uplink_test_pattern;
  reg [31:0] uplink_constant_test_pattern;
  reg [5:0] dll_lock_threshold;
  reg [1:0] dll_confirm_count_select;
  reg gwt_startup_enable;

  //serializers
  parameter IdleWord = 8'hA5;
  parameter WordWidth = 8;
  reg [WordWidth-1:0] ser_data_in[24];
  wire [23:0] ser_data_out;
  wire [5:0] cnt_sr[24];

  // deserializer
  parameter FEC12WIDTH = 128;
  reg [FEC12WIDTH-1:0] fec_word;
  reg [FEC12WIDTH-1:0] fec_word_encoded;
  wire [FEC12WIDTH-1:0] data_deserialized;
  wire data_avail;

  // prbs
  reg [3:0] prbs_cnt;
  reg [5:0] prbs_mode;
  reg [23:0] prbs_on_sr;
  reg [23:0] prbs_valid;
  wire [7:0] prbs_word[24];

  integer j;
  genvar i;
  generate
    for (i = 0; i < 24; i = i + 1) begin : g_sr
      serializer #(
          .WordWidth(WordWidth),
          .IdleWord (IdleWord)
      ) sr (
          .clk_160_i(clk160sr),
          .rst_i(rst),
          .prbs_on_i(prbs_on_sr[i]),
          .prbs_word_i(prbs_word[i]),
          .channel_locked_i(channel_locked[i]),
          .data_i(ser_data_in[i]),
          .data_o(ser_data_out[i]),
          .cnt_o(cnt_sr[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 24; i = i + 1) begin : g_prbs
      prbs_gen prbs_gen (
          .clk_i(clk160sr),
          .rst_i(rst),
          .prbs_on_i(prbs_on_sr[i]),
          .cnt_i(cnt_sr[i]),
          .prbs_o(prbs_word[i])
      );
    end
  endgenerate

  assign data_from_rsu = ser_data_out;

`ifdef TMR

`else
  hi_speed_ch hi_speed_ch (
      .clk_40fsm_i(clk40),
      .clk_40_i(clk40),
      .clk_80_i(clk80),
      .clk_160_i(clk160),
      .clk_320_i(clk320),
      .rst_i(rst),
      .data_i(data_from_rsu),
      .data_o(data_off_chip),
      .data_bar_o(n_data_off_chip),
      .sc_watchdog_enable_i(1'b1),
      .sc_wdg_count_o(),
      .sc_timeout_manager_enable_i(1'b1),
      .sc_timeout_count_dll_gwt_psi_i(5'b1_1110),
      .sc_timeout_count_dll_data_agg_i(8'b1111_1110),
      .sc_timeout_count_gwt_psi_o(),
      .sc_timeout_count_data_agg_o(),
      .sc_data_gating_enable_i(1'b1),
      .sc_enable_re_init_i(1'b1),
      .sc_enable_channel_i(enable_channel),
      .sc_track_mode_lr0_i(track_mode),
      .sc_track_mode_lr1_i(track_mode),
      .sc_track_mode_lr2_i(track_mode),
      .sc_track_mode_lr3_i(track_mode),
      .sc_track_mode_lr4_i(track_mode),
      .sc_track_mode_lr5_i(track_mode),
      .sc_train_channel_lr0_i(train_channel),
      .sc_train_channel_lr1_i(train_channel),
      .sc_train_channel_lr2_i(train_channel),
      .sc_train_channel_lr3_i(train_channel),
      .sc_train_channel_lr4_i(train_channel),
      .sc_train_channel_lr5_i(train_channel),
      .sc_phase_set_lr0_i(phase_set),
      .sc_phase_set_lr1_i(phase_set),
      .sc_phase_set_lr2_i(phase_set),
      .sc_phase_set_lr3_i(phase_set),
      .sc_phase_set_lr4_i(phase_set),
      .sc_phase_set_lr5_i(phase_set),
      .sc_phase_get_lr0_o(),
      .sc_phase_get_lr1_o(),
      .sc_phase_get_lr2_o(),
      .sc_phase_get_lr3_o(),
      .sc_phase_get_lr4_o(),
      .sc_phase_get_lr5_o(),
      .sc_channel_locked_o(channel_locked),
      .sc_uplink_scrambler_bypass_i(uplink_scrambler_bypass),
      .sc_uplink_scrambler_reset_i(rst),
      .sc_uplink_fec_bypass_i(uplink_fec_bypass),
      .sc_uplink_interleaver_bypass_i(uplink_interleaver_bypass),
      .sc_uplink_test_pattern_i(uplink_test_pattern),
      .sc_uplink_constant_test_pattern_i(uplink_constant_test_pattern),
      .sc_gwt_psi_enable_i(1'b1),
      .sc_dll_lock_threshold_i(dll_lock_threshold),
      .sc_dll_confirm_count_select_i(dll_confirm_count_select),
      .sc_startup_enable_i(gwt_startup_enable),
      .sc_gwt_dll_locked_o(),
      .sc_prbs_cnt_lr0_i(prbs_cnt),
      .sc_prbs_cnt_lr1_i(prbs_cnt),
      .sc_prbs_cnt_lr2_i(prbs_cnt),
      .sc_prbs_cnt_lr3_i(prbs_cnt),
      .sc_prbs_cnt_lr4_i(prbs_cnt),
      .sc_prbs_cnt_lr5_i(prbs_cnt),
      .sc_prbs_mode_i(prbs_mode),
      .sc_prbs_on_i(prbs_on_sr),
      .sc_prbs_error_lr0_o(),
      .sc_prbs_error_lr1_o(),
      .sc_prbs_error_lr2_o(),
      .sc_prbs_error_lr3_o(),
      .sc_prbs_error_lr4_o(),
      .sc_prbs_error_lr5_o(),
      .sc_prbs_valid_o(prbs_valid)
  );
`endif

  deserializer #(
      .WordWidth(FEC12WIDTH)
  ) dsr (
      .clk_i(clk5G12),
      .rst_i(rst),
      .data_i(data_off_chip),
      .data_word_i(fec_word_encoded),
      .channel_locked_i(channel_locked),
      .data_o(data_deserialized),
      .data_avail_o(data_avail)
  );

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

    // configurations
    phase_set = 16'b0010_0010_0010_0010;
    track_mode = 2'b01; //2'd0 - EportRxTrackingModeFixed; 2'd1 - EportRxTrackingModeAutoStartup; 2'd2 - EportRxTrackingModeContinous; 2'd3 - EportRxTrackingModeContinousInitialPhase
    //enable_channel = {$urandom} % (24'hFFFFFF);
    enable_channel = 24'hFFFFFF;
    train_channel = 4'b0000;

    uplink_scrambler_bypass = 1;
    uplink_fec_bypass = 1;
    uplink_interleaver_bypass = 1;
    uplink_test_pattern = 4'd0;
    uplink_constant_test_pattern = 32'd1;

    // data
    /*
    ser_data_in[0] = {$urandom} % (16'hFFFF);
    ser_data_in[1] = {$urandom} % (16'hFFFF);
    ser_data_in[2] = {$urandom} % (16'hFFFF);
    ser_data_in[3] = {$urandom} % (16'hFFFF);
    ser_data_in[4] = {$urandom} % (16'hFFFF);
    ser_data_in[5] = {$urandom} % (16'hFFFF);
    ser_data_in[6] = {$urandom} % (16'hFFFF);
    ser_data_in[7] = {$urandom} % (16'hFFFF);
    ser_data_in[8] = {$urandom} % (16'hFFFF);
    ser_data_in[9] = {$urandom} % (16'hFFFF);
    ser_data_in[10] = {$urandom} % (16'hFFFF);
    ser_data_in[11] = {$urandom} % (16'hFFFF);
    ser_data_in[12] = {$urandom} % (16'hFFFF);
    ser_data_in[13] = {$urandom} % (16'hFFFF);
    ser_data_in[14] = {$urandom} % (16'hFFFF);
    ser_data_in[15] = {$urandom} % (16'hFFFF);
    ser_data_in[16] = {$urandom} % (16'hFFFF);
    ser_data_in[17] = {$urandom} % (16'hFFFF);
    ser_data_in[18] = {$urandom} % (16'hFFFF);
    ser_data_in[19] = {$urandom} % (16'hFFFF);
    ser_data_in[20] = {$urandom} % (16'hFFFF);
    ser_data_in[21] = {$urandom} % (16'hFFFF);
    ser_data_in[22] = {$urandom} % (16'hFFFF);
    ser_data_in[23] = {$urandom} % (16'hFFFF);
*/
    ser_data_in = {24{16'h4444}};

    fec_word = {
      2'b10,  // Header
      2'b11,  // txIC
      2'b11,  // txEC
      2'b00,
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
      ser_data_in[0][3:0],
      {24{1'b0}}
    };

    fec_word_encoded = {
      fec_word[127],
      fec_word[125],
      fec_word[123],
      fec_word[121],
      fec_word[119],
      fec_word[117],
      fec_word[115],
      fec_word[113],
      fec_word[126],
      fec_word[124],
      fec_word[122],
      fec_word[120],
      fec_word[118],
      fec_word[116],
      fec_word[114],
      fec_word[112],
      fec_word[111],
      fec_word[109],
      fec_word[107],
      fec_word[105],
      fec_word[103],
      fec_word[101],
      fec_word[99],
      fec_word[97],
      fec_word[110],
      fec_word[108],
      fec_word[106],
      fec_word[104],
      fec_word[102],
      fec_word[100],
      fec_word[98],
      fec_word[96],
      fec_word[95],
      fec_word[93],
      fec_word[91],
      fec_word[89],
      fec_word[87],
      fec_word[85],
      fec_word[83],
      fec_word[81],
      fec_word[94],
      fec_word[92],
      fec_word[90],
      fec_word[88],
      fec_word[86],
      fec_word[84],
      fec_word[82],
      fec_word[80],
      fec_word[79],
      fec_word[77],
      fec_word[75],
      fec_word[73],
      fec_word[71],
      fec_word[69],
      fec_word[67],
      fec_word[65],
      fec_word[78],
      fec_word[76],
      fec_word[74],
      fec_word[72],
      fec_word[70],
      fec_word[68],
      fec_word[66],
      fec_word[64],
      fec_word[63],
      fec_word[61],
      fec_word[59],
      fec_word[57],
      fec_word[55],
      fec_word[53],
      fec_word[51],
      fec_word[49],
      fec_word[62],
      fec_word[60],
      fec_word[58],
      fec_word[56],
      fec_word[54],
      fec_word[52],
      fec_word[50],
      fec_word[48],
      fec_word[47],
      fec_word[45],
      fec_word[43],
      fec_word[41],
      fec_word[39],
      fec_word[37],
      fec_word[35],
      fec_word[33],
      fec_word[46],
      fec_word[44],
      fec_word[42],
      fec_word[40],
      fec_word[38],
      fec_word[36],
      fec_word[34],
      fec_word[32],
      fec_word[31],
      fec_word[29],
      fec_word[27],
      fec_word[25],
      fec_word[23],
      fec_word[21],
      fec_word[19],
      fec_word[17],
      fec_word[30],
      fec_word[28],
      fec_word[26],
      fec_word[24],
      fec_word[22],
      fec_word[20],
      fec_word[18],
      fec_word[16],
      fec_word[15],
      fec_word[13],
      fec_word[11],
      fec_word[9],
      fec_word[7],
      fec_word[5],
      fec_word[3],
      fec_word[1],
      fec_word[14],
      fec_word[12],
      fec_word[10],
      fec_word[8],
      fec_word[6],
      fec_word[4],
      fec_word[2],
      fec_word[0]
    };

    clk40 = 0;  // when starts from 1 pll in gwt-psi does not start (to be investigated)
    clk80 = 0;
    clk160 = 0;
    clk320 = 0;
    clk5G12 = 0;
    clk10G24 = 0;
    rst = 1;

    dll_lock_threshold = 6'd0;
    dll_confirm_count_select = 2'd0;
    gwt_startup_enable = 0;
    repeat (10) @(negedge clk40);
    dll_lock_threshold = 6'd10;
    dll_confirm_count_select = 2'd1;
    gwt_startup_enable = 1;

    #3000ns;
    rst = 0;

    #10us;
    $display("Test PASSED");
    $finish;
  end

  initial begin
    prbs_cnt   = 4'hF;
    prbs_mode  = 6'd0;
    prbs_on_sr = 0;

    @(posedge channel_locked[0]);
    prbs_on_sr = 23'h00_0003;
  end

  initial begin
    #15us;
    $error("Timeout");
    $finish;
  end

  // checking if data sent to data_aggregator is matching the data coming back
  always @(posedge data_avail) begin
    @(posedge clk5G12) #100fs;
    data_check(data_avail, enable_channel, channel_locked, fec_word_encoded, data_deserialized);
  end

  // checking if all enabled channels send data
  property data_avail_prop(clk_i, signal_i, signal_o);
    @(posedge clk_i) (signal_i |-> ##[1:700] signal_o);
  endproperty

  assert property (data_avail_prop(clk40, channel_locked[0], data_avail))
  else $error("No data trasmitted");

  task static data_check(input reg data_avail, input reg [23:0] enable, input reg [23:0] locked,
                         input reg [127:0] data_in, input reg [127:0] data_out);
    if (enable != 24'hFFFFFF) $error("Not all channels enabled!");
    if (locked != 24'hFFFFFF) $error("Not all channels locked!");
    if (data_avail) if (data_out !== data_in) $error("Data comparing FAILED!");
  endtask

  // prbs check
  assert property (data_avail_prop(clk160sr, prbs_on_sr[0], prbs_valid[0]))
  else $error("prbs do not match");

  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("hi_speed_chTMR.sdf", hi_speed_chTMR,, "sdf.log", "MINIMUM");
`else
  $sdf_annotate("hi_speed_ch.sdf", hi_speed_ch,, "sdf.log", "MINIMUM");
`endif
`endif

  // - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -
`ifdef VCD
`ifdef TMR
  initial begin
    $dumpfile("hi_speed_chTMR.vcd");
    $dumpvars(0, hi_speed_chTMR);
  end
`else
  initial begin
    $dumpfile("hi_speed_ch.vcd");
    $dumpvars(0, hi_speed_ch);
  end
`endif
`endif

endmodule

module serializer #(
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
      if (!cnt) begin
        data_d <= #1 data_init;
        cnt <= #1 cnt + 1;
      end else if (cnt < WordWidth - 1) begin
        data_d <= #1{data_d[WordWidth-2:0], 1'b0};
        cnt <= #1 cnt + 1;
      end else begin
        cnt <= #1 0;
        data_d <= #1{data_d[WordWidth-2:0], 1'b0};
      end
    end
  end
endmodule

module prbs_gen #(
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

module deserializer #(
    parameter WordWidth = 16
) (
    input wire clk_i,
    input wire rst_i,
    input wire data_i,
    input wire [WordWidth-1:0] data_word_i,
    input wire [23:0] channel_locked_i,
    output wire [WordWidth-1:0] data_o,
    output wire data_avail_o
);

  reg [WordWidth-1:0] data_d = 0, data_d_next;
  reg [8:0] cnt = 0;
  reg start_cnt;
  reg data_avail_d = 0;

  assign data_o = data_d;
  assign data_avail_o = data_avail_d;

  always @(posedge clk_i) begin
    if (rst_i) data_d <= #1{WordWidth{1'b0}};
    else data_d <= #1 data_d_next;
  end

  always @(*) begin
    data_d_next = {data_i, data_d[WordWidth-1:1]};
    if ((channel_locked_i == 24'hFFFFFF) && (data_d == data_word_i)) start_cnt = 1;
  end

  always @(posedge clk_i) begin
    if (rst_i) begin
      cnt <= #1 0;
      data_avail_d <= #1 0;
      start_cnt = 0;
    end else if (start_cnt) begin
      if (cnt < WordWidth - 2) begin
        cnt <= #1 cnt + 1;
        data_avail_d <= #1 0;
      end else begin
        cnt <= #1 0;
        data_avail_d <= #1 1;
      end
    end
  end
endmodule

function static [7:0] next_prbs;  // prbs word generator
  input [7:0] prbs_i;
  begin
    next_prbs = {prbs_i[6:0], prbs_i[7] ^ prbs_i[5] ^ prbs_i[4] ^ prbs_i[3]};
  end
endfunction
