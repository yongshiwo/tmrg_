`timescale 1ps / 1ps

`define PIX_INJ_PATH_LEFT(r,dc)  pixel_matrix.i_hit[r][2*dc]
`define PIX_INJ_PATH_RIGHT(r,dc) pixel_matrix.i_hit[r][2*dc+1]


`ifdef TMR

  `define FRAME_PULSE_POSEDGE @(posedge dut.frame_pulseA);
  `define FRAME_PULSE_NEGEDGE @(negedge dut.frame_pulseA);
`else

  `define FRAME_PULSE_POSEDGE @(posedge dut.frame_pulse);
  `define FRAME_PULSE_NEGEDGE @(negedge dut.frame_pulse);
`endif


module periphery_power_analysis;


    parameter FifoDepth          = 128;
    parameter NumberOfCols       = 156;
    parameter NumberOfRows       = 427;
    parameter NumberOfDoubleCols = NumberOfCols / 2;
    parameter AddrBitWidth       = $clog2(NumberOfRows) + 1;
    parameter ModeOfOperation    = 1'b1;

    localparam Clk2usPer         = 2_010_000;
    localparam Clk160MPeriod     =     6_250;
    localparam Clk2M5Period      =   400_000;

    //Communication link word parameters
    localparam MSBData = 1'b0;
    localparam MSBidle = 3'b101;
    localparam MSBTileHeader = 3'b110;
    localparam MSBTileTrailer = 3'b111;
    localparam MSBRegionHeader = 3'b100;


    reg [7:0] tile_addr; // set by cell abutment at the tile level ({top_bottom(0-1), tile_addr(1-6)})

    // interface with sbb is differential
    reg [3:0] sbb_addr;  // static addr
    reg sbb_clk;     // 160 MHz clock, differential
    reg sbb_rst_bar; // quasi-static; reset bar
    reg sbb_sync;    // very slow clock (>1us); async
    reg sbb_scclk;
    reg sbb_scwr;    //
    wire sbb_scrd;    //
    wire sbb_tx_data; //

    reg ubias_scrd;     // these interface the unit bias
    wire ubias_scrst;
    wire ubias_scwr;     // these interface the unit bias
    wire ubias_scclk;    // these interface the unit bias

    wire [NumberOfDoubleCols-1:0]               perip_frame;     // frame pulse
    wire [NumberOfDoubleCols-1:0]               perip_pix_rst; // clear pixel per submatrix
    wire [NumberOfDoubleCols-1:0]               perip_clr_int;      // global integration FF clear; level sensitive
    wire [NumberOfDoubleCols-1:0]               perip_clr_ro;        // global readout FF clear; level sensitive
    wire [NumberOfDoubleCols*AddrBitWidth-1:0]  perip_hit_row_addr;      // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    wire [NumberOfDoubleCols-1:0]               perip_hit_valid;        // high if there is data


    `ifdef TMR
       peripheryTMR
    `else
       periphery
    `endif
    `ifndef NETLIST
        #(
        .NumberOfCols(NumberOfCols),
        .NumberOfRows(NumberOfRows),
        .FifoDepth(FifoDepth)
    )
    `endif
    dut (
        .tile_addr_i(tile_addr),
        .sbb_clk_p_i(sbb_clk),
        .sbb_clk_n_i(~sbb_clk),
        .sbb_rst_bar_p_i(sbb_rst_bar),
        .sbb_rst_bar_n_i(~sbb_rst_bar),
        .sbb_sync_p_i(sbb_sync),
        .sbb_sync_n_i(~sbb_sync),
        .sbb_scclk_p_i(sbb_scclk),
        .sbb_scclk_n_i(~sbb_scclk),
        .sbb_scwr_p_i(sbb_scwr),
        .sbb_scwr_n_i(~sbb_scwr),
        .sbb_scrd_p_o(sbb_scrd),
        .sbb_scrd_n_o(),
        .sbb_tx_data_p_o(sbb_tx_data),
        .sbb_tx_data_n_o(),
        .ubias_scrd_i(ubias_scrd),
        .ubias_scrst_o(ubias_scrst),
        .ubias_scwr_o(ubias_scwr),
        .ubias_scclk_o(ubias_scclk),
        .perip_frame_o(perip_frame),
        .perip_pix_rst_o(perip_pix_rst),
        .perip_clr_int_o(perip_clr_int),
        .perip_clr_ro_o(perip_clr_ro),
        .perip_hit_row_addr_i(perip_hit_row_addr),
        .perip_hit_valid_i(perip_hit_valid)

    );

  // pixel matrix model
  pixel_matrix_hl_model #(
    .NumberOfCols(NumberOfCols),
    .NumberOfRows(NumberOfRows)
  ) pixel_matrix (
    // inouts

       .perip_frame_i(perip_frame),  // frame pulse
       .perip_pix_rst_i(perip_pix_rst),  // clear pixel per submatrix
       .perip_clr_int_i(perip_clr_int), // global integration FF clear, level sensitive
       .perip_clr_ro_i(perip_clr_ro),   // global readout FF clear, level sensitive
       .perip_hit_row_addr_o(perip_hit_row_addr), // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfDoubleCols`
       .perip_hit_valid_o(perip_hit_valid),  // high if there is data

       .perip_pulse_cmd_i({NumberOfDoubleCols{1'b0}}),
       .perip_dpulse_sel_i(1'b0),

       .perip_cfg_data_i(1'b0),
       .perip_cfg_col_sel_i({(NumberOfCols){1'b0}}),
       .perip_cfg_pulse_en_i(1'b0),
       .perip_cfg_mask_i(1'b0),
       .perip_cfg_row_addr_i({$clog2(NumberOfRows){1'b0}}),

       .ubias_ibias_i(),
       .ubias_ireset_i(),
       .ubias_idb_i(),
       .ubias_ibiasn_i(),
       .ubias_vs_i(),
       .ubias_vrcas_i(),
       .ubias_vcasb_i(),
       .ubias_vcasn_i(),
       .ubias_vpulseh_i(),
       .ubias_vpulsel_i()


  );

  reg clk160;
  always #(Clk160MPeriod/2) clk160 = !clk160;
  initial clk160 = 0;

  // strobe sync
  reg clk_2u_clk;
  always #(Clk2usPer/2) clk_2u_clk = !clk_2u_clk;
  initial clk_2u_clk = 0;

  reg clk2M5;
  always #(Clk2M5Period/2) clk2M5 = !clk2M5;
  initial clk2M5 = 0;

  assign sbb_clk = clk160;
  assign sbb_sync = clk_2u_clk;
  assign sbb_scclk = clk2M5;

  reg [15:0] sc_to_send;

  integer pe_addr=0;
  integer px_addr=0;
  integer tb_index=0;
  bit re_align;





  //Variables for reading input data
  integer num_pixel_hits [3] [$];
  int i;

  reg initial_strobe;
  reg [7:0] start_strobe;



  initial begin


      tile_addr = 3;
      sbb_addr = 4;
      sbb_rst_bar = 0;
      sbb_scwr = 0;
      ubias_scrd = 0;




      re_align = 0;


      repeat (10) @(posedge clk160); #1;
      sbb_rst_bar = 1;



      @(posedge clk160);
      sbb_scwr = 0;


      repeat (500) @(posedge clk160);

      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;


    for (tb_index = 0; tb_index < 2; tb_index = tb_index + 1 ) begin
      //Assign values to mode selection
      `ifdef TMR
         force dut.cfg_rw_clock_config__base_clk_rateA = tb_index;
         force dut.cfg_rw_clock_config__base_clk_rateB = tb_index;
         force dut.cfg_rw_clock_config__base_clk_rateC = tb_index;
         force dut.cfg_rw_readout_config__rru_modeA = ModeOfOperation;
         force dut.cfg_rw_readout_config__rru_modeB = ModeOfOperation;
         force dut.cfg_rw_readout_config__rru_modeC = ModeOfOperation;
         force dut.cfg_rw_integration_window_config__intg_window_modeA = 0;
         force dut.cfg_rw_integration_window_config__intg_window_modeB = 0;
         force dut.cfg_rw_integration_window_config__intg_window_modeC = 0;
       `else
         force dut.cfg_rw_clock_config__base_clk_rate = tb_index;
         force dut.cfg_rw_readout_config__rru_mode = ModeOfOperation;
         force dut.cfg_rw_integration_window_config__intg_window_mode = 0;
      `endif

      //Align to clock speed
      repeat (500) @(posedge clk160); #1;
      re_align = 1;

      repeat (500) @(posedge clk160); #1;
      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;

      repeat (500) @(posedge clk160); #1;
      $display("[%tps] Start of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      repeat (500) @(posedge clk160); #1;
      $display("[%tps] end   of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      // hardcoded stimuli
      repeat (500) @(posedge clk160); #1;
      $display("[%tps] Start of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);
      `include "physics_data_test.stimuli"
      $display("[%tps] end   of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

    end



    repeat (500) @(posedge clk160);
    $finish();

  end



  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
  `ifdef NETLIST
      initial
      `ifdef TMR
          $sdf_annotate("peripheryTMR.sdf", dut, ,"sdf.log");
      `else
          $sdf_annotate("periphery.sdf", dut, ,"sdf.log");
      `endif
  `endif

  // - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -
  `ifdef VCD
  initial begin
      $dumpfile("dut.vcd");
      $dumpvars(0, dut);
  end
  `endif

endmodule

`ifdef TMR
module tb_voter (
    inA,
    inB,
    inC,
    out,
    tmrErr
);
  parameter WIDTH = 1;
  input [(WIDTH-1):0] inA, inB, inC;
  output [(WIDTH-1):0] out;
  output tmrErr;
  reg tmrErr;
  assign out = (inA & inB) | (inA & inC) | (inB & inC);
  always @(inA or inB or inC) begin
    if (inA != inB || inA != inC || inB != inC) tmrErr = 1;
    else tmrErr = 0;
  end
endmodule
`endif
