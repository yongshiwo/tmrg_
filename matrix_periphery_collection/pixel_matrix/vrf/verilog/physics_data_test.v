`timescale 1ps / 1ps

module physics_data_test;

  localparam ClkPeriod = 25_000;
  reg clk, frame_clk;

  int clk_count;

  parameter ClkCountLimit = 20; // Indicate the frame period, 200 means 10us integration period. 20 is 1 us, but it helps to obserbs if the clear works correctly

  always begin

    #(ClkPeriod / 2) clk = !clk;

    if (clk == 1) begin
      clk_count = clk_count + 1;
      if (clk_count >= ClkCountLimit) begin
        frame_clk = !frame_clk;
        clk_count = 0;
      end
    end

  end
  initial clk = 0;
  initial frame_clk = 0;
  initial clk_count = 0;


  localparam NumbersOfDoubleColumns = 32;
  localparam NumbersOfRows = 512;
  localparam AddrBitWidth = $clog2(NumbersOfRows) + 1;

  reg [NumbersOfDoubleColumns-1:0] pe_frame_pulse;
  reg [NumbersOfDoubleColumns-1:0] pe_pixel_reset, pe_pixel_reset_bar;
  reg [NumbersOfDoubleColumns-1:0] pe_clear_intg;
  reg [NumbersOfDoubleColumns-1:0] pe_clear_ro;
  wire [NumbersOfDoubleColumns*AddrBitWidth-1:0] pe_pixel_addr;
  wire [NumbersOfDoubleColumns-1:0] pe_valid_hit;

  pixel_matrix #(
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows)
  ) dut (
      .pe_frame_pulse_i(pe_frame_pulse),
      .pe_pixel_reset_bar_i(pe_pixel_reset_bar),
      .pe_clear_intg_i(pe_clear_intg),
      .pe_clear_ro_i(pe_clear_ro),
      .pe_pixel_addr_o(pe_pixel_addr),
      .pe_valid_hit_o(pe_valid_hit)
  );

  assign pe_pixel_reset_bar = ~pe_pixel_reset;

  //integer tb_pe_valid_hit;
  initial begin
    pe_frame_pulse = 0;
    pe_pixel_reset = 0;
    pe_clear_intg = 0;
    pe_clear_ro = 0;

    // single hits
    // start of disc_out
    @(posedge clk);
    force physics_data_test.dut.gen_pixel_double_column[2].double_column.gen_pixels[3].pixel_right.i_hit = 1;

    // end of disc_out
    @(posedge clk);
    release physics_data_test.dut.gen_pixel_double_column[2].double_column.gen_pixels[3].pixel_right.i_hit;

    // frame
    @(posedge clk);
    pe_frame_pulse = ~0;
    @(posedge clk);
    pe_frame_pulse = 0;

    // read the hit
    @(posedge clk);
    if (pe_valid_hit != 1 << 2) $error("wrong 'pe_valid_hit'");
    if (pe_pixel_addr != {1'b1, 9'd3} << AddrBitWidth * 2) $error("wrong 'pe_pixel_addr'");
    pe_pixel_reset = 1 << 2;

    @(negedge clk);
    pe_pixel_reset = 0;

    // recheck it was cleared
    @(posedge clk);
    if (pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
    if (pe_pixel_addr != {1'b0, 9'd0}) $error("wrong 'pe_pixel_addr'");

    repeat (10) @(posedge clk);

    // ////////////////////////////////////////////////////////////////////////////////////////////////
    // double hits

    // start of disc_out
    @(posedge clk);
    force physics_data_test.dut.gen_pixel_double_column[2].double_column.gen_pixels[3].pixel_right.i_hit = 1;
    force physics_data_test.dut.gen_pixel_double_column[2].double_column.gen_pixels[4].pixel_right.i_hit = 1;

    // end of disc_out
    @(posedge clk);
    release physics_data_test.dut.gen_pixel_double_column[2].double_column.gen_pixels[3].pixel_right.i_hit;
    release physics_data_test.dut.gen_pixel_double_column[2].double_column.gen_pixels[4].pixel_right.i_hit;

    // frame
    @(posedge clk);
    pe_frame_pulse = ~0;
    @(posedge clk);
    pe_frame_pulse = 0;

    // read the hit
    @(posedge clk);
    if (pe_valid_hit != 1 << 2) $error("wrong 'pe_valid_hit'");
    if (pe_pixel_addr != {1'b1, 9'd3} << AddrBitWidth * 2) $error("wrong 'pe_pixel_addr'");
    pe_pixel_reset = 1 << 2;

    @(negedge clk);
    pe_pixel_reset = 0;

    // recheck that first hist was cleared
    @(posedge clk);
    if (pe_valid_hit != 1 << 2) $error("wrong 'pe_valid_hit'");
    if (pe_pixel_addr != {1'b1, 9'd4} << AddrBitWidth * 2) $error("wrong 'pe_pixel_addr'");
    pe_pixel_reset = 1 << 2;

    @(negedge clk);
    pe_pixel_reset = 0;

    // recheck that first hist was cleared
    @(posedge clk);
    if (pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
    if (pe_pixel_addr != {1'b0, 9'd0}) $error("wrong 'pe_pixel_addr'");

    // generated random stimuli
    repeat (10) @(posedge clk);

    `include "physics_data_test.stimuli"

    // end of simulation
    repeat (10) @(posedge clk);
    $finish;

  end

endmodule
