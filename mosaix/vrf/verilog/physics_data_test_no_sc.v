`timescale 1ps / 1ps

`ifdef PIXEL_MATRIX_MODEL_SKELETON
  `define PIXEL_MATRIX_MODEL pixel_matrix_skeleton
  `define PIX_INJ_PATH_LEFT(r,dc)  physics_data_test_no_sc.pixel_matrix.gen_pixel_double_column[dc].double_column.gen_pixels[r].pixel_left.i_hit
  `define PIX_INJ_PATH_RIGHT(r,dc) physics_data_test_no_sc.pixel_matrix.gen_pixel_double_column[dc].double_column.gen_pixels[r].pixel_left.i_hit
`elsif PIXEL_MATRIX_MODEL_HL_MODEL
  `define PIXEL_MATRIX_MODEL pixel_matrix_hl_model
  `define PIX_INJ_PATH_LEFT(r,dc)  physics_data_test_no_sc.pixel_matrix.disc_out[r][2*dc]
  `define PIX_INJ_PATH_RIGHT(r,dc) physics_data_test_no_sc.pixel_matrix.disc_out[r][2*dc+1]
`else
  `define PIXEL_MATRIX_MODEL pixel_matrix_skeleton
  `define PIX_INJ_PATH_LEFT(r,dc)  physics_data_test_no_sc.pixel_matrix.gen_pixel_double_column[dc].double_column.gen_pixels[r].pixel_left.i_hit
  `define PIX_INJ_PATH_RIGHT(r,dc) physics_data_test_no_sc.pixel_matrix.gen_pixel_double_column[dc].double_column.gen_pixels[r].pixel_left.i_hit
`endif
module physics_data_test_no_sc;


    parameter NumbersOfDoubleColumns = 78;
    parameter NumbersOfRows          = 427;
    parameter AddrBitWidth           = $clog2(NumbersOfRows) + 1;
    parameter FifoDepth              = 128;
    parameter ModeOfOperation        = 1;

    localparam Clk2usPer             = 2_010_000;
    localparam Clk160MPeriod         =     6_250;
    localparam Clk2M5Period          =   400_000;

    //Communication link word parameters
    localparam MSBData = 1'b0;
    localparam MSBidle = 3'b101;
    localparam MSBTileHeader = 3'b110;
    localparam MSBTileTrailer = 3'b111;
    localparam MSBRegionHeader = 3'b100;

    `ifdef TMR


    reg [7:0] tile_addrA; // set by cell abutment at the tile level ({top_bottom(0-1), tile_addr(1-6)})
    reg [7:0] tile_addrB; // set by cell abutment at the tile level ({top_bottom(0-1), tile_addr(1-6)})
    reg [7:0] tile_addrC; // set by cell abutment at the tile level ({top_bottom(0-1), tile_addr(1-6)})

    // interface with sbb is differential
    reg [3:0] sbb_addrA;  // static addr
    reg [3:0] sbb_addrB;  // static addr
    reg [3:0] sbb_addrC;  // static addr
    reg sbb_clk;     // 160 MHz clock, differential
    reg sbb_rst_barA; // quasi-static; reset bar
    reg sbb_rst_barB; // quasi-static; reset bar
    reg sbb_rst_barC; // quasi-static; reset bar
    reg sbb_sync;    // very slow clock (>1us); async
    reg sbb_scclkA;
    reg sbb_scclkB;
    reg sbb_scclkC;
    reg sbb_scwrA;    //
    reg sbb_scwrB;    //
    reg sbb_scwrC;    //
    wire sbb_scrdA;    //
    wire sbb_scrdB;    //
    wire sbb_scrdC;    //
    wire sbb_tx_dataA; //
    wire sbb_tx_dataB; //
    wire sbb_tx_dataC; //

    reg ubias_scrdA;     // these interface the unit bias
    reg ubias_scrdB;     // these interface the unit bias
    reg ubias_scrdC;     // these interface the unit bias
    wire ubias_scrstA;
    wire ubias_scrstB;
    wire ubias_scrstC;
    wire ubias_scwrA;      // these interface the unit bias
    wire ubias_scwrB;      // these interface the unit bias
    wire ubias_scwrC;      // these interface the unit bias

    wire ubias_scclkA;    // these interface the unit bias
    wire ubias_scclkB;    // these interface the unit bias
    wire ubias_scclkC;    // these interface the unit bias

    wire [NumbersOfDoubleColumns-1:0]               pe_frame_pulseA;     // frame pulse
    wire [NumbersOfDoubleColumns-1:0]               pe_frame_pulseB;     // frame pulse
    wire [NumbersOfDoubleColumns-1:0]               pe_frame_pulseC;     // frame pulse
    wire [NumbersOfDoubleColumns-1:0]               pe_pixel_reset_barA; // clear pixel per submatrix
    wire [NumbersOfDoubleColumns-1:0]               pe_pixel_reset_barB; // clear pixel per submatrix
    wire [NumbersOfDoubleColumns-1:0]               pe_pixel_reset_barC; // clear pixel per submatrix
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_intgA;     // global integration FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_intgB;     // global integration FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_intgC;     // global integration FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_roA;     // global readout FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_roB;     // global readout FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_roC;     // global readout FF clear; level sensitive
    wire [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr;     // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    wire [NumbersOfDoubleColumns-1:0]               pe_valid_hit;      // high if there is data



    `else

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

    wire [NumbersOfDoubleColumns-1:0]               pe_frame_pulse;     // frame pulse
    wire [NumbersOfDoubleColumns-1:0]               pe_pixel_reset_bar; // clear pixel per submatrix
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_intg;      // global integration FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_ro;        // global readout FF clear; level sensitive
    wire [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr;      // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    wire [NumbersOfDoubleColumns-1:0]               pe_valid_hit;        // high if there is data

  `endif

  `ifdef TMR

    periphery_no_scTMR
    `ifndef NETLIST
        #(
        .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
        .NumbersOfRows(NumbersOfRows),
        .AddrBitWidth(AddrBitWidth),
        .FifoDepth(FifoDepth)
    )
    `endif
    dut (
        .tile_addr_iA(tile_addrA),
    .tile_addr_iB(tile_addrB),
    .tile_addr_iC(tile_addrC),
        .sbb_clk_p_iA(sbb_clk),
    .sbb_clk_p_iB(sbb_clk),
    .sbb_clk_p_iC(sbb_clk),
        .sbb_clk_n_iA(~sbb_clk),
    .sbb_clk_n_iB(~sbb_clk),
    .sbb_clk_n_iC(~sbb_clk),
        .sbb_rst_bar_p_iA(sbb_rst_barA),
    .sbb_rst_bar_p_iB(sbb_rst_barB),
    .sbb_rst_bar_p_iC(sbb_rst_barC),
        .sbb_rst_bar_n_iA(~sbb_rst_barA),
    .sbb_rst_bar_n_iB(~sbb_rst_barB),
    .sbb_rst_bar_n_iC(~sbb_rst_barC),
        .sbb_sync_p_iA(sbb_sync),
    .sbb_sync_p_iB(sbb_sync),
    .sbb_sync_p_iC(sbb_sync),
        .sbb_sync_n_iA(~sbb_sync),
    .sbb_sync_n_iB(~sbb_sync),
    .sbb_sync_n_iC(~sbb_sync),
        .sbb_scclk_p_iA(sbb_scclkA),
    .sbb_scclk_p_iB(sbb_scclkB),
    .sbb_scclk_p_iC(sbb_scclkC),
        .sbb_scclk_n_iA(~sbb_scclkA),
    .sbb_scclk_n_iB(~sbb_scclkB),
    .sbb_scclk_n_iC(~sbb_scclkC),
        .sbb_scwr_p_iA(sbb_scwrA),
    .sbb_scwr_p_iB(sbb_scwrB),
    .sbb_scwr_p_iC(sbb_scwrC),
        .sbb_scwr_n_iA(~sbb_scwrA),
    .sbb_scwr_n_iB(~sbb_scwrB),
    .sbb_scwr_n_iC(~sbb_scwrC),
        .sbb_scrd_p_oA(sbb_scrdA),
    .sbb_scrd_p_oB(sbb_scrdB),
    .sbb_scrd_p_oC(sbb_scrdC),

        .sbb_scrd_n_oA(),
    .sbb_scrd_n_oB(),
    .sbb_scrd_n_oC(),
        .sbb_tx_data_p_oA(sbb_tx_dataA),
    .sbb_tx_data_p_oB(sbb_tx_dataB),
    .sbb_tx_data_p_oC(sbb_tx_dataC),
        .sbb_tx_data_n_oA(),
    .sbb_tx_data_n_oB(),
    .sbb_tx_data_n_oC(),
        .ubias_scrd_iA(ubias_scrdA),
    .ubias_scrd_iB(ubias_scrdB),
    .ubias_scrd_iC(ubias_scrdC),
        .ubias_scrst_oA(ubias_scrstA),
    .ubias_scrst_oB(ubias_scrstB),
    .ubias_scrst_oC(ubias_scrstC),
        .ubias_scwr_oA(ubias_scwrA),
    .ubias_scwr_oB(ubias_scwrB),
    .ubias_scwr_oC(ubias_scwrC),

        .ubias_scclk_oA(ubias_scclkA),
    .ubias_scclk_oB(ubias_scclkB),
    .ubias_scclk_oC(ubias_scclkC),
        .pe_frame_pulse_oA(pe_frame_pulseA),
    .pe_frame_pulse_oB(pe_frame_pulseB),
    .pe_frame_pulse_oC(pe_frame_pulseC),
        .pe_pixel_reset_bar_oA(pe_pixel_reset_barA),
    .pe_pixel_reset_bar_oB(pe_pixel_reset_barB),
    .pe_pixel_reset_bar_oC(pe_pixel_reset_barC),

        .pe_clear_intg_oA(pe_clear_intgA),
    .pe_clear_intg_oB(pe_clear_intgB),
    .pe_clear_intg_oC(pe_clear_intgC),
        .pe_clear_ro_oA(pe_clear_roA),
    .pe_clear_ro_oB(pe_clear_roB),
    .pe_clear_ro_oC(pe_clear_roC),
        .pe_pixel_addr_iA(pe_pixel_addr),
    .pe_pixel_addr_iB(pe_pixel_addr),
    .pe_pixel_addr_iC(pe_pixel_addr),
        .pe_valid_hit_iA(pe_valid_hit),
    .pe_valid_hit_iB(pe_valid_hit),
    .pe_valid_hit_iC(pe_valid_hit)
    );

  `else
    periphery_no_sc
    `ifndef NETLIST
        #(
        .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
        .NumbersOfRows(NumbersOfRows),
        .AddrBitWidth(AddrBitWidth),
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
        .pe_frame_pulse_o(pe_frame_pulse),
        .pe_pixel_reset_bar_o(pe_pixel_reset_bar),
        .pe_clear_intg_o(pe_clear_intg),
        .pe_clear_ro_o(pe_clear_ro),
        .pe_pixel_addr_i(pe_pixel_addr),
        .pe_valid_hit_i(pe_valid_hit)
    );
  `endif

  // pixel matrix model
  `PIXEL_MATRIX_MODEL #(
    .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
    .NumbersOfRows(NumbersOfRows)
  ) pixel_matrix (
    // inouts
    `ifdef TMR
      .pe_frame_pulse_i(pe_frame_pulseA),  // frame pulse
      .pe_pixel_reset_bar_i(pe_pixel_reset_barA),  // clear pixel per submatrix
      .pe_clear_intg_i(pe_clear_intgA), // global integration FF clear, level sensitive
      .pe_clear_ro_i(pe_clear_roA),   // global readout FF clear, level sensitive
      .pe_pixel_addr_o(pe_pixel_addr), // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
      .pe_valid_hit_o(pe_valid_hit)  // high if there is data

    `else
      .pe_frame_pulse_i(pe_frame_pulse),  // frame pulse
      .pe_pixel_reset_bar_i(pe_pixel_reset_bar),  // clear pixel per submatrix
      .pe_clear_intg_i(pe_clear_intg), // global integration FF clear, level sensitive
      .pe_clear_ro_i(pe_clear_ro),   // global readout FF clear, level sensitive
      .pe_pixel_addr_o(pe_pixel_addr), // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
      .pe_valid_hit_o(pe_valid_hit)  // high if there is data

    `endif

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

  reg [15:0] sc_to_send;

  integer pe_addr=0;
  integer px_addr=0;
  integer tb_index=0;
  bit re_align;




  //Assign values to mode selection
  `ifdef TMR
    assign dut.cfg_wr_base_clk_rateA = tb_index;
    assign dut.cfg_wr_base_clk_rateB = tb_index;
    assign dut.cfg_wr_base_clk_rateC = tb_index;
    assign dut.cfg_wr_rru_modeA = ModeOfOperation;
    assign dut.cfg_wr_rru_modeB = ModeOfOperation;
    assign dut.cfg_wr_rru_modeC = ModeOfOperation;
    assign dut.cfg_wr_intg_window_modeA = 0;
    assign dut.cfg_wr_intg_window_modeB = 0;
    assign dut.cfg_wr_intg_window_modeC = 0;
  `else
    assign dut.cfg_wr_base_clk_rate = tb_index;
    assign dut.cfg_wr_rru_mode = ModeOfOperation;
    assign dut.cfg_wr_intg_window_mode = 0;

  `endif



  //Variables for reading input data
  integer collisions_pileup;
  int fd_data_in;
  parameter string DATA_IN_TXT = {"pixel_hits.txt"};
  integer input_data;
  integer num_pixel_hits [3] [$];
  int i;

  reg initial_strobe;
  reg [7:0] start_strobe;



  initial begin

      `ifdef TMR

        tile_addrA = 3;
    tile_addrB = 3;
    tile_addrC = 3;
         sbb_addrA = 4;
    sbb_addrB = 4;
    sbb_addrC = 4;
         sbb_rst_barA = 0;
    sbb_rst_barB = 0;
    sbb_rst_barC = 0;
         sbb_scwrA = 0;
    sbb_scwrB = 0;
    sbb_scwrC = 0;
         ubias_scrdA = 0;
    ubias_scrdB = 0;
    ubias_scrdC = 0;

      `else

         tile_addr = 3;
         sbb_addr = 4;
         sbb_rst_bar = 0;
         sbb_scwr = 0;
         ubias_scrd = 0;


      `endif


      re_align = 0;


      repeat (10) @(posedge clk160); #1;
      `ifdef TMR
        sbb_rst_barA = 1;
    sbb_rst_barB = 1;
    sbb_rst_barC = 1;

      `else
        sbb_rst_bar = 1;


      `endif


      @(posedge clk160);
      `ifdef TMR
        sbb_scwrA = 0;
    sbb_scwrB = 0;
    sbb_scwrC = 0;

      `else
        sbb_scwr = 0;


      `endif


      repeat (500) @(posedge clk160);

      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;


    for (tb_index = 0; tb_index < 2; tb_index = tb_index + 1 ) begin

      //Align to clock speed
      re_align = 1;

      repeat (500) @(posedge clk160); #1;
      $display("[%tps] Start of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      repeat (500) @(posedge clk160); #1;
      $display("[%tps] end   of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      // hardcoded stimuli
      repeat (500) @(posedge clk160); #1;
      $display("[%tps] Start of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      //This fork reads the data from the text file where physics data is stored
      fork begin


       //Try to open the file
       fd_data_in = $fopen(DATA_IN_TXT, "r");


       forever begin
         `ifdef TMR
        @(posedge physics_data_test_no_sc.dut.frame_pulseA);
         `else
        @(posedge physics_data_test_no_sc.dut.frame_pulse);

         `endif


         if(initial_strobe == 0) begin
           `ifdef TMR
             start_strobe = dut.cfg_ro_intg_window_counterA[7:0];
           `else
             start_strobe = dut.cfg_ro_intg_window_counter[7:0];
           `endif

     end

         initial_strobe = 1;

         //read collision pile-up value from file
         $fscanf(fd_data_in, "%0d", collisions_pileup);



         //Read all values of the different regions
         for (i = 0; i < 3; i = i + 1) begin
            $fscanf(fd_data_in, "%0d", input_data);
            num_pixel_hits[i].push_back(input_data);
         end

        end
      end
      join_none

      `include "physics_data_test_no_sc.stimuli"
      disable fork;

      $fclose(fd_data_in);
      repeat (10000) @(posedge clk160); #1;
      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;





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

  `ifdef TMR
     rec_data <= #1 {rec_data, sbb_tx_dataA};
  `else
     rec_data <= #1 {rec_data, sbb_tx_data};

  `endif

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

      if ((initial_strobe == 1) && ((start_strobe + 1) == last_strobe_count))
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
         //$display("Region trailer of region %d end after sending %d hits", rec_data_rs[12:11], data_counter);


    if ((initial_strobe == 1) && ((start_strobe + 1) == last_strobe_count))
           comparing_start = 1;
        else if (initial_strobe == 0)
           comparing_start = 0;

        if (!first_tile_header) begin

           if (comparing_start == 1) begin
              data_read = num_pixel_hits[last_region_header].pop_front();
              if ((data_counter != data_read)) begin
               if (ModeOfOperation) begin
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
          $sdf_annotate("truTMR.sdf", dut, ,"sdf.log");
      `else
          $sdf_annotate("tru.sdf", dut, ,"sdf.log");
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
