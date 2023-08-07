`timescale 1ps / 1ps


module tru_sanity_test;


  // parameters
  parameter NumbersOfPePerPixelMatrix   = 26;
  parameter NumbersOfRowsPerPixelMatrix = 427;
  parameter NumberOfRRUs                = 3;
  parameter FifoDepth                   = 100;

  localparam AddrBitWidth = $clog2(NumbersOfRowsPerPixelMatrix) + 1;
  localparam ClkPeriod = 3_120;  // 320 MHz

  // clock definition
  reg clk320;
  always #(ClkPeriod / 2) clk320 = !clk320;
  initial clk320 = 0;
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

  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse_o;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_o;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intg_o;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_ro_o;
  reg [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hit_i;
  reg [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr_i;
  reg cfg_wr_base_clk_rate_i;
  reg cfg_wr_intg_window_mode_i;
  reg [14:0] cfg_wr_intg_window_gen_counter_threshold_i;
  wire [15:0] cfg_ro_intg_window_counter_o;
  reg cfg_rru_mode_i;

  assign clk_i=clk160;
  assign sync_i=clk_2u_clk;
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
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr_iA = pe_pixel_addr_i;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr_iB = pe_pixel_addr_i;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr_iC = pe_pixel_addr_i;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hit_iA = pe_valid_hit_i;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hit_iB = pe_valid_hit_i;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hit_iC = pe_valid_hit_i;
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

  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse_oA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_oA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intg_oA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_ro_oA;
  wire [15:0] cfg_ro_intg_window_counter_oA;
  wire tx_data_oA;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse_oB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_oB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intg_oB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_ro_oB;
  wire [15:0] cfg_ro_intg_window_counter_oB;
  wire tx_data_oB;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse_oC;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_oC;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intg_oC;
  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_ro_oC;
  wire [15:0] cfg_ro_intg_window_counter_oC;
  wire tx_data_oC;


  assign pe_frame_pulse_o = pe_frame_pulse_oA;
  assign pe_pixel_reset_o = pe_pixel_reset_oA;
  assign pe_clear_intg_o = pe_clear_intg_oA;
  assign cfg_ro_intg_window_counter_o = cfg_ro_intg_window_counter_oA;
  assign tx_data_o = tx_data_oA;
  assign pe_clear_ro_o = pe_clear_ro_oA;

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

    .pe_frame_pulse_o(pe_frame_pulse_o),
    .pe_pixel_reset_o(pe_pixel_reset_o),
    .pe_clear_intg_o(pe_clear_intg_o),
    .pe_clear_ro_o(pe_clear_ro_o),
    .pe_pixel_addr_i(pe_pixel_addr_i),
    .pe_valid_hit_i(pe_valid_hit_i),
    .tx_data_o(tx_data_o),

    .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
    .cfg_wr_intg_window_mode_i(cfg_wr_intg_window_mode_i),
    .cfg_wr_intg_window_gen_counter_threshold_i(cfg_wr_intg_window_gen_counter_threshold_i),
    .cfg_ro_intg_window_counter_o(cfg_ro_intg_window_counter_o),
    .cfg_rru_mode_i(cfg_rru_mode_i)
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

    .pe_frame_pulse_o(pe_frame_pulse_o),
    .pe_pixel_reset_o(pe_pixel_reset_o),
    .pe_clear_intg_o(pe_clear_intg_o),
    .pe_clear_ro_o(pe_clear_ro_o),
    .pe_pixel_addr_i(pe_pixel_addr_i),
    .pe_valid_hit_i(pe_valid_hit_i),
    .tx_data_o(tx_data_o),

    .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
    .cfg_wr_intg_window_mode_i(cfg_wr_intg_window_mode_i),
    .cfg_wr_intg_window_gen_counter_threshold_i(cfg_wr_intg_window_gen_counter_threshold_i),
    .cfg_ro_intg_window_counter_o(cfg_ro_intg_window_counter_o),
    .cfg_rru_mode_i(cfg_rru_mode_i)
  );
`endif
  integer pe_addr=0;
  integer px_addr=0;
  integer tb_index=0;
  initial begin

    cfg_wr_intg_window_mode_i = 0;
      cfg_rru_mode_i = 0;
      cfg_wr_intg_window_gen_counter_threshold_i = 0;
      rst_b_i = 0;
      pe_pixel_addr_i = {NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1{1'b0}};

      pe_valid_hit_i = 0;

      repeat (10) @(posedge clk_i); #1;
      rst_b_i = 1;






    for (tb_index = 0; tb_index < 2; tb_index = tb_index + 1 ) begin


      cfg_wr_base_clk_rate_i = tb_index;

      repeat (500) @(posedge clk_i); #1;
      $display("[%tps] Start of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      repeat (500) @(posedge clk_i); #1;
      $display("[%tps] end   of idle in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      // hardcoded stimuli
      repeat (500) @(posedge clk_i); #1;
      $display("[%tps] Start of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);

      fork
        begin
          @(posedge pe_frame_pulse_o); #1;

          pe_valid_hit_i = pe_valid_hit_i |  1 << 4;
          pe_pixel_addr_i[4*AddrBitWidth+:AddrBitWidth] = 6;

          pe_valid_hit_i = pe_valid_hit_i |  1 << 6;
          pe_pixel_addr_i[6*AddrBitWidth+:AddrBitWidth] = 10;

          pe_valid_hit_i = pe_valid_hit_i |  1 << 12;
          pe_pixel_addr_i[12*AddrBitWidth+:AddrBitWidth] = 15;

          pe_valid_hit_i = pe_valid_hit_i |  1 << 27;
          pe_pixel_addr_i[27*AddrBitWidth+:AddrBitWidth] = 15;

          pe_valid_hit_i = pe_valid_hit_i |  1 << 54;
          pe_pixel_addr_i[54*AddrBitWidth+:AddrBitWidth] = 9;

          pe_valid_hit_i = pe_valid_hit_i |  1 << 71;
          pe_pixel_addr_i[71*AddrBitWidth+:AddrBitWidth] = 9;
        end

        begin
          @(negedge pe_pixel_reset_o[4]);
          pe_valid_hit_i[4] = 0;
          pe_pixel_addr_i[4*AddrBitWidth+:AddrBitWidth] = 0;
        end

        begin
          @(negedge pe_pixel_reset_o[6]);
          pe_valid_hit_i[6] = 0;
          pe_pixel_addr_i[6*AddrBitWidth+:AddrBitWidth] = 0;
        end

        begin
          @(negedge pe_pixel_reset_o[12]);
          pe_valid_hit_i[12] = 0;
          pe_pixel_addr_i[12*AddrBitWidth+:AddrBitWidth] = 0;
        end

        begin
          @(negedge pe_pixel_reset_o[27]);
          pe_valid_hit_i[27] = 0;
          pe_pixel_addr_i[27*AddrBitWidth+:AddrBitWidth] = 0;
        end

        begin
          @(negedge pe_pixel_reset_o[54]);
          pe_valid_hit_i[54] = 0;
          pe_pixel_addr_i[54*AddrBitWidth+:AddrBitWidth] = 0;
        end
        begin
          @(negedge pe_pixel_reset_o[71]);
          pe_valid_hit_i[71] = 0;
          pe_pixel_addr_i[71*AddrBitWidth+:AddrBitWidth] = 0;
        end
    begin
      repeat (1000) @(posedge clk_i); #1;
    end
      join
      $display("[%tps] Endof of hit injection in cfg_wr_base_clk_rate_i '%d'", $realtime, tb_index);



    end

    repeat (500) @(posedge clk_i);
    $finish();

  end

  // receiver
  reg [15:0] rec_data;
  reg [15:0] rec_data_rs;
  reg rx_idle;
  reg rx_reg_header;
  reg rx_reg_trailer;
  reg rx_data;
  reg rx_special_k;

  reg cfg_wr_base_clk_rate_reg;

  wire rec_idle = rx_idle;
  always @(negedge clk_i) rec_data <= #1 {rec_data, tx_data_o};
  assign rx_idle = rec_data == 16'hBEEF;





  initial begin

    rx_reg_header = 0;
    rx_reg_trailer = 0;
    rx_data = 0;
    rx_special_k = 0;

    repeat(10) @(posedge rec_idle);

    cfg_wr_base_clk_rate_reg = cfg_wr_base_clk_rate_i;

    forever begin
      repeat(16) @(negedge clk_i); @(posedge clk_i);
      rec_data_rs = rec_data;
      rx_reg_header = (rec_data_rs[15:13] == `MSBREGIONHEADER);
      rx_reg_trailer = (rec_data_rs[15:13] == `MSBREGIONTRAILER);
      rx_data = (rec_data_rs[15] == `MSBDATA);
      rx_special_k = (rec_data_rs[15:13] == `MSBSPECIALK);
      if (cfg_wr_base_clk_rate_reg == !cfg_wr_base_clk_rate_i) begin
        rec_data_rs = 16'bxxxxxxxxxxxxxxxx;
    rx_reg_header = 0;
        rx_reg_trailer = 0;
        rx_data = 0;
        rx_special_k = 0;
    repeat(2) @(posedge rec_idle);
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
