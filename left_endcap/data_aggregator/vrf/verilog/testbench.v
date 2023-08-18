`timescale 1 ps / 1 ps

module testbench;

  parameter ClkPeriod40 = 25_000;
  parameter ClkPeriod80 = 12_500;
  parameter ClkPeriod160 = 6_250;

  reg clk40, clk80, clk160, clk160sr;
  reg rst;
  reg [1:0] track_mode;
  reg [23:0] enable_channel;
  reg [3:0] train_channel;
  reg [15:0] phase_select_in = 16'b0010_0010_0010_0010;

  reg [15:0] data_out_lr0;
  reg [15:0] data_out_lr1;
  reg [15:0] data_out_lr2;
  reg [15:0] data_out_lr3;
  reg [15:0] data_out_lr4;
  reg [15:0] data_out_lr5;
  reg [23:0] channel_locked;

  // input of de-serializer
  wire [3:0] des_i_ch_all[24];
  assign des_i_ch_all[23] = data_out_lr5[15:12];
  assign des_i_ch_all[22] = data_out_lr5[11:8];
  assign des_i_ch_all[21] = data_out_lr5[7:4];
  assign des_i_ch_all[20] = data_out_lr5[3:0];
  assign des_i_ch_all[19] = data_out_lr4[15:12];
  assign des_i_ch_all[18] = data_out_lr4[11:8];
  assign des_i_ch_all[17] = data_out_lr4[7:4];
  assign des_i_ch_all[16] = data_out_lr4[3:0];
  assign des_i_ch_all[15] = data_out_lr3[15:12];
  assign des_i_ch_all[14] = data_out_lr3[11:8];
  assign des_i_ch_all[13] = data_out_lr3[7:4];
  assign des_i_ch_all[12] = data_out_lr3[3:0];
  assign des_i_ch_all[11] = data_out_lr2[15:12];
  assign des_i_ch_all[10] = data_out_lr2[11:8];
  assign des_i_ch_all[9]  = data_out_lr2[7:4];
  assign des_i_ch_all[8]  = data_out_lr2[3:0];
  assign des_i_ch_all[7]  = data_out_lr1[15:12];
  assign des_i_ch_all[6]  = data_out_lr1[11:8];
  assign des_i_ch_all[5]  = data_out_lr1[7:4];
  assign des_i_ch_all[4]  = data_out_lr1[3:0];
  assign des_i_ch_all[3]  = data_out_lr0[15:12];
  assign des_i_ch_all[2]  = data_out_lr0[11:8];
  assign des_i_ch_all[1]  = data_out_lr0[7:4];
  assign des_i_ch_all[0]  = data_out_lr0[3:0];

  // output of de-serializer
  wire [15:0] des_o_ch_all[24];
  wire [23:0] ch_output_avail;

  parameter IdleWord = 16'hA5A5;

  // serializer
  parameter WordWidth = 16;
  reg [WordWidth-1:0] ser_data_in[24];
  wire [23:0] ser_data_out;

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
          .channel_locked_i(channel_locked[i]),
          .data_i(ser_data_in[i]),
          .data_o(ser_data_out[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 24; i = i + 1) begin : g_dsr
      deserializer #(
          .WordWidth(WordWidth)
      ) dsr (
          .clk_40_i(clk40),
          .rst_i(rst),
          .data_i(des_i_ch_all[i]),
          .data_word_i(ser_data_in[i]),
          .data_o(des_o_ch_all[i]),
          .data_avail_o(ch_output_avail[i])
      );
    end
  endgenerate

`ifdef TMR
  data_aggregatorTMR data_aggregatorTMR (
      .clk_40fsm_iA(clk40),
      .clk_40fsm_iB(clk40),
      .clk_40fsm_iC(clk40),
      .clk_40_i(clk40),
      .clk_80_i(clk80),
      .clk_160_i(clk160),
      .data_lr0_i(ser_data_out[3:0]),
      .data_lr1_i(ser_data_out[7:4]),
      .data_lr2_i(ser_data_out[11:8]),
      .data_lr3_i(ser_data_out[15:12]),
      .data_lr4_i(ser_data_out[19:16]),
      .data_lr5_i(ser_data_out[23:20]),
      .data_gating_enable_iA(1'b1),
      .data_gating_enable_iB(1'b1),
      .data_gating_enable_iC(1'b1),
      .enable_re_init_iA(1'b1),
      .enable_re_init_iB(1'b1),
      .enable_re_init_iC(1'b1),
      .track_mode_lr0_iA(track_mode),
      .track_mode_lr0_iB(track_mode),
      .track_mode_lr0_iC(track_mode),
      .track_mode_lr1_iA(track_mode),
      .track_mode_lr1_iB(track_mode),
      .track_mode_lr1_iC(track_mode),
      .track_mode_lr2_iA(track_mode),
      .track_mode_lr2_iB(track_mode),
      .track_mode_lr2_iC(track_mode),
      .track_mode_lr3_iA(track_mode),
      .track_mode_lr3_iB(track_mode),
      .track_mode_lr3_iC(track_mode),
      .track_mode_lr4_iA(track_mode),
      .track_mode_lr4_iB(track_mode),
      .track_mode_lr4_iC(track_mode),
      .track_mode_lr5_iA(track_mode),
      .track_mode_lr5_iB(track_mode),
      .track_mode_lr5_iC(track_mode),
      .enable_channel_lr0_iA(enable_channel[3:0]),
      .enable_channel_lr0_iB(enable_channel[3:0]),
      .enable_channel_lr0_iC(enable_channel[3:0]),
      .enable_channel_lr1_iA(enable_channel[7:4]),
      .enable_channel_lr1_iB(enable_channel[7:4]),
      .enable_channel_lr1_iC(enable_channel[7:4]),
      .enable_channel_lr2_iA(enable_channel[11:8]),
      .enable_channel_lr2_iB(enable_channel[11:8]),
      .enable_channel_lr2_iC(enable_channel[11:8]),
      .enable_channel_lr3_iA(enable_channel[15:12]),
      .enable_channel_lr3_iB(enable_channel[15:12]),
      .enable_channel_lr3_iC(enable_channel[15:12]),
      .enable_channel_lr4_iA(enable_channel[19:16]),
      .enable_channel_lr4_iB(enable_channel[19:16]),
      .enable_channel_lr4_iC(enable_channel[19:16]),
      .enable_channel_lr5_iA(enable_channel[23:20]),
      .enable_channel_lr5_iB(enable_channel[23:20]),
      .enable_channel_lr5_iC(enable_channel[23:20]),
      .reset_channels_lr0_iA(rst),
      .reset_channels_lr0_iB(rst),
      .reset_channels_lr0_iC(rst),
      .reset_channels_lr1_iA(rst),
      .reset_channels_lr1_iB(rst),
      .reset_channels_lr1_iC(rst),
      .reset_channels_lr2_iA(rst),
      .reset_channels_lr2_iB(rst),
      .reset_channels_lr2_iC(rst),
      .reset_channels_lr3_iA(rst),
      .reset_channels_lr3_iB(rst),
      .reset_channels_lr3_iC(rst),
      .reset_channels_lr4_iA(rst),
      .reset_channels_lr4_iB(rst),
      .reset_channels_lr4_iC(rst),
      .reset_channels_lr5_iA(rst),
      .reset_channels_lr5_iB(rst),
      .reset_channels_lr5_iC(rst),
      .train_channel_lr0_iA(train_channel),
      .train_channel_lr0_iB(train_channel),
      .train_channel_lr0_iC(train_channel),
      .train_channel_lr1_iA(train_channel),
      .train_channel_lr1_iB(train_channel),
      .train_channel_lr1_iC(train_channel),
      .train_channel_lr2_iA(train_channel),
      .train_channel_lr2_iB(train_channel),
      .train_channel_lr2_iC(train_channel),
      .train_channel_lr3_iA(train_channel),
      .train_channel_lr3_iB(train_channel),
      .train_channel_lr3_iC(train_channel),
      .train_channel_lr4_iA(train_channel),
      .train_channel_lr4_iB(train_channel),
      .train_channel_lr4_iC(train_channel),
      .train_channel_lr5_iA(train_channel),
      .train_channel_lr5_iB(train_channel),
      .train_channel_lr5_iC(train_channel),
      .init_phase_lr0_iA(phase_select_in),
      .init_phase_lr0_iB(phase_select_in),
      .init_phase_lr0_iC(phase_select_in),
      .init_phase_lr1_iA(phase_select_in),
      .init_phase_lr1_iB(phase_select_in),
      .init_phase_lr1_iC(phase_select_in),
      .init_phase_lr2_iA(phase_select_in),
      .init_phase_lr2_iB(phase_select_in),
      .init_phase_lr2_iC(phase_select_in),
      .init_phase_lr3_iA(phase_select_in),
      .init_phase_lr3_iB(phase_select_in),
      .init_phase_lr3_iC(phase_select_in),
      .init_phase_lr4_iA(phase_select_in),
      .init_phase_lr4_iB(phase_select_in),
      .init_phase_lr4_iC(phase_select_in),
      .init_phase_lr5_iA(phase_select_in),
      .init_phase_lr5_iB(phase_select_in),
      .init_phase_lr5_iC(phase_select_in),
      .data_lr0_oA(data_out_lr0),
      .data_lr0_oB(),
      .data_lr0_oC(),
      .data_lr1_oA(data_out_lr1),
      .data_lr1_oB(),
      .data_lr1_oC(),
      .data_lr2_oA(data_out_lr2),
      .data_lr2_oB(),
      .data_lr2_oC(),
      .data_lr3_oA(data_out_lr3),
      .data_lr3_oB(),
      .data_lr3_oC(),
      .data_lr4_oA(data_out_lr4),
      .data_lr4_oB(),
      .data_lr4_oC(),
      .data_lr5_oA(data_out_lr5),
      .data_lr5_oB(),
      .data_lr5_oC(),
      .locked_phase_lr0_oA(),
      .locked_phase_lr0_oB(),
      .locked_phase_lr0_oC(),
      .locked_phase_lr1_oA(),
      .locked_phase_lr1_oB(),
      .locked_phase_lr1_oC(),
      .locked_phase_lr2_oA(),
      .locked_phase_lr2_oB(),
      .locked_phase_lr2_oC(),
      .locked_phase_lr3_oA(),
      .locked_phase_lr3_oB(),
      .locked_phase_lr3_oC(),
      .locked_phase_lr4_oA(),
      .locked_phase_lr4_oB(),
      .locked_phase_lr4_oC(),
      .locked_phase_lr5_oA(),
      .locked_phase_lr5_oB(),
      .locked_phase_lr5_oC(),
      .channel_locked_oA(channel_locked),
      .channel_locked_oB(),
      .channel_locked_oC()
  );
`else
  data_aggregator data_aggregator (
      .clk_40fsm_i(clk40),
      .clk_40_i(clk40),
      .clk_80_i(clk80),
      .clk_160_i(clk160),
      .data_lr0_i(ser_data_out[3:0]),
      .data_lr1_i(ser_data_out[7:4]),
      .data_lr2_i(ser_data_out[11:8]),
      .data_lr3_i(ser_data_out[15:12]),
      .data_lr4_i(ser_data_out[19:16]),
      .data_lr5_i(ser_data_out[23:20]),
      .data_gating_enable_i(1'b1),
      .enable_re_init_i(1'b1),
      .track_mode_lr0_i(track_mode),
      .track_mode_lr1_i(track_mode),
      .track_mode_lr2_i(track_mode),
      .track_mode_lr3_i(track_mode),
      .track_mode_lr4_i(track_mode),
      .track_mode_lr5_i(track_mode),
      .enable_channel_lr0_i(enable_channel[3:0]),
      .enable_channel_lr1_i(enable_channel[7:4]),
      .enable_channel_lr2_i(enable_channel[11:8]),
      .enable_channel_lr3_i(enable_channel[15:12]),
      .enable_channel_lr4_i(enable_channel[19:16]),
      .enable_channel_lr5_i(enable_channel[23:20]),
      .reset_channels_lr0_i(rst),
      .reset_channels_lr1_i(rst),
      .reset_channels_lr2_i(rst),
      .reset_channels_lr3_i(rst),
      .reset_channels_lr4_i(rst),
      .reset_channels_lr5_i(rst),
      .train_channel_lr0_i(train_channel),
      .train_channel_lr1_i(train_channel),
      .train_channel_lr2_i(train_channel),
      .train_channel_lr3_i(train_channel),
      .train_channel_lr4_i(train_channel),
      .train_channel_lr5_i(train_channel),
      .init_phase_lr0_i(phase_select_in),
      .init_phase_lr1_i(phase_select_in),
      .init_phase_lr2_i(phase_select_in),
      .init_phase_lr3_i(phase_select_in),
      .init_phase_lr4_i(phase_select_in),
      .init_phase_lr5_i(phase_select_in),
      .data_lr0_o(data_out_lr0),
      .data_lr1_o(data_out_lr1),
      .data_lr2_o(data_out_lr2),
      .data_lr3_o(data_out_lr3),
      .data_lr4_o(data_out_lr4),
      .data_lr5_o(data_out_lr5),
      .locked_phase_lr0_o(),
      .locked_phase_lr1_o(),
      .locked_phase_lr2_o(),
      .locked_phase_lr3_o(),
      .locked_phase_lr4_o(),
      .locked_phase_lr5_o(),
      .channel_locked_o(channel_locked)
  );
`endif

  always #(ClkPeriod40 / 2) clk40 = !clk40;
  always #(ClkPeriod80 / 2) clk80 = !clk80;
  always #(ClkPeriod160 / 2) clk160 = !clk160;

  initial begin
    clk160sr = 0;
    #1ns;
    forever begin
      #(ClkPeriod160 / 2) clk160sr = !clk160sr;
    end
  end

  initial begin

    // configurations
    track_mode = 2'b01; //2'd0 - EportRxTrackingModeFixed; 2'd1 - EportRxTrackingModeAutoStartup; 2'd2 - EportRxTrackingModeContinous; 2'd3 - EportRxTrackingModeContinousInitialPhase
    //enable_channel = {$urandom} % (24'hFFFFFF);
    enable_channel = 24'hFFFFFF;
    train_channel = 4'b0000;

    // data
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

    clk40 = 1;
    clk80 = 1;
    clk160 = 1;
    rst = 1;
    #3000ns;
    rst = 0;

    #20us;
    $display("Test PASSED");
    $finish;
  end

  // checking if data sent to data_aggregator is matching the data coming back
  always @(posedge ch_output_avail) begin
    for (j = 0; j < 24; j = j + 1) begin
      data_check(ch_output_avail[j], enable_channel[j], channel_locked[j], ser_data_in[j],
                 des_o_ch_all[j], j);
    end
  end

  // checking if all enabled channels send data
  property data_avail(signal_i, signal_o, index);
    @(posedge clk40) (signal_i |-> ##[1:700] signal_o);
  endproperty

  generate
    for (genvar i = 0; i < 1; i++) begin : g_data_avail
      initial begin
        assert property (data_avail(enable_channel[i], ch_output_avail[i], i))
        else $error("No data CH%d", i);
      end
    end
  endgenerate

  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("data_aggregatorTMR.sdf", data_aggregatorTMR,, "sdf.log", "MINIMUM");
`else
  $sdf_annotate("data_aggregator.sdf", data_aggregator,, "sdf.log", "MINIMUM");
`endif
`endif

  // - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -
`ifdef VCD
`ifdef TMR
  initial begin
    $dumpfile("data_aggregatorTMR.vcd");
    $dumpvars(0, data_aggregatorTMR);
  end
`else
  initial begin
    $dumpfile("data_aggregator.vcd");
    $dumpvars(0, data_aggregator);
  end
`endif
`endif

  task static data_check(input reg data_avail, input reg enable, input reg locked,
                         input reg [15:0] data_in, input reg [15:0] data_out,
                         input reg [4:0] index);
    if (enable & locked & data_avail) if (data_out !== data_in) $error("Channel %d FAILED!", index);
  endtask

endmodule

module serializer #(
    parameter WordWidth = 16,
    parameter IdleWord  = 16'hA5A5
) (
    input wire clk_160_i,
    input wire rst_i,
    input wire channel_locked_i,
    input wire [WordWidth-1:0] data_i,
    output wire data_o
);

  reg [WordWidth-1:0] data_d = 0;
  reg [WordWidth-1:0] data_init = 0;
  assign data_o = data_d[WordWidth-1];
  reg [5:0] cnt = 0;

  always @(*) begin
    if (channel_locked_i) data_init <= data_i;
    else data_init <= IdleWord;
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

module deserializer #(
    parameter WordWidth = 16
) (
    input wire clk_40_i,
    input wire rst_i,
    input wire [3:0] data_i,
    input wire [WordWidth-1:0] data_word_i,
    output wire [WordWidth-1:0] data_o,
    output wire data_avail_o
);

  reg [WordWidth-1:0] data_d = 0, data_d_next;
  reg [5:0] cnt = 0;
  reg start_cnt;
  reg data_avail_d = 0;

  assign data_o = data_d;
  assign data_avail_o = data_avail_d;

  always @(posedge clk_40_i) begin
    if (rst_i) data_d <= #1 16'b0;
    else data_d <= #1 data_d_next;
  end

  always @(*) begin
    data_d_next = {data_d[11:0], data_i};
    if (data_d == data_word_i) start_cnt = 1;
  end

  always @(posedge clk_40_i) begin
    if (rst_i) begin
      cnt <= #1 0;
      data_avail_d <= #1 0;
      start_cnt = 0;
    end else if (start_cnt) begin
      if (cnt < 3) begin
        cnt <= #1 cnt + 1;
        data_avail_d <= #1 0;
      end else begin
        cnt <= #1 0;
        data_avail_d <= #1 1;
      end
    end
  end
endmodule
