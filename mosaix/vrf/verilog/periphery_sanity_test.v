`timescale 1ps / 1ps


module periphery_sanity_test;

    parameter NumbersOfDoubleColumns = 32;
    parameter NumbersOfRows          = 512;
    parameter AddrBitWidth           = $clog2(NumbersOfRows) + 1;
    parameter NumberOfRRUs           = 3;
    parameter FifoDepth              = 100;

    localparam Clk2usPer             = 2_010_000;
    localparam Clk160MPeriod         =     6_250;
    localparam Clk2M5Period          =   400_000;

    reg [3:0] tile_addr; // set by cell abutment at the tile level ({top_bottom(0-1), tile_addr(1-6)})

    // interface with sbb is differential
    reg [3:0] sbb_addr;  // static addr
    reg sbb_clk;     // 160 MHz clock, differential
    reg sbb_rst_bar; // quasi-static; reset bar
    reg sbb_sync;    // very slow clock (>1us); async
    reg sbb_scwr;    //
    wire sbb_scrd;    //
    wire sbb_tx_data; //

    reg auxpad_detach;  // these come from the aux pads
    reg auxpad_clk;     // these come from the aux pads
    reg auxpad_rst_bar; // these come from the aux pads
    reg auxpad_sync;    // these come from the aux pads
    reg auxpad_scwr;    // these come from the aux pads
    wire auxpad_scrd;    // these come from the aux pads
    wire auxpad_tx_data; // these come from the aux pads

    reg ubias_scrd;     // these interface the unit bias
    wire ubias_scwr;     // these interface the unit bias
    wire ubias_scclk;    // these interface the unit bias

    wire [NumbersOfDoubleColumns-1:0]               pe_frame_pulse;     // frame pulse
    wire [NumbersOfDoubleColumns-1:0]               pe_pixel_reset_bar; // clear pixel per submatrix
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_intg;      // global integration FF clear; level sensitive
    wire [NumbersOfDoubleColumns-1:0]               pe_clear_ro;        // global readout FF clear; level sensitive
    wire [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr;      // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfRRUs*NumbersOfPePerPixelMatrix`
    wire [NumbersOfDoubleColumns-1:0]               pe_valid_hit;        // high if there is data

`ifdef TMR

`else
    periphery
    `ifndef NETLIST
        #(
        .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
        .NumbersOfRows(NumbersOfRows),
        .AddrBitWidth(AddrBitWidth),
        .NumberOfRRUs(NumberOfRRUs),
        .FifoDepth(FifoDepth)
    )
  `endif
    dut (
        .tile_addr_i(tile_addr),
        .sbb_addr_p_i(sbb_addr),
        .sbb_addr_n_i(~sbb_addr),
        .sbb_clk_p_i(sbb_clk),
        .sbb_clk_n_i(~sbb_clk),
        .sbb_rst_bar_p_i(sbb_rst_bar),
        .sbb_rst_bar_n_i(~sbb_rst_bar),
        .sbb_sync_p_i(sbb_sync),
        .sbb_sync_n_i(~sbb_sync),
        .sbb_scwr_p_i(sbb_scwr),
        .sbb_scwr_n_i(~sbb_scwr),
        .sbb_scrd_p_o(sbb_scrd),
        .sbb_scrd_n_o(),
        .sbb_tx_data_p_o(sbb_tx_data),
        .sbb_tx_data_n_o(),
        .auxpad_detach_i(auxpad_detach),
        .auxpad_clk_i(auxpad_clk),
        .auxpad_rst_bar_i(auxpad_rst_bar),
        .auxpad_sync_i(auxpad_sync),
        .auxpad_scwr_i(auxpad_scwr),
        .auxpad_scrd_o(auxpad_scrd),
        .auxpad_tx_data_o(auxpad_tx_data),
        .ubias_scrd_i(ubias_scrd),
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
  pixel_matrix #(
    .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
    .NumbersOfRows(NumbersOfRows)
  ) pixel_matrix_inst (
    // inouts
    .pe_frame_pulse_i(pe_frame_pulse),  // frame pulse
    .pe_pixel_reset_bar_i(pe_pixel_reset_bar),  // clear pixel per submatrix
    .pe_clear_intg_i(pe_clear_intg), // global integration FF clear, level sensitive
    .pe_clear_ro_i(pe_clear_ro),   // global readout FF clear, level sensitive
    .pe_pixel_addr_o(pe_pixel_addr), // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
    .pe_valid_hit_o(pe_valid_hit)  // high if there is data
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
  initial begin
    tile_addr = 3;
    sbb_addr = 4;
    sbb_rst_bar = 0;
    sbb_scwr = 0;
    auxpad_detach = 0;
    auxpad_clk = 0;
    auxpad_rst_bar = 0;
    auxpad_sync = 0;
    auxpad_scwr = 0;
    ubias_scrd = 0;

    // release reset
    repeat (50) @(posedge clk2M5);
    sbb_rst_bar = 1;

    // set to 40M clk_base mode
    repeat (250) @(posedge clk2M5);
    sc_to_send = {sbb_addr, tile_addr, 8'd2};
    for (integer i = 15; i > -1; i = i - 1) begin : gentb_i
        @(posedge periphery_sanity_test.dut.clk_div_inst.scclk_o); @(negedge clk160); sbb_scwr = sc_to_send[i];
    end
    @(posedge clk160); sbb_scwr = 0;

    // attemp to inject hits
    repeat (250) @(posedge clk2M5);
    force pixel_matrix_inst.gen_pixel_double_column[2].double_column.gen_pixels[3].pixel_right.i_hit = 1;
    force pixel_matrix_inst.gen_pixel_double_column[2].double_column.gen_pixels[4].pixel_right.i_hit = 1;
    force pixel_matrix_inst.gen_pixel_double_column[8].double_column.gen_pixels[45].pixel_right.i_hit = 1;
    force pixel_matrix_inst.gen_pixel_double_column[30].double_column.gen_pixels[45].pixel_right.i_hit = 1;
    @(posedge clk160);
    release pixel_matrix_inst.gen_pixel_double_column[2].double_column.gen_pixels[3].pixel_right.i_hit;
    release pixel_matrix_inst.gen_pixel_double_column[2].double_column.gen_pixels[4].pixel_right.i_hit;
    release pixel_matrix_inst.gen_pixel_double_column[8].double_column.gen_pixels[45].pixel_right.i_hit;
    release pixel_matrix_inst.gen_pixel_double_column[30].double_column.gen_pixels[45].pixel_right.i_hit;

    repeat (500) @(posedge clk2M5);
    $finish();
  end


// poorsman receiver
  reg [15:0] rec_data;
  reg [15:0] rec_data_rs;
  wire rec_idle;
  always @(negedge clk160) rec_data <= #1 {rec_data, sbb_tx_data};
  assign rec_idle = rec_data == 16'hCAFE;

  initial begin
    repeat(10) @(posedge rec_idle);
    forever begin
      repeat(16) @(negedge clk160); @(posedge clk160);
      rec_data_rs = rec_data;
    end
  end

  reg rx_idle;
  reg rx_reg_header;
  reg rx_reg_trailer;
  reg rx_data;
  reg rx_special_k;
  always @* begin
    rx_idle = 0;
    rx_reg_header = 0;
    rx_reg_trailer = 0;
    rx_data = 0;
    rx_special_k = 0;

    rx_idle = rec_data_rs == 16'hCAFE;

  end



endmodule
