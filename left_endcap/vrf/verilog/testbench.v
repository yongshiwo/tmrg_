/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/08/07 Piotr Dorosz    : Created sanity check testbench                     *
 *                                                                                  *
 ***********************************************************************************/

`timescale 1 fs / 1 fs

module testbench;

  parameter ClkPeriod40 = 25_000_000;

  reg clk40, clk80, clk160, clk320, clk5G12, clk10G24;
  reg  clk160sr;
  reg  rst;
  wire rst_b;
  assign rst_b = !rst;
  wire [143:0] data_from_rsu;
  wire [  5:0] data_off_chip;
  reg  [143:0] channel_locked;

  //serializers
  parameter IdleWord = 8'hA5;
  parameter WordWidth = 8;
  reg [WordWidth-1:0] ser_data_in[144];
  wire [5:0] cnt_sr[144];

  // deserializer
  parameter FEC12WIDTH = 128;
  reg [FEC12WIDTH-1:0] fec_word;
  reg [FEC12WIDTH-1:0] fec_word_encoded;
  wire [FEC12WIDTH-1:0] data_deserialized[6];
  wire [5:0] data_avail;

  // prbs
  reg [143:0] prbs_on_sr;
  reg [143:0] prbs_valid;
  wire [7:0] prbs_word[144];

  integer j;
  genvar i;
  generate
    for (i = 0; i < 144; i = i + 1) begin : g_sr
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
          .data_o(data_from_rsu[i]),
          .cnt_o(cnt_sr[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 144; i = i + 1) begin : g_prbs
      prbs_gen prbs_gen (
          .clk_i(clk160sr),
          .rst_i(rst),
          .prbs_on_i(prbs_on_sr[i]),
          .cnt_i(cnt_sr[i]),
          .prbs_o(prbs_word[i])
      );
    end
  endgenerate


`ifdef TMR

`else
  lec lec (
      .HSDATATOP_p_o(data_off_chip[5:3]),
      .HSDATATOP_n_o(),
      .PMWR_p_i(),
      .PMWR_n_i(),
      .PMRD_p_o(),
      .PMRD_n_o(),
      .GCLK_p_i(clk320),
      .GCLK_n_i(),
      .GRSTB_p_i(rst_b),
      .GRSTB_n_i(),
      .SYNC_p_i(),
      .SYNC_n_i(),
      .SCWR_p_i(),
      .SCWR_n_i(),
      .SCRD_p_o(),
      .SCRD_n_o(),
      .HSDATABOT_p_o(data_off_chip[2:0]),
      .HSDATABOT_n_o(),

      // top mosaix connections
      .t_sbb_addr_p_o(),
      .t_sbb_addr_n_o(),
      .t_sbb_clk_p_o(),
      .t_sbb_clk_n_o(),
      .t_sbb_rst_bar_p_o(),
      .t_sbb_rst_bar_n_o(),
      .t_sbb_sync_p_o(),
      .t_sbb_sync_n_o(),
      .t_sbb_scclk_p_o(),
      .t_sbb_scclk_n_o(),
      .t_sbb_scwr_p_o(),
      .t_sbb_scwr_n_o(),
      .t_sbb_scrd_p_i(),
      .t_sbb_scrd_n_i(),
      .t_sbb_tx_data_p_i(data_from_rsu[143:72]),
      .t_sbb_tx_data_n_i(),
      .t_sbb_pmaddr_p_o(),
      .t_sbb_pmaddr_n_o(),
      .t_sbb_pmclk_p_o(),
      .t_sbb_pmclk_n_o(),
      .t_sbb_pmrstb_p_o(),
      .t_sbb_pmrstb_n_o(),
      .t_sbb_pmwr_p_o(),
      .t_sbb_pmwr_n_o(),
      .t_sbb_pmrd_p_i(),
      .t_sbb_pmrd_n_i(),

      // bottom mosaix connections
      .b_sbb_addr_p_o(),
      .b_sbb_addr_n_o(),
      .b_sbb_clk_p_o(),
      .b_sbb_clk_n_o(),
      .b_sbb_rst_bar_p_o(),
      .b_sbb_rst_bar_n_o(),
      .b_sbb_sync_p_o(),
      .b_sbb_sync_n_o(),
      .b_sbb_scclk_p_o(),
      .b_sbb_scclk_n_o(),
      .b_sbb_scwr_p_o(),
      .b_sbb_scwr_n_o(),
      .b_sbb_scrd_p_i(),
      .b_sbb_scrd_n_i(),
      .b_sbb_tx_data_p_i(data_from_rsu[71:0]),
      .b_sbb_tx_data_n_i(),
      .b_sbb_pmaddr_p_o(),
      .b_sbb_pmaddr_n_o(),
      .b_sbb_pmclk_p_o(),
      .b_sbb_pmclk_n_o(),
      .b_sbb_pmrstb_p_o(),
      .b_sbb_pmrstb_n_o(),
      .b_sbb_pmwr_p_o(),
      .b_sbb_pmwr_n_o(),
      .b_sbb_pmrd_p_i(),
      .b_sbb_pmrd_n_i()
  );
`endif

  generate
    for (i = 0; i < 6; i = i + 1) begin : g_dsr
      deserializer #(
          .WordWidth(FEC12WIDTH)
      ) dsr (
          .clk_i(clk5G12),
          .rst_i(rst),
          .data_i(data_off_chip[i]),
          .data_word_i(fec_word_encoded),
          .channel_locked_i(channel_locked[23:0]),
          .data_o(data_deserialized[i]),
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

    // data
    ser_data_in = {144{16'h4444}};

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

    clk40 = 0;  // when starts from "1", pll in gwt-psi does not start (to be investigated)
    clk80 = 0;
    clk160 = 0;
    clk320 = 0;
    clk5G12 = 0;
    clk10G24 = 0;
    rst = 0;
    channel_locked = 144'd0;
    @(posedge clk40);
    rst = 1;

    #3000ns;
    rst = 0;

    #8us;
    channel_locked = 144'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF;

    #3us;
    $display("Test PASSED");
    $finish;
  end

  initial begin
    #15us;
    $error("Timeout");
    $finish;
  end

  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("lecTMR.sdf", lecTMR,, "sdf.log", "MINIMUM");
`else
  $sdf_annotate("lec.sdf", lec,, "sdf.log", "MINIMUM");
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
