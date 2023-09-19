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

  initial begin
    tile_addr = 3;
    sbb_addr = 4;
    sbb_rst_bar = 0;
    sbb_scwr = 0;
    ubias_scrd = 0;
    re_align = 0;

    initial_strobe = 0;
    start_strobe = 7'bxxxxxxx;
    for (mode_operation=0; mode_operation < 2; mode_operation = mode_operation + 1) begin
      for (clk_rate = 0; clk_rate < 2; clk_rate = clk_rate + 1 ) begin
        //Assign values to mode selection
        `ifdef TMR
          force dut.cfg_rw_clock_config__base_clk_rateA = clk_rate;
          force dut.cfg_rw_clock_config__base_clk_rateB = clk_rate;
          force dut.cfg_rw_clock_config__base_clk_rateC = clk_rate;
          force dut.cfg_rw_readout_config__rru_modeA = mode_operation;
          force dut.cfg_rw_readout_config__rru_modeB = mode_operation;
          force dut.cfg_rw_readout_config__rru_modeC = mode_operation;
          force dut.cfg_rw_integration_window_config__intg_window_modeA = 0;
          force dut.cfg_rw_integration_window_config__intg_window_modeB = 0;
          force dut.cfg_rw_integration_window_config__intg_window_modeC = 0;
        `else
          force dut.cfg_rw_clock_config__base_clk_rate = clk_rate;
          force dut.cfg_rw_readout_config__rru_mode = mode_operation;
          force dut.cfg_rw_integration_window_config__intg_window_mode = 0;
        `endif


        repeat (100) @(posedge clk160); #1;
        sbb_rst_bar = 0;
        repeat (100) @(posedge clk160); #1;
        sbb_rst_bar = 1;
        repeat (100) @(posedge clk160);


        //Align to clock speed
        re_align = 1;
        repeat (500) @(posedge clk160); #1;

        initial_strobe = 0;
        start_strobe = 7'bxxxxxxx;

        repeat (500) @(posedge clk160); #1;
        $display("[%tps] Start of idle with rru_mode '%d' in clk_rate '%d'", $realtime, mode_operation, clk_rate);
        $fwrite(f_write_startstop_vcd, "%tps %d %d\n", $realtime, mode_operation, clk_rate);

        repeat (500) @(posedge clk160); #1;
        $display("[%tps] end   of idle with rru_mode '%d' in clk_rate '%d'", $realtime, mode_operation, clk_rate);
        $fwrite(f_write_startstop_vcd, "%tps %d %d\n", $realtime, mode_operation, clk_rate);

        // hardcoded stimuli
        repeat (500) @(posedge clk160); #1;
        $display("[%tps] Start of hit injection with rru_mode '%d' in clk_rate '%d'", $realtime, mode_operation, clk_rate);
        $fwrite(f_write_startstop_vcd, "%tps %d %d\n", $realtime, mode_operation, clk_rate);

        fork begin
          forever begin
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
        end
        join_none
          `include `GETSTRING(`PHYSICS_DATA_FILENAME)
        disable fork;

        $display("[%tps] end   of hit injection with rru_mode '%d' in clk_rate '%d'", $realtime, mode_operation, clk_rate);
        $fwrite(f_write_startstop_vcd, "%tps %d %d\n", $realtime, mode_operation, clk_rate);
      end
    end
    repeat (500) @(posedge clk160);
    $finish();

  end

  // receiver
  reg [15:0] rec_data;
  reg [15:0] rec_data_rs;
  reg rx_idle;
  reg rx_reg_header;
  reg rx_tile_trailer;
  reg rx_tile_header;
  reg rx_data;
  reg rx_special_k;

  int data_counter, data_read;
  int headers_from_same_strobe;
  reg empty;

  reg [1:0] last_region_header;

  reg [2:0] region_header_sent;

  reg [7:0] last_strobe_count;

  reg comparing_start, first_tile_header;

  wire rec_idle = rx_idle;
  always @(negedge clk160)
    rec_data <= #1 {rec_data, sbb_tx_data};
  assign rx_idle = rec_data == 16'hBEEF;

  initial begin

    rx_reg_header = 0;
    rx_tile_trailer = 0;
    rx_tile_header = 0;
    rx_data = 0;
    rx_special_k = 0;
    data_counter=0;
    data_read = 0;

    last_region_header = 0;
    last_strobe_count = 0;
    headers_from_same_strobe = 0;

    comparing_start = 0;

    repeat(10) @(posedge rec_idle);

    forever begin
      repeat(16) @(negedge clk160); @(posedge clk160);
      rec_data_rs = rec_data;
      rx_reg_header = (rec_data_rs[15:13] == MSBRegionHeader);
      rx_tile_trailer = (rec_data_rs[15:13] == MSBTileTrailer);
      rx_tile_header = (rec_data_rs[15:13] == MSBTileHeader);
      rx_data = (rec_data_rs[15] == MSBData);

      if (rx_tile_header == 1) begin
        data_counter = 0;
        last_strobe_count = rec_data_rs[12:5];

      first_tile_header = 1;
      region_header_sent = 0;

      if ((initial_strobe == 1) && ((start_strobe) == last_strobe_count))
           comparing_start = 1;
      else if (initial_strobe == 0)
         comparing_start = 0;

      if ((comparing_start == 1)&&(rec_data_rs[1] == 1)) begin

        if (rec_data_rs[0] == 1)
           $warning("WARNING: Integration period %d was skipped", last_strobe_count);
        else begin
           empty = 1;
           for (i = 0; i < 3; i = i + 1) begin
             if (num_pixel_hits[i][0] > 0)
                empty = 0;
           end
           if (empty == 0)
             $error("ERROR: Integration period %d supposed to be empty but it is not", last_strobe_count);
           else
             $display("Integration period %d empty", last_strobe_count);
        end


        for (i = 0; i < 3; i = i + 1) begin
           num_pixel_hits[i].pop_front();
        end

      end



      end

      if (rx_data == 1) begin
         data_counter = data_counter +1;
      end



      if (rx_reg_header  || rx_tile_trailer) begin


    if ((initial_strobe == 1) && ((start_strobe + 1) == last_strobe_count))
           comparing_start = 1;
        else if (initial_strobe == 0)
           comparing_start = 0;

        if (!first_tile_header) begin

           if (comparing_start == 1) begin
              data_read = num_pixel_hits[last_region_header].pop_front();
              if ((data_counter != data_read)) begin
               if (mode_operation) begin
                 if (data_counter != 0)
                   $error("ERROR: The maximum ammount of hits sent for region %d for integration time %d is %d, but %d hits were recorded", last_region_header, last_strobe_count, data_read, data_counter);

                 else
                   $warning("WARNING: Integration period %d was skipped dropping %d in region %d", last_strobe_count, data_read, last_region_header);

               end

               else begin
                 if (data_counter > data_read)
                   $error("ERROR: The maximum ammount of hits sent for region %d in integration time %d are %d, but %d hits were recorded", last_region_header, last_strobe_count, data_read, data_counter);
                 else
                   $warning("WARNING: Integration period %d was cropped, so only %d hits among the total %d hits in the region %d were recorded", last_strobe_count, data_counter, data_read, last_region_header);

               end

              end
              else
               $display("Total data sent for region %d in integration time %d correctly read %d hits of the %d expected", last_region_header, last_strobe_count, data_read, data_counter);
            end
        if (rx_reg_header)
               last_region_header = rec_data_rs[12:11];
            data_counter = 0;

         end else  begin
           if (rx_reg_header)
               last_region_header = rec_data_rs[12:11];
       first_tile_header = 0;
           data_counter = 0;
         end

      if (rx_reg_header)
        region_header_sent [rec_data_rs[12:11]] = 1;
      else begin
        for (i = 0; i < 3; i = i + 1) begin
              if (region_header_sent [i] == 0)
             num_pixel_hits[i].pop_front();
            end
      end

       end
       if (re_align) begin
        rec_data_rs = 16'bxxxxxxxxxxxxxxxx;
        rx_reg_header = 0;
        rx_tile_trailer = 0;
        rx_tile_header = 0;
        rx_data = 0;
        comparing_start = 0;

        repeat(8) @(posedge rec_idle);
          re_align = 0;
      end


    end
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
