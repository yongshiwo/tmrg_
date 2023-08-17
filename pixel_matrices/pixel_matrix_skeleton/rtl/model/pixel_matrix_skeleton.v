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
**  History:                                                                   *
**  2023/06/15 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module pixel_matrix_skeleton #(
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows = 512,
    parameter AddrBitWidth = $clog2(NumbersOfRows) + 1
) (
    // inouts
    input wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse_i,  // frame pulse
    input wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_bar_i,  // clear pixel per submatrix
    input wire [NumbersOfDoubleColumns-1:0] pe_clear_intg_i, // global integration FF clear, level sensitive
    input wire [NumbersOfDoubleColumns-1:0] pe_clear_ro_i,   // global readout FF clear, level sensitive
    output wire [NumbersOfDoubleColumns*AddrBitWidth-1:0] pe_pixel_addr_o, // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
    output wire [NumbersOfDoubleColumns-1:0] pe_valid_hit_o,  // high if there is data

    // configuration of MASK and PULSE_EN
    input wire [NumbersOfDoubleColumns-1:0] cfg_cdata_i,  // configuration data
    input wire cfg_sel_pulse_en_i,  // select pulse_en latch
    input wire cfg_sel_mask_i,  // select mask latch
    input wire [$clog2(
NumbersOfRows
)-1:0] cfg_row_addr_i,  // row address where cfg_sel has to be applied
    input wire [2*NumbersOfDoubleColumns-1:0] cfg_col_sel_i,  // col select for configuration
    input wire [NumbersOfDoubleColumns-1:0] cmd_pulse_i  // pulse command
);

  genvar i_dcol;
  generate
    for (
        i_dcol = 0; i_dcol < NumbersOfDoubleColumns; i_dcol = i_dcol + 1
    ) begin : gen_pixel_double_column
      double_column #(
          .NumbersOfRows(NumbersOfRows)
      ) double_column (
          .pe_frame_pulse_i(pe_frame_pulse_i[i_dcol]),
          .pe_pixel_reset_bar_i(pe_pixel_reset_bar_i[i_dcol]),
          .pe_clear_intg_i(pe_clear_intg_i[i_dcol]),
          .pe_clear_ro_i(pe_clear_ro_i[i_dcol]),
          .pe_pixel_addr_o(pe_pixel_addr_o[i_dcol*AddrBitWidth+:AddrBitWidth]),
          .pe_valid_hit_o(pe_valid_hit_o[i_dcol])
      );
    end
  endgenerate

endmodule


module double_column #(
    parameter NumbersOfRows = 512,
    parameter AddrBitWidth  = $clog2(NumbersOfRows) + 1
) (
    // inouts
    input wire pe_frame_pulse_i,  // frame pulse
    input wire pe_pixel_reset_bar_i,  // clear pixel per submatrix
    input wire pe_clear_intg_i,  // global integration FF clear, level sensitive
    input wire pe_clear_ro_i,  // global readout FF clear, level sensitive
    output wire [AddrBitWidth-1:0] pe_pixel_addr_o,  // pixel addr per PE. `AddrBitWidth`
    output wire pe_valid_hit_o  // high if there is data

    // configuration of MASK and PULSE_EN
    // MISSING
);

  // generate pixels
  reg [NumbersOfRows-1:0] pix_sel_left_bar, pix_sel_right_bar;
  wire [NumbersOfRows-1:0] rdo_left, rdo_right;
  genvar i_row;
  generate
    for (i_row = 0; i_row < NumbersOfRows; i_row = i_row + 1) begin : gen_pixels
      pixel pixel_left (
          .pix_rst_bar_i(pix_sel_left_bar[i_row] | pe_pixel_reset_bar_i),
          .frame_i(pe_frame_pulse_i),
          .clr_ro_i(pe_clear_ro_i),
          .clr_int_i(pe_clear_intg_i),
          .rdo_o(rdo_left[i_row])
      );
      pixel pixel_right (
          .pix_rst_bar_i(pix_sel_right_bar[i_row] | pe_pixel_reset_bar_i),
          .frame_i(pe_frame_pulse_i),
          .clr_ro_i(pe_clear_ro_i),
          .clr_int_i(pe_clear_intg_i),
          .rdo_o(rdo_right[i_row])
      );
    end
  endgenerate

  // priority encoder - fast OR on valid
  assign pe_valid_hit_o = (|rdo_left) | (|rdo_right);

  // priority encoder - address decoding + pix reset encoding
  reg [AddrBitWidth-1:0] pe_pixel_addr;
  always @(rdo_left, rdo_right) begin
    pe_pixel_addr = 0;
    pix_sel_left_bar = ~0;
    pix_sel_right_bar = ~0;
    for (integer i = NumbersOfRows - 1; i >= 0; i = i - 1) begin : for_pe
      if (rdo_left[i]) begin
        pe_pixel_addr = i;
        pix_sel_left_bar = ~(1 << i);
        pix_sel_right_bar = ~0;
      end else if (rdo_right[i]) begin
        pe_pixel_addr = i | 1 << AddrBitWidth - 1;
        pix_sel_left_bar = ~0;
        pix_sel_right_bar = ~(1 << i);
      end
    end
  end
  assign pe_pixel_addr_o = pe_pixel_addr;
endmodule


module ff_wrapper (
    input  wire clk_pin_i,
    input  wire rst_pin_i,
    input  wire d_pin_i,
    output wire q_pin_o,
    output wire qbar_pin_o
);
  reg q;
  always @(posedge clk_pin_i or posedge rst_pin_i) begin
    if (rst_pin_i) begin
      q <= #(1: 2: 3) 1'b0;
    end else begin
      q <= #(1: 2: 3) d_pin_i;
    end
  end

  assign #(1: 2: 3) q_pin_o = q;
  assign #(1: 2: 3) qbar_pin_o = ~q;

  // verilog_lint: waive-start plusarg-assignment
  initial begin
    if ($test$plusargs("MATRIX_INIT_RAND")) begin
      q = $urandom();
    end else begin
      q = 1'b0;
    end
  end

endmodule

module intg_ff (
    input  wire frame_i,
    input  wire disc_out_i,
    input  wire clr_int_i,
    output wire intg_o
);
  wire frame_disc_mux;
  wire mux_sel;
  assign frame_disc_mux = mux_sel ? disc_out_i : frame_i;

  ff_wrapper ff (
      .clk_pin_i(frame_disc_mux),
      .rst_pin_i(clr_int_i),
      .d_pin_i(mux_sel),
      .q_pin_o(intg_o),
      .qbar_pin_o(mux_sel)
  );

endmodule

module rdo_ff (
    input  wire pix_rst_bar_i,
    input  wire frame_i,
    input  wire clr_ro_i,
    input  wire intg_i,
    output wire rdo_o
);
  wire frame_pixrst_mux;
  wire mux_sel;
  wire intg_sel_and;
  assign intg_sel_and = intg_i & mux_sel;
  assign frame_pixrst_mux = mux_sel ? frame_i : pix_rst_bar_i;

  ff_wrapper ff (
      .clk_pin_i(frame_pixrst_mux),
      .rst_pin_i(clr_ro_i),
      .d_pin_i(intg_sel_and),
      .q_pin_o(rdo_o),
      .qbar_pin_o(mux_sel)
  );
endmodule

module pixel (
    input  wire pix_rst_bar_i,
    input  wire frame_i,
    input  wire clr_ro_i,
    input  wire clr_int_i,
    output wire rdo_o
);

  wire i_hit;
  pulldown (i_hit);  // same as disc_out

  wire intg;

  intg_ff intg_ff (
      .frame_i(frame_i),
      .disc_out_i(i_hit),
      .clr_int_i(clr_int_i),
      .intg_o(intg)
  );

  rdo_ff rdo_ff (
      .pix_rst_bar_i(pix_rst_bar_i),
      .frame_i(frame_i),
      .clr_ro_i(clr_ro_i),
      .intg_i(intg),
      .rdo_o(rdo_o)
  );

endmodule
