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
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps

module timeout_manager (
    input clk_i,
    input rst_i,
    input enable_i,
    input lock_dll_gwt_psi_i,
    input [23:0] lock_dll_data_agg_i,
    input [4:0] count_dll_gwt_psi_i,
    input [7:0] count_dll_data_agg_i,
    output [4:0] timeout_count_gwt_psi_o,
    output [7:0] timeout_count_data_agg_o,
    output rst_dll_gwt_psi_o,
    output rst_dll_data_agg_o
);

  reg [4:0] counter_gwt_psi, counter_data_agg;
  reg rst_dll_gwt_psi;
  reg rst_dll_data_agg;

  assign rst_dll_gwt_psi_o = rst_dll_gwt_psi;
  assign rst_dll_data_agg_o = rst_dll_data_agg;
  assign timeout_count_gwt_psi_o = counter_gwt_psi;
  assign timeout_count_data_agg_o = counter_data_agg;

  always @(posedge clk_i) begin
    if (!enable_i || rst_i) begin
      counter_gwt_psi <= #1 0;
      rst_dll_gwt_psi <= #1 0;
    end else begin
      if (!lock_dll_gwt_psi_i) begin
        if (counter_gwt_psi == count_dll_gwt_psi_i) begin
          rst_dll_gwt_psi <= #1 1;
          counter_gwt_psi <= #1 0;
        end else begin
          rst_dll_gwt_psi <= #1 0;
          counter_gwt_psi <= #1 counter_gwt_psi + 1;
        end
      end else begin
        rst_dll_gwt_psi <= #1 0;
        counter_gwt_psi <= #1 0;
      end
    end
  end

  always @(posedge clk_i) begin
    if (!enable_i || rst_i) begin
      counter_data_agg <= #1 0;
      rst_dll_data_agg <= #1 0;
    end else begin
      if (lock_dll_data_agg_i != 24'hFF_FFFF) begin
        if (counter_data_agg == count_dll_data_agg_i) begin
          rst_dll_data_agg <= #1 1;
          counter_data_agg <= #1 0;
        end else begin
          rst_dll_data_agg <= #1 0;
          counter_data_agg <= #1 counter_data_agg + 1;
        end
      end else begin
        rst_dll_data_agg <= #1 0;
        counter_data_agg <= #1 0;
      end
    end
  end

endmodule
