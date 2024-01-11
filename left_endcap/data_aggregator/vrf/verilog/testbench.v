`timescale 1 ps / 1 ps

module testbench;

  parameter ClkPeriod40 = 25_000;
  parameter ClkPeriod80 = 12_500;
  parameter ClkPeriod160 = 6_250;

  reg clk40, clk80, clk160, clk160sr;
  reg rst;
  reg [23:0] enable_channel;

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
`else
  data_aggregator data_aggregator (
      .clk_40_i(clk40),
      .clk_80_i(clk80),
      .clk_160_i(clk160),
      .data_i(ser_data_out),
      .data_o({data_out_lr5, data_out_lr4, data_out_lr3, data_out_lr2, data_out_lr1, data_out_lr0}),
      .prbs_rst_i({6{rst}}),
      .prbs_cnt_i(),
      .prbs_on_i(),
      .prbs_error_o(),
      .prbs_valid_o()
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
    //enable_channel = {$urandom} % (24'hFFFFFF);
    enable_channel = 24'hFFFFFF;
    channel_locked = {24{1'b1}};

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

  reg [WordWidth-1:0]
      data_d = 0,
      data_d1 = 0,
      data_d2 = 0,
      data_d3 = 0,
      data_d_next,
      data_d_next1,
      data_d_next2,
      data_d_next3;
  reg [5:0] cnt = 0;
  reg start_cnt;
  reg data_avail_d = 0;
  reg [1:0] shift_by = 0;

  assign data_o =
    shift_by == 1 ? data_d1 :
    shift_by == 2 ? data_d2 :
    shift_by == 3 ? data_d3 : data_d;

  assign data_avail_o = data_avail_d;

  always @(posedge clk_40_i) begin
    if (rst_i) data_d <= #1 16'b0;
    else begin
      data_d  <= #1 data_d_next;
      data_d1 <= #1 data_d_next1;
      data_d2 <= #1 data_d_next2;
      data_d3 <= #1 data_d_next3;
    end
  end

  always @(*) begin
    data_d_next  = {data_d[11:0], data_i};
    data_d_next1 = {data_d[12:0], data_i[3:1]};
    data_d_next2 = {data_d[13:0], data_i[3:2]};
    data_d_next3 = {data_d[14:0], data_i[3]};

    if (data_d == data_word_i) begin
      start_cnt = 1;
      shift_by  = 0;
    end else if (data_d1 == data_word_i) begin
      start_cnt = 1;
      shift_by  = 1;
    end else if (data_d2 == data_word_i) begin
      start_cnt = 1;
      shift_by  = 2;
    end else if (data_d3 == data_word_i) begin
      start_cnt = 1;
      shift_by  = 3;
    end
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
