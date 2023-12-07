/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  2023/04/04 Pedro Leitao    : Created                                       *
**  2023/06/05 Pedro Leitao    : Maximum number of PE: 32                      *
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of    *
**                               operation. Send always region header and      *
**                               trailer.                                      *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
**  2023/12/06 Manuel Viqueira Rodriguez    : Add trigger FIFO, remove "crop"  *
**                               mode of operation and change functionality    *
**                               according to readout topical 2023/11/24       *
**                                                                             *
********************************************************************************/


module rru #(
    parameter RRUAddr = 0,
    parameter NumberOfDoubleCols = 32,
    parameter NumberOfRows = 512,
    parameter FifoDepth = 72,
    parameter AddrBitWidth = $clog2(NumberOfRows) + 1
) (

    // inouts
    input wire clk_i,  // clk base, 40, 20 MHz
    input wire clk_base_fifo_i,  // clk4 40, 20 MHz untriplicated
    input wire rst_i,  // reset
    input wire any_valid_hit_region_i,  // at least 1 pixel hit detected in the region matrix
    input wire frame_pulse_i,  // frame pulse
    input wire drop_frame_pulse_i,  // drop frame pulse
    input wire fifo_pop_i,  // pop word from FIFO
    output wire rru_available_o,  // active high, Availability of rru (FIFO not full and rru_sm in IDLE state)
    output wire fifo_empty_o,  // regional FIFO empty
    output wire [16:0] fifo_data_17b_o,  // output data from FIFO to tru_sm

    // inouts with pixel matrix
    input wire [NumberOfDoubleCols*AddrBitWidth-1:0] perip_hit_row_addr_i, // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    input wire [NumberOfDoubleCols-1:0] perip_hit_valid_i,  // high if there is data available in the double column
    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // frame pulse
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // gated clear pixel per submatrix
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o, // gated integration FF clear, level sensitive
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o   // gated readout FF clear, level sensitive

);


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Pixel address encoder
  wire [15:0] pixel_addr_16b;
  wire [NumberOfDoubleCols-1:0] pe_column_reset;

  rru_pixel_addr_encoding #(
      .NumberOfDoubleCols(NumberOfDoubleCols),
      .NumberOfRows(NumberOfRows)
  ) rru_pixel_addr_encoding (
      .valid_hit_i (perip_hit_valid_i),
      .pixel_addr_i(perip_hit_row_addr_i),
      .pixel_addr_o(pixel_addr_16b),
      .pe_clear_o  (pe_column_reset)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // regional fifo wrapper
  wire fifo_push;
  wire [16:0] fifo_data_input;
  assign fifo_pop_n  = ~fifo_pop_i;
  assign fifo_push_n = ~fifo_push;

  fifo_wrapper #(
      .width(17),
      .depth(FifoDepth)
  ) fifo_wrapper (
      .clk_t_i(clk_i),
      .clk_b_i(clk_base_fifo_i),
      .rst_i(rst_i),
      .push_req_n(fifo_push_n),
      .pop_req_n(fifo_pop_n),
      .data_in(fifo_data_input),
      .empty(fifo_empty_o),
      .almost_empty(),
      .half_full(),
      .almost_full(fifo_almost_full),
      .full(),
      .error(),
      .data_out(fifo_data_17b_o)
  );

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // regional readout unit FSM
  rru_sm #(
      .RRUAddr(RRUAddr),
      .NumberOfDoubleCols(NumberOfDoubleCols)
  ) rru_sm (
      .clk_i(clk_i),
      .rst_i(rst_i),

      .frame_pulse_i(frame_pulse_i),

      .any_valid_hit_region_i(any_valid_hit_region_i),
      .pixel_addr_16b_i(pixel_addr_16b),

      .rru_available_o (rru_available_o),
      .pe_pixel_reset_o(pe_pixel_reset),

      .fifo_almost_full_i(fifo_almost_full),
      .fifo_push_o(fifo_push),
      .fifo_data_input_o(fifo_data_input)
  );


  reg [NumberOfDoubleCols-1:0] pe_column_reset_pipeline;

  always @(posedge clk_i) begin
    if (rst_i) begin
      pe_column_reset_pipeline <= 1'b0;
    end else begin
      pe_column_reset_pipeline <= pe_column_reset;
    end
  end

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // connections with pixel matrix
  assign perip_frame_o = {NumberOfDoubleCols{frame_pulse_i}};
  assign perip_pix_rst_o = (clk_i && pe_pixel_reset) ? pe_column_reset_pipeline : {NumberOfDoubleCols{1'b0}};
  assign perip_clr_int_o = {NumberOfDoubleCols{drop_frame_pulse_i}};
  assign perip_clr_ro_o = {NumberOfDoubleCols{1'b0}};  // clear registers not needed to clear anymore. (To be reviewed)

endmodule
