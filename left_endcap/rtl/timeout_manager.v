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
**  2023/07/26 Piotr Dorosz    : Created                                       *
**  2023/10/10 Piotr Dorosz    : Controls the entire left endcap               *
**  2023/11/21 Piotr Dorosz    : Updated the amount of GWT-PSI to 8            *
**                                                                             *
********************************************************************************/
// timeout: if any lock does not assert for a longer period of time it restarts the power-up procedure from that point
`timescale 1ps / 1ps

module timeout_manager (
    input clk_i,
    input rst_i,
    input enable_i,
    input [7:0] gwt_psi_ready_i,
    input [7:0] enable_gwt_psi_i,
    input [143:0] lock_dagg_i,
    input [143:0] enable_channel_dagg_i,
    input [4:0] count_gwt_psi_i,
    input [8:0] count_dagg_i,
    output [7:0] rst_gwt_psi_o,
    output [35:0] rst_dagg_4channels_o
);

  reg [4:0] counter_gwt_psi[6];
  reg [8:0] counter_dagg_4channels[36];
  reg [7:0] rst_gwt_psi;
  reg [35:0] rst_dagg_4channels;

  assign rst_gwt_psi_o = rst_gwt_psi;
  assign rst_dagg_4channels_o = rst_dagg_4channels;

  genvar i;
  generate
    for (i = 0; i < 8; i = i + 1) begin : gen_to_gwt
      always @(posedge clk_i) begin
        if (!enable_i || rst_i) begin
          counter_gwt_psi[i] <= #1 0;
          rst_gwt_psi[i] <= #1 0;
        end else if ((gwt_psi_ready_i[i] != 1) && enable_gwt_psi_i[i]) begin
          if (counter_gwt_psi[i] == count_gwt_psi_i) begin
            rst_gwt_psi[i] <= #1 1;
            counter_gwt_psi[i] <= #1 0;
          end else begin
            rst_gwt_psi[i] <= #1 0;
            counter_gwt_psi[i] <= #1 counter_gwt_psi[i] + 1;
          end
        end else begin
          counter_gwt_psi[i] <= #1 0;
          rst_gwt_psi[i] <= #1 0;
        end
      end
    end
  endgenerate

  generate
    for (i = 0; i < 36; i = i + 1) begin : gen_to_dagg
      always @(posedge clk_i) begin
        if (!enable_i || rst_i) begin
          counter_dagg_4channels[i] <= #1 0;
          rst_dagg_4channels[i] <= #1 0;
        end else if ((!lock_dagg_i[4*i] && enable_channel_dagg_i[4*i]) || (!lock_dagg_i[4*i+1] && enable_channel_dagg_i[4*i+1]) || (!lock_dagg_i[4*i+2] && enable_channel_dagg_i[4*i+2]) || (!lock_dagg_i[4*i+3] && enable_channel_dagg_i[4*i+3])) begin
          if (counter_dagg_4channels[i] == count_dagg_i) begin
            rst_dagg_4channels[i] <= #1 1;
            counter_dagg_4channels[i] <= #1 0;
          end else begin
            rst_dagg_4channels[i] <= #1 0;
            counter_dagg_4channels[i] <= #1 counter_dagg_4channels[i] + 1;
          end
        end else begin
          counter_dagg_4channels[i] <= #1 0;
          rst_dagg_4channels[i] <= #1 0;
        end
      end
    end
  endgenerate
endmodule
