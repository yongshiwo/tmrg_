`timescale 1ps / 1ps

//Define backbone protocol values
`define MSBDATA 1'b0
`define MSBIDLE 3'b101
`define MSBTILEHEADER 3'b110
`define MSBTILETRAILER 3'b111
`define MSBREGIONHEADER 3'b100

module tru_with_pixel_model_physics_data_test;


  // parameters
  parameter NumbersOfPePerPixelMatrix   = 26;
  parameter NumbersOfRowsPerPixelMatrix = 427;
  parameter NumberOfRRUs                = 3;
  parameter FifoDepth                   = 128;
  parameter ModeOfOperation             = 1; // Select between mode of operation 0: Frame crop or 1: Frame drop

  localparam AddrBitWidth = $clog2(NumbersOfRowsPerPixelMatrix) + 1;
  localparam ClkPeriod = 3_120;  // 320 MHz

  // clock definition
  reg clk160;
  always #(ClkPeriod ) clk160 = !clk160;
  initial clk160 = 0;

  // strobe sync
  localparam Clk2usPer = 2_010_000;
  reg clk_2u_clk;
  always #(Clk2usPer/2) clk_2u_clk = !clk_2u_clk;
  initial clk_2u_clk = 0;



  // TRU instantiation
  wire clk_i;  // input clock
  reg rst_b_i;  // reset bar
  wire sync_i;

  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intg;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_ro;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hit;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr;
  reg cfg_wr_base_clk_rate_i;
  reg cfg_wr_intg_window_mode_i;
  reg [14:0] cfg_wr_intg_window_gen_counter_threshold_i;
  wire [15:0] cfg_ro_intg_window_counter_o;
  reg cfg_rru_mode_i;

  assign clk_i=clk160;
  assign sync_i=clk_2u_clk;



  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_bar ;

  wire any_pe_valid_hit;
  wire any_pe_pixel_addr;
  wire any_pe_frame_pulse;
  assign any_pe_valid_hit = |pe_valid_hit;
  assign any_pe_pixel_addr = |pe_pixel_addr;
  assign any_pe_frame_pulse = |pe_frame_pulse;

  assign pe_pixel_reset_bar = ~pe_pixel_reset;

  pixel_matrix #(
      .NumbersOfDoubleColumns(NumberOfRRUs*NumbersOfPePerPixelMatrix),
      .NumbersOfRows(NumbersOfRowsPerPixelMatrix)
  ) pixel_matrix (
      .pe_frame_pulse_i(pe_frame_pulse),
      .pe_pixel_reset_bar_i(pe_pixel_reset_bar),
      .pe_clear_intg_i(pe_clear_intg),
      .pe_clear_ro_i(pe_clear_ro),
      .pe_pixel_addr_o(pe_pixel_addr),
      .pe_valid_hit_o(pe_valid_hit)
  );





`ifdef TMR

  wire clk_iA = clk_i;
  wire clk_iB = clk_i;
  wire clk_iC = clk_i;
  wire rst_b_iA = rst_b_i;
  wire rst_b_iB = rst_b_i;
  wire rst_b_iC = rst_b_i;
  wire sync_iA = sync_i;
  wire sync_iB = sync_i;
  wire sync_iC = sync_i;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addrA = pe_pixel_addr;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addrB = pe_pixel_addr;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addrC = pe_pixel_addr;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hitA = pe_valid_hit;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hitB = pe_valid_hit;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hitC = pe_valid_hit;
  wire cfg_wr_base_clk_rate_iA = cfg_wr_base_clk_rate_i;
  wire cfg_wr_base_clk_rate_iB = cfg_wr_base_clk_rate_i;
  wire cfg_wr_base_clk_rate_iC = cfg_wr_base_clk_rate_i;
  wire cfg_wr_intg_window_mode_iA = cfg_wr_intg_window_mode_i;
  wire cfg_wr_intg_window_mode_iB = cfg_wr_intg_window_mode_i;
  wire cfg_wr_intg_window_mode_iC = cfg_wr_intg_window_mode_i;
  wire [14:0] cfg_wr_intg_window_gen_counter_threshold_iA = cfg_wr_intg_window_gen_counter_threshold_i;
  wire [14:0] cfg_wr_intg_window_gen_counter_threshold_iB = cfg_wr_intg_window_gen_counter_threshold_i;
  wire [14:0] cfg_wr_intg_window_gen_counter_threshold_iC = cfg_wr_intg_window_gen_counter_threshold_i;
  wire cfg_rru_mode_iA = cfg_rru_mode_i;
  wire cfg_rru_mode_iB = cfg_rru_mode_i;
  wire cfg_rru_mode_iC = cfg_rru_mode_i;

  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulseA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_resetA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intgA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_roA;
  wire [15:0] cfg_ro_intg_window_counter_oA;
  wire tx_data_oA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulseB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_resetB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intgB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_roB;
  wire [15:0] cfg_ro_intg_window_counter_oB;
  wire tx_data_oB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulseC;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_resetC;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intgC;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_roC;
  wire [15:0] cfg_ro_intg_window_counter_oC;
  wire tx_data_oC;


  assign pe_frame_pulse = pe_frame_pulseA;
  assign pe_pixel_reset = pe_pixel_resetA;
  assign pe_clear_intg = pe_clear_intgA;
  assign cfg_ro_intg_window_counter_o = cfg_ro_intg_window_counter_oA;
  assign tx_data_o = tx_data_oA;
  assign pe_clear_ro = pe_clear_roA;










  truTMR
  `ifndef NETLIST
  #(
    .NumbersOfPePerPixelMatrix(NumbersOfPePerPixelMatrix),
    .NumbersOfRowsPerPixelMatrix(NumbersOfRowsPerPixelMatrix),
    .NumberOfRRUs(NumberOfRRUs),
    .FifoDepth(FifoDepth)
  )
  `endif
  dut (
    .clk_i(clk_i),
    .rst_b_i(rst_b_i),
    .sync_i(sync_i),

    .pe_frame_pulse_o(pe_frame_pulse),
    .pe_pixel_reset_o(pe_pixel_reset),
    .pe_clear_intg_o(pe_clear_intg),
    .pe_clear_ro_o(pe_clear_ro),
    .pe_pixel_addr_i(pe_pixel_addr),
    .pe_valid_hit_i(pe_valid_hit),
    .tx_data_o(tx_data_o),

    .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
    .cfg_wr_intg_window_mode_i(cfg_wr_intg_window_mode_i),
    .cfg_wr_intg_window_gen_counter_threshold_i(cfg_wr_intg_window_gen_counter_threshold_i),
    .cfg_ro_intg_window_counter_o(cfg_ro_intg_window_counter_o),
    .cfg_rru_mode_i(ModeOfOperation)
  );

`else
  tru
  `ifndef NETLIST
  #(
    .NumbersOfPePerPixelMatrix(NumbersOfPePerPixelMatrix),
    .NumbersOfRowsPerPixelMatrix(NumbersOfRowsPerPixelMatrix),
    .NumberOfRRUs(NumberOfRRUs),
    .FifoDepth(FifoDepth)
  )
  `endif
  dut (
    .clk_i(clk_i),
    .rst_b_i(rst_b_i),
    .sync_i(sync_i),

    .pe_frame_pulse_o(pe_frame_pulse),
    .pe_pixel_reset_o(pe_pixel_reset),
    .pe_clear_intg_o(pe_clear_intg),
    .pe_clear_ro_o(pe_clear_ro),
    .pe_pixel_addr_i(pe_pixel_addr),
    .pe_valid_hit_i(pe_valid_hit),
    .tx_data_o(tx_data_o),

    .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
    .cfg_wr_intg_window_mode_i(cfg_wr_intg_window_mode_i),
    .cfg_wr_intg_window_gen_counter_threshold_i(cfg_wr_intg_window_gen_counter_threshold_i),
    .cfg_ro_intg_window_counter_o(cfg_ro_intg_window_counter_o),
    .cfg_rru_mode_i(ModeOfOperation)
  );
`endif
  integer pe_addr=0;
  integer px_addr=0;
  integer tb_index=0;


  //Variables for reading input data
  integer collisions_pileup;
  int fd_data_in;
  parameter string DATA_IN_TXT = {"../../../../../pixel_matrix/physics_data/"
            , $sformatf("%0d",50)
            , "_frames/"
            , $sformatf("%0d",NumberOfRRUs)
            , "_regions/"
            , $sformatf("%0d",10)
            , "_integration_time/trial_"
            , $sformatf("%0d",0)
            , ".txt"};
  integer input_data;
  integer num_pixel_hits [NumberOfRRUs] [$];
  int i;

  reg initial_strobe;
  reg [7:0] start_strobe;



  initial begin

    cfg_wr_intg_window_mode_i = 0;
      cfg_rru_mode_i = 0;
      cfg_wr_intg_window_gen_counter_threshold_i = 0;
      rst_b_i = 0;


      repeat (10) @(posedge clk_i); #1;
      rst_b_i = 1;


      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;


    for (tb_index = 0; tb_index < 2; tb_index = tb_index + 1 ) begin


      cfg_wr_base_clk_rate_i = tb_index;

      repeat (500) @(posedge clk_i); #1;
      $display("[%tps] Start of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      repeat (500) @(posedge clk_i); #1;
      $display("[%tps] end   of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      // hardcoded stimuli
      repeat (500) @(posedge clk_i); #1;
      $display("[%tps] Start of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      //This fork reads the data from the text file where physics data is stored
      fork begin


       //Try to open the file
       fd_data_in = $fopen(DATA_IN_TXT, "r");

       forever begin
         `ifdef TMR
        @(posedge tru_with_pixel_model_physics_data_test.dut.frame_pulseA);
         `else
        @(posedge tru_with_pixel_model_physics_data_test.dut.frame_pulse);

         `endif


         if(initial_strobe == 0)
           start_strobe = cfg_ro_intg_window_counter_o[7:0];

         initial_strobe = 1;

         //read collision pile-up value from file
         $fscanf(fd_data_in, "%0d", collisions_pileup);



         //Read all values of the different regions
         for (i = 0; i < NumberOfRRUs; i = i + 1) begin
            $fscanf(fd_data_in, "%0d", input_data);
            num_pixel_hits[i].push_back(input_data);
         end

        end
      end
      join_none
      `include "tru_with_pixel_model_physics_data_test.stimuli"
      disable fork;

      $fclose(fd_data_in);
      repeat (10000) @(posedge clk_i); #1;
      initial_strobe = 0;
      start_strobe = 7'bxxxxxxx;





    end



    repeat (500) @(posedge clk_i);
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

  reg [NumberOfRRUs-1:0] region_header_sent;

  reg [7:0] last_strobe_count;

  reg cfg_wr_base_clk_rate_reg;

  reg comparing_start, first_tile_header;

  wire rec_idle = rx_idle;
  always @(negedge clk_i) rec_data <= #1 {rec_data, tx_data_o};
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

    cfg_wr_base_clk_rate_reg = cfg_wr_base_clk_rate_i;




    forever begin
      repeat(16) @(negedge clk_i); @(posedge clk_i);
      rec_data_rs = rec_data;
      rx_reg_header = (rec_data_rs[15:13] == `MSBREGIONHEADER);
      rx_tile_trailer = (rec_data_rs[15:13] == `MSBTILETRAILER);
      rx_tile_header = (rec_data_rs[15:13] == `MSBTILEHEADER);
      rx_data = (rec_data_rs[15] == `MSBDATA);

      if (rx_tile_header == 1) begin
        data_counter = 0;
        last_strobe_count = rec_data_rs[12:5];

      first_tile_header = 1;
      region_header_sent = 0;

      if ((comparing_start == 1)&&(rec_data_rs[1] == 1)) begin

        if (rec_data_rs[0] == 1)
           $warning("WARNING: Integration period %d was skipped", last_strobe_count);
        else begin
           empty = 1;
           for (i = 0; i < NumberOfRRUs; i = i + 1) begin
             if (num_pixel_hits[i][0] > 0)
                empty = 0;
           end
           if (empty == 0)
             $error("ERROR: Integration period %d supposed to be empty but it is not", last_strobe_count);
           else
             $display("Integration period %d empty", last_strobe_count);
        end


        for (i = 0; i < NumberOfRRUs; i = i + 1) begin
           num_pixel_hits[i].pop_front();
        end

      end



      end

      if (rx_data == 1) begin
         data_counter = data_counter+1;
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
        for (i = 0; i < NumberOfRRUs; i = i + 1) begin
              if (region_header_sent [i] == 0)
             num_pixel_hits[i].pop_front();
            end
      end

       end
       if (cfg_wr_base_clk_rate_reg == !cfg_wr_base_clk_rate_i) begin
        rec_data_rs = 16'bxxxxxxxxxxxxxxxx;
        rx_reg_header = 0;
        rx_tile_trailer = 0;
        rx_tile_header = 0;
        rx_data = 0;
    comparing_start = 0;

        repeat(8) @(posedge rec_idle);
          cfg_wr_base_clk_rate_reg = cfg_wr_base_clk_rate_i;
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
