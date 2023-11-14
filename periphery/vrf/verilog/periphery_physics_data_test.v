`timescale 1ps / 1ps

`define GETSTRING(filename) `"filename`"
`ifndef PHYSICS_DATA_FILENAME
  `define PHYSICS_DATA_FILENAME "physics_data_test.medium.stimuli"
`endif
`define PIX_INJ_PATH_LEFT(r,dc)  pixel_matrix.i_hit[r][2*dc]
`define PIX_INJ_PATH_RIGHT(r,dc) pixel_matrix.i_hit[r][2*dc+1]
`define FRAME_PULSE_POSEDGE      @(posedge dut.perip_frame_o[0]);
`define FRAME_PULSE_NEGEDGE      @(negedge dut.perip_frame_o[0]);


module periphery_physics_data_test;


    parameter FifoDepth          = 128;
    parameter NumberOfCols       = 156;
    parameter NumberOfRows       = 427;
    parameter NumberOfDoubleCols = NumberOfCols / 2;
    parameter AddrBitWidth       = $clog2(NumberOfRows) + 1;

    localparam Clk2usPer         = 2_010_000;
    localparam Clk160MPeriod     =     6_250;
    localparam Clk2M5Period      =   400_000;

    //Communication link word parameters
    localparam MSBData = 1'b0;
    localparam MSBidle = 3'b101;
    localparam MSBTileHeader = 3'b110;
    localparam MSBTileTrailer = 3'b111;
    localparam MSBRegionHeader = 3'b100;

    // interface with sbb is differential
    reg sbb_clk;     // 160 MHz clock, differential
    reg sbb_rst_bar; // quasi-static; reset bar
    reg sbb_sync;    // very slow clock (>1us); async
    reg sbb_scclk;
    reg sbb_scwr;    //
    wire sbb_scrd;    //
    wire sbb_tx_data; //

    reg top1_bottom0;
    reg [1:0] rsu_tile_addr;
    reg [4:0] sbb_tile_addr_p;
    reg [4:0] sbb_tile_addr_n;

    wire [NumberOfDoubleCols-1:0]               perip_frame;     // frame pulse
    wire [NumberOfDoubleCols-1:0]               perip_pix_rst; // clear pixel per submatrix
    wire [NumberOfDoubleCols-1:0]               perip_clr_int;      // global integration FF clear; level sensitive
    wire [NumberOfDoubleCols-1:0]               perip_clr_ro;        // global readout FF clear; level sensitive
    wire [NumberOfDoubleCols*AddrBitWidth-1:0]  perip_hit_row_addr;      // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    wire [NumberOfDoubleCols-1:0]               perip_hit_valid;        // high if there is data

  wire [9:0] ubias_bgr_set;
  wire [3:0] ubias_tune_curr;
  wire [3:0] ubias_tune_volt;
  wire [6:0] ubias_ndac_ibias;
  wire [6:0] ubias_ndac_ireset;
  wire  ubias_en_hr_ireset;
  wire [6:0] ubias_ndac_idb;
  wire [6:0] ubias_ndac_vs;
  wire [8:0] ubias_ndac_vcasb;
  wire [8:0] ubias_ndac_vpulseh;
  wire  ubias_en_amp_pwr_boost;
  wire  ubias_mon_tile_sel;
  wire [4:0] ubias_mon_curr_sel;
  wire [8:0] ubias_mon_volt_sel;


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
        .top1_bottom0_i(top1_bottom0),
        .rsu_tile_addr_i(rsu_tile_addr),
        .sbb_tile_addr_p_i(sbb_tile_addr_p),
        .sbb_tile_addr_n_i(sbb_tile_addr_n),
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
        .perip_frame_o(perip_frame),
        .perip_pix_rst_o(perip_pix_rst),
        .perip_clr_int_o(perip_clr_int),
        .perip_clr_ro_o(perip_clr_ro),
        .perip_hit_row_addr_i(perip_hit_row_addr),
        .perip_hit_valid_i(perip_hit_valid),
        .bgr_set_o(ubias_bgr_set),
        .tune_curr_o(ubias_tune_curr),
        .tune_volt_o(ubias_tune_volt),
        .ndac_ibias_o(ubias_ndac_ibias),
        .ndac_ireset_o(ubias_ndac_ireset),
        .en_hr_ireset_o(ubias_en_hr_ireset),
        .ndac_idb_o(ubias_ndac_idb),
        .ndac_vs_o(ubias_ndac_vs),
        .ndac_vcasb_o(ubias_ndac_vcasb),
        .ndac_vpulseh_o(ubias_ndac_vpulseh),
        .en_amp_pwr_boost_o(ubias_en_amp_pwr_boost),
        .mon_tile_sel_o(ubias_mon_tile_sel),
        .mon_curr_sel_o(ubias_mon_curr_sel),
        .mon_volt_sel_o(ubias_mon_volt_sel)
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
  integer clk_rate=0;
  integer mode_operation=0;
  bit re_align;

  //Variables for reading input data
  integer num_pixel_hits [3] [$];
  int i;

  integer f_write_startstop_vcd;
  initial f_write_startstop_vcd = $fopen("vcd_start_stop.txt", "w");

  reg initial_strobe;
  reg [7:0] start_strobe;
  wire tb_tile_rx_lock;
  initial forever begin
    `FRAME_PULSE_POSEDGE
    if(initial_strobe == 0) begin
      `ifdef TMR
        start_strobe = dut.cfg_ro_intg_window_counterA[7:0];
    `else
        start_strobe = dut.cfg_ro_intg_window_counter[7:0];
    `endif
    end
    initial_strobe = 1;
  end

  reg tb_tile_rx_rst;
  initial begin
    top1_bottom0    = 1'b0;
    rsu_tile_addr   = 1'b1;
    sbb_tile_addr_p = 5'b00100;
    sbb_tile_addr_n = ~(5'b00100);

    sbb_rst_bar = 0;
    sbb_scwr = 0;
    re_align = 0;
    tb_tile_rx_rst = 1;

    initial_strobe = 0;
    start_strobe = 7'bxxxxxxx;
    for (mode_operation=0; mode_operation < 2; mode_operation = mode_operation + 1) begin
      repeat (1000) @(posedge clk160); #1;

      #123; // async

      //Assign values to mode selection
      `ifdef TMR
        force dut.cfg_rw_readout_config__rru_modeA = mode_operation;
        force dut.cfg_rw_readout_config__rru_modeB = mode_operation;
        force dut.cfg_rw_readout_config__rru_modeC = mode_operation;
        force dut.cfg_rw_integration_window_config__intg_window_modeA = 0;
        force dut.cfg_rw_integration_window_config__intg_window_modeB = 0;
        force dut.cfg_rw_integration_window_config__intg_window_modeC = 0;
      `else
        force dut.cfg_rw_readout_config__rru_mode = mode_operation;
        force dut.cfg_rw_integration_window_config__intg_window_mode = 0;
      `endif

      sbb_rst_bar = 0;
      tb_tile_rx_rst = 1;
      repeat (1) @(posedge sbb_sync);
      #123; // async
      sbb_rst_bar = 1;
      tb_tile_rx_rst = 0;
      repeat (1) @(posedge sbb_sync);
      force periphery_physics_data_test.tb_tile_rx_inst.lock_confidence = 0;
      release periphery_physics_data_test.tb_tile_rx_inst.lock_confidence;

      //Align rx_tile
      re_align = 1;
      repeat (5) @(posedge sbb_sync); #1;
      if (tb_tile_rx_lock==0) $error("rx_tile frame aligner not locked to idle");

      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;

      repeat (1) @(posedge sbb_sync); #1;
      $display("[%tps] Start of idle with rru_mode '%d'", $realtime, mode_operation);
      $fwrite(f_write_startstop_vcd, "%tps %d\n", $realtime, mode_operation);

      repeat (50) @(posedge sbb_sync); #1;
      $display("[%tps] end   of idle with rru_mode '%d'", $realtime, mode_operation);
      $fwrite(f_write_startstop_vcd, "%tps %d\n", $realtime, mode_operation);

      // hardcoded stimuli
      repeat (1) @(posedge sbb_sync); #1;
      $display("[%tps] Start of hit injection with rru_mode '%d'", $realtime, mode_operation);
      $fwrite(f_write_startstop_vcd, "%tps %d\n", $realtime, mode_operation);

      `include `GETSTRING(`PHYSICS_DATA_FILENAME)

      repeat (2) @(posedge sbb_sync); #1;
      $display("[%tps] end   of hit injection with rru_mode '%d'", $realtime, mode_operation);
      $fwrite(f_write_startstop_vcd, "%tps %d\n", $realtime, mode_operation);
    end

    repeat (2) @(posedge sbb_sync);
    $finish();

  end

  // receiver
  tb_tile_rx tb_tile_rx_inst (
    .clk160M(clk160),
    .rst_i(tb_tile_rx_rst),
    .data_i(sbb_tx_data),
    .lock_o(tb_tile_rx_lock)
);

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
