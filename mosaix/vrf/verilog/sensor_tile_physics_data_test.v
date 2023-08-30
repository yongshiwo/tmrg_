`timescale 1ps / 1ps

`define PIX_INJ_PATH_LEFT(r,
                          dc) \
sensor_tile_physics_data_test.dut.pixel_matrix_wrapper_inst.gen_top_tile_0.pixel_matrix_inst.i_hit[r][2*dc]
`define PIX_INJ_PATH_RIGHT(r,
                           dc) \
sensor_tile_physics_data_test.dut.pixel_matrix_wrapper_inst.gen_top_tile_0.pixel_matrix_inst.i_hit[r][2*dc+1]

`define FRAME_PULSE_POSEDGE @(posedge sensor_tile_physics_data_test.dut.periphery_inst.frame_pulse);

`define FRAME_PULSE_NEGEDGE @(negedge sensor_tile_physics_data_test.dut.periphery_inst.frame_pulse);

module sensor_tile_physics_data_test;


  localparam NumberOfCols = 156;
  localparam NumberOfRows = 427;
  localparam AddrBitWidth = $clog2(NumberOfRows) + 1;
  localparam FifoDepth = 128;
  localparam SensorTileIndex = 0;
  localparam ModeOfOperation = 1;

  localparam Clk2usPer = 2_010_000;
  localparam Clk160MPeriod = 6_250;
  localparam Clk2M5Period = 400_000;

  //Communication link word parameters
  localparam MSBData = 1'b0;
  localparam MSBidle = 3'b101;
  localparam MSBTileHeader = 3'b110;
  localparam MSBTileTrailer = 3'b111;
  localparam MSBRegionHeader = 3'b100;

  // clock definition
  reg clk160M;
  always #(Clk160MPeriod / 2) clk160M = !clk160M;
  initial clk160M = 0;

  // strobe sync
  reg clk_2u_clk;
  always #(Clk2usPer / 2) clk_2u_clk = !clk_2u_clk;
  initial clk_2u_clk = 0;

  // slow control clk
  reg clk2M5;
  always #(Clk2M5Period / 2) clk2M5 = !clk2M5;
  initial clk2M5 = 0;

  reg  [4:0] addr_local;
  wire [4:0] addr_local_p;
  assign addr_local_p = addr_local;
  wire [4:0] addr_local_n;
  assign addr_local_n = ~addr_local;

  wire clk_local_p;
  assign clk_local_p = clk160M;
  wire clk_local_n;
  assign clk_local_n = ~clk160M;

  reg  rst_bar_local;
  wire rst_bar_local_p;
  assign rst_bar_local_p = rst_bar_local;
  wire rst_bar_local_n;
  assign rst_bar_local_n = ~rst_bar_local;

  reg  sync_local;
  wire sync_local_p;
  assign sync_local_p = clk_2u_clk;
  wire sync_local_n;
  assign sync_local_n = ~clk_2u_clk;

  reg  scclk_local;
  wire scclk_local_p;
  assign scclk_local_p = clk2M5;
  wire scclk_local_n;
  assign scclk_local_n = ~clk2M5;

  reg  scwr_local;
  wire scwr_local_p;
  assign scwr_local_p = ~scwr_local;
  wire scwr_local_n;
  assign scwr_local_n = scwr_local;

  wire scrd_local_p;
  wire scrd_local_n;

  wire tx_data_local_p;
  wire tx_data_local_n;

  wire pmclk_local_p;
  assign pmclk_local_p = clk2M5;
  wire pmclk_local_n;
  assign pmclk_local_n = ~clk2M5;

  reg  pmrstb_local;
  wire pmrstb_local_p;
  assign pmrstb_local_p = pmrstb_local;
  wire pmrstb_local_n;
  assign pmrstb_local_n = ~pmrstb_local;

  reg  pmwr_local;
  wire pmwr_local_p;
  assign pmwr_local_p = pmwr_local;
  wire pmwr_local_n;
  assign pmwr_local_n = ~pmwr_local;

  wire pmrd_local_p;
  wire pmrd_local_n;

  wire imon_pad_io;
  wire vmon_pad_io;
  wire vref_pad_io;

  // sensor unit instantiation
  sensor_tile #(
      .SensorTileIndex(SensorTileIndex),
      .Top1Bottom0(SensorTileIndex < 6),
      .NumberOfCols(NumberOfCols),
      .NumberOfRows(NumberOfRows),
      .FifoDepth(FifoDepth)
  ) dut (
      .sbb_addr_p_i(addr_local_p),
      .sbb_addr_n_i(addr_local_n),
      .sbb_clk_p_i(clk_local_p),
      .sbb_clk_n_i(clk_local_n),
      .sbb_rst_bar_p_i(rst_bar_local_p),
      .sbb_rst_bar_n_i(rst_bar_local_n),
      .sbb_sync_p_i(sync_local_p),
      .sbb_sync_n_i(sync_local_n),
      .sbb_scclk_p_i(scclk_local_p),
      .sbb_scclk_n_i(scclk_local_n),
      .sbb_scwr_p_i(scwr_local_p),
      .sbb_scwr_n_i(scwr_local_n),
      .sbb_scrd_p_o(scrd_local_p),
      .sbb_scrd_n_o(scrd_local_n),
      .sbb_tx_data_p_o(tx_data_local_p),
      .sbb_tx_data_n_o(tx_data_local_n),
      .sbb_pmclk_p_i(pmclk_local_p),
      .sbb_pmclk_n_i(pmclk_local_n),
      .sbb_pmrstb_p_i(pmrstb_local_p),
      .sbb_pmrstb_n_i(pmrstb_local_n),
      .sbb_pmwr_p_i(pmwr_local_p),
      .sbb_pmwr_n_i(pmwr_local_n),
      .sbb_pmrd_p_o(pmrd_local_p),
      .sbb_pmrd_n_o(pmrd_local_n),
      .imon_pad_io(imon_pad_io),
      .vmon_pad_io(vmon_pad_io),
      .vref_pad_io(vref_pad_io)
  );

  assign sbb_clk  = clk160M;
  assign sbb_sync = clk_2u_clk;

  reg [15:0] sc_to_send;

  integer pe_addr = 0;
  integer px_addr = 0;
  integer tb_index = 0;
  bit re_align;




  //Assign values to mode selection, supply strength used to overlap any other assign into these wires
`ifdef TMR
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_base_clk_rateA = tb_index;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_base_clk_rateB = tb_index;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_base_clk_rateC = tb_index;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_rru_modeA = ModeOfOperation;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_rru_modeB = ModeOfOperation;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_rru_modeC = ModeOfOperation;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_intg_window_modeA = 0;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_intg_window_modeB = 0;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_intg_window_modeC = 0;
`else
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_base_clk_rate = tb_index;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_rru_mode = ModeOfOperation;
  assign (supply1, supply0) dut.periphery_inst.cfg_wr_intg_window_mode = 0;
`endif



  //Variables for reading input data
  integer collisions_pileup;
  int fd_data_in;
  parameter string DATA_IN_TXT = {"pixel_hits.txt"};
  integer input_data;
  integer num_pixel_hits[3][$];
  int i;

  reg initial_strobe;
  reg [7:0] start_strobe;



  initial begin

    addr_local = 3;
    rst_bar_local = 0;
    pmrstb_local = 0;
    sync_local = 0;
    scclk_local = 0;
    scwr_local = 0;
    pmwr_local = 0;


    re_align = 0;


    repeat (10) @(posedge clk160M);
    #1;

`ifdef TMR
    rst_bar_localA = 1;
    rst_bar_localB = 1;
    rst_bar_localC = 1;
`else
    rst_bar_local = 1;
`endif


    @(posedge clk160M);


    repeat (500) @(posedge clk160M);

    initial_strobe = 0;
    start_strobe   = 7'bxxxxxxx;


    for (tb_index = 0; tb_index < 2; tb_index = tb_index + 1) begin

      //Align to clock speed
      re_align = 1;

      repeat (500) @(posedge clk160M);
      #1;
      $display("[%tps] Start of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      repeat (500) @(posedge clk160M);
      #1;
      $display("[%tps] end   of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      // hardcoded stimuli
      repeat (500) @(posedge clk160M);
      #1;
      $display("[%tps] Start of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      //This fork reads the data from the text file where physics data is stored
      fork
        begin


          //Try to open the file
          fd_data_in = $fopen(DATA_IN_TXT, "r");


          forever begin
`ifdef TMR
            @(posedge sensor_tile_physics_data_test.dut.periphery_inst.frame_pulseA);
`else
            @(posedge sensor_tile_physics_data_test.dut.periphery_inst.frame_pulse);

`endif


            if (initial_strobe == 0) begin
`ifdef TMR
              start_strobe = dut.periphery_inst.cfg_ro_intg_window_counterA[7:0];
`else
              start_strobe = dut.periphery_inst.cfg_ro_intg_window_counter[7:0];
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

      `include "sensor_tile_physics_data_test.stimuli"
      disable fork;

      $fclose(fd_data_in);
      repeat (10000) @(posedge clk160M);
      #1;
      initial_strobe = 0;
      start_strobe   = 7'bxxxxxxx;





    end



    repeat (500) @(posedge clk160M);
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
  always @(negedge clk160M)

`ifdef TMR
  rec_data <= #1{
    rec_data, tx_data_local_pA
  };
`else
  rec_data <= #1{
    rec_data, tx_data_local_p
  };

`endif

  assign rx_idle = rec_data == 16'hBEEF;





  initial begin

    rx_reg_header = 0;
    rx_tile_trailer = 0;
    rx_tile_header = 0;
    rx_data = 0;
    rx_special_k = 0;
    data_counter = 0;
    data_read = 0;

    last_region_header = 0;
    last_strobe_count = 0;
    headers_from_same_strobe = 0;

    comparing_start = 0;

    repeat (10) @(posedge rec_idle);




    forever begin
      repeat (16) @(negedge clk160M);
      @(posedge clk160M);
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

        if ((initial_strobe == 1) && ((start_strobe + 1) == last_strobe_count)) comparing_start = 1;
        else if (initial_strobe == 0) comparing_start = 0;

        if ((comparing_start == 1) && (rec_data_rs[1] == 1)) begin

          if (rec_data_rs[0] == 1)
            $warning("WARNING: Integration period %d was skipped", last_strobe_count);
          else begin
            empty = 1;
            for (i = 0; i < 3; i = i + 1) begin
              if (num_pixel_hits[i][0] > 0) empty = 0;
            end
            if (empty == 0)
              $error(
                  "ERROR: Integration period %d supposed to be empty but it is not",
                  last_strobe_count
              );
            else $display("Integration period %d empty", last_strobe_count);
          end


          for (i = 0; i < 3; i = i + 1) begin
            num_pixel_hits[i].pop_front();
          end

        end



      end

      if (rx_data == 1) begin
        data_counter = data_counter + 1;
      end



      if (rx_reg_header || rx_tile_trailer) begin
        //$display("Region trailer of region %d end after sending %d hits", rec_data_rs[12:11], data_counter);


        if ((initial_strobe == 1) && ((start_strobe + 1) == last_strobe_count)) comparing_start = 1;
        else if (initial_strobe == 0) comparing_start = 0;

        if (!first_tile_header) begin

          if (comparing_start == 1) begin
            data_read = num_pixel_hits[last_region_header].pop_front();
            if ((data_counter != data_read)) begin
              if (ModeOfOperation) begin
                if (data_counter != 0)
                  $error(
                      "ERROR: The maximum ammount of hits sent for region %d for integration time %d is %d, but %d hits were recorded",
                      last_region_header,
                      last_strobe_count,
                      data_read,
                      data_counter
                  );

                else
                  $warning(
                      "WARNING: Integration period %d was skipped dropping %d in region %d",
                      last_strobe_count,
                      data_read,
                      last_region_header
                  );

              end else begin
                if (data_counter > data_read)
                  $error(
                      "ERROR: The maximum ammount of hits sent for region %d in integration time %d are %d, but %d hits were recorded",
                      last_region_header,
                      last_strobe_count,
                      data_read,
                      data_counter
                  );
                else
                  $warning(
                      "WARNING: Integration period %d was cropped, so only %d hits among the total %d hits in the region %d were recorded",
                      last_strobe_count,
                      data_counter,
                      data_read,
                      last_region_header
                  );

              end

            end else
              $display(
                  "Total data sent for region %d in integration time %d correctly read %d hits of the %d expected",
                  last_region_header,
                  last_strobe_count,
                  data_read,
                  data_counter
              );
          end
          if (rx_reg_header) last_region_header = rec_data_rs[12:11];
          data_counter = 0;

        end else begin
          if (rx_reg_header) last_region_header = rec_data_rs[12:11];
          first_tile_header = 0;
          data_counter = 0;
        end

        if (rx_reg_header) region_header_sent[rec_data_rs[12:11]] = 1;
        else begin
          for (i = 0; i < 3; i = i + 1) begin
            if (region_header_sent[i] == 0) num_pixel_hits[i].pop_front();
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

        repeat (8) @(posedge rec_idle);
        re_align = 0;
      end


    end
  end




  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("truTMR.sdf", dut,, "sdf.log");
`else
  $sdf_annotate("tru.sdf", dut,, "sdf.log");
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
