/* *****************************************************************************
 *  ER2SC                                                                      *
 *  Copyright (C) 2023 ER2SC design team, CERN                                 *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *                                                                             *
 *  History:                                                                   *
 *  2023/06/22 Manuel Viqueira Rodriguez    : Created                          *
 *                                                                             *
 ******************************************************************************/

`timescale 1ps / 1ps

module frame_counter #(
    parameter NumberOfRRUs = 3
) (
    input wire clk_i,     // loader clock input, 40 MHz or 20 MHz
    input wire rst_i,
    input wire frame_pulse_i,

    output wire [3:0] frame_counter_o,  // frame counter of 4 bits
    output wire frame_counter_overflow_o  // frame overflow state
);

  // tmrg default triplicate

  reg pip_frame_pulse_reg;
  reg [3:0] frame_counter_reg, frame_counter_next;
  reg frame_counter_overflow_reg, frame_counter_overflow_next;



  always @* begin


    frame_counter_overflow_next = frame_counter_overflow_reg;
    if (pip_frame_pulse_reg) begin
      frame_counter_next = frame_counter_reg + 1;
      if (frame_counter_next == 0) frame_counter_overflow_next = !frame_counter_overflow_reg;
    end else frame_counter_next = frame_counter_reg;

  end

  always @(posedge clk_i) begin
    if (rst_i) begin

      frame_counter_reg <= #1 0;

      pip_frame_pulse_reg <= #1 0;

      frame_counter_overflow_reg <= #1 0;

    end else begin
      frame_counter_reg <= #1 frame_counter_next;

      pip_frame_pulse_reg <= #1 frame_pulse_i;

      frame_counter_overflow_reg <= #1 frame_counter_overflow_next;


    end
  end

  assign frame_counter_o = frame_counter_reg;
  assign frame_counter_overflow_o = frame_counter_overflow_reg;

endmodule
