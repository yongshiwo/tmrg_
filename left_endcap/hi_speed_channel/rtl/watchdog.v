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

module watchdog (
    input clk_i,
    input rst_i,
    input enable_i,
    input lock_dll_gwt_psi_i,
    input [23:0] lock_dll_data_agg_i,
    output rst_dll_gwt_psi_o,
    output rst_dll_data_agg_o
);

  reg rst_dll_gwt_psi, rst_dll_data_agg;
  reg cnt;


  always @(posedge clk_i) begin
    if (rst_i) begin
      rst_dll_gwt_psi <= #1 0;
      rst_dll_data_agg <= #1 0;
      cnt <= #1 0;
    end else if (!enable_i) begin
      rst_dll_gwt_psi <= #1 0;
      rst_dll_data_agg <= #1 0;
      cnt <= #1 0;
    end else if (!lock_dll_gwt_psi_i) begin
      if (cnt) begin
        rst_dll_gwt_psi  <= #1 1;
        rst_dll_data_agg <= #1 1;
      end else begin
        cnt <= #1 cnt + 1;
      end
    end else if (lock_dll_data_agg_i != 24'hFF_FFFF) begin
      if (cnt) begin
        rst_dll_gwt_psi  <= #1 0;
        rst_dll_data_agg <= #1 1;
      end else begin
        cnt <= #1 cnt + 1;
      end
    end else begin
      rst_dll_gwt_psi <= #1 0;
      rst_dll_data_agg <= #1 0;
      cnt <= #1 0;
    end
  end

  assign rst_dll_gwt_psi_o  = rst_dll_gwt_psi;
  assign rst_dll_data_agg_o = rst_dll_data_agg;

endmodule
