//-------------------------------------------------------------------------
// Copyright (c) 1997-2009 Cadence Design Systems, Inc.  All rights reserved.
// This work may not be copied, modified, re-published, uploaded, executed,
// or distributed in any way, in any medium, whether in whole or in part,
// without prior written permission from Cadence Design Systems, Inc.
//------------------------------------------------------------------------

//------------------------------------------------------------------------
//  Abstract   : Simulation Architecture for CW_fifo_s1_sf
//  RC Release : 21.10-p002_1
//------------------------------------------------------------------------

//-----------------------------------------------------------------------
// Module         : CW_fifo_s1_sf
// Abstract       : Synchronous (Single Clock) FIFO with Static Flags
//------------------------------------------------------------------------
// Pin Name     Width          Direction       Function
//-----------------------------------------------------------------------
// clk           1 bit         Input           Input clock
// rst_n         1 bit         Input           Reset input, active low
//                                             asynchronous if rst_mode = 0 or 2,
//                                             synchronous if  rst_mode = 1 or 3
// push_req_n    1 bit         Input           FIFO push request, active low
// pop_req_n     1 bit         Input           FIFO pop request, active low
// diag_n        1 bit         Input           Diagnostic control, active low
// data_in       width bit(s)  Input           FIFO data to push
// empty         1 bit         Output          FIFO empty output, active high
// almost_empty  1 bit         Output          FIFO almost empty output, active high
// half_full     1 bit         Output          FIFO half full output, active high
// almost_full   1 bit         Output          FIFO almost full output, active high
// full          1 bit         Output          FIFO full output, active high
// error         1 bit         Output          FIFO error output, active high
// data_out      width bit(s)  Output          FIFO data to pop
//-----------------------------------------------------------------------
//
// Parameter     Values            Description
//-----------------------------------------------------------------------
// width         1 to 256          Width of the data_in and data_out buses
//               Default: 8
// depth         2 to 256          Number of memory elements used in FIFO
//               Default: 4
// ae_level      1 to depth � 1    Almost empty level (the number of words in the FIFO at
//               Default: 1        or below which the almost_empty flag is active)
// af_level      1 to depth � 1    Almost full level (the number of empty memory locations
//               Default: 1        in the FIFO at which the almost_full flag is active.
// err_mode      0 to 2            Error mode
//               Default: 0           0 = underflow/overflow and pointer latched checking,
//                                    1 = underflow/overflow latched checking,
//                                    2 = underflow/overflow unlatched checking
// rst_mode      0 to 3            Reset mode
//               Default: 0           0 = asynchronous reset including memory,
//                                    1 = synchronous reset including memory,
//                                    2 = asynchronous reset excluding memory,
//                                    3 = synchronous reset excluding memory

//-----------------------------------------------------------------------

// verilog_lint: waive-start parameter-name-style
// verilog_lint: waive-start module-parameter
// verilog_lint: waive-start unpacked-dimensions-range-ordering

module CW_fifo_s1_sf (
    clk,
    rst_n,
    push_req_n,
    pop_req_n,
    diag_n,
    data_in,
    empty,
    almost_empty,
    half_full,
    almost_full,
    full,
    error,
    data_out
);

  //----------------------------------------------------------------------
  // parameters declaration
  //----------------------------------------------------------------------
  parameter width = 16;
  parameter depth = 128;
  parameter ae_level = 1;
  parameter af_level = 1;
  parameter err_mode = 0;
  parameter rst_mode = 0;
  parameter ram_rst_mode = (rst_mode % 2);
  parameter ctl_rst_mode = (rst_mode % 2);
  parameter log_depth = (depth > 128       ? 8 :
              (depth > 64        ? 7 :
               (depth > 32        ? 6 :
                (depth > 16        ? 5 :
                 (depth > 8         ? 4 :
                  (depth > 4         ? 3 :
                   (depth > 2 ? 2 : 1)))))));

  //----------------------------------------------------------------------
  // input declaration
  //----------------------------------------------------------------------
  input clk;
  input rst_n;
  input push_req_n;
  input pop_req_n;
  input diag_n;
  input [width-1 : 0] data_in;

  //----------------------------------------------------------------------
  // output declaration
  //----------------------------------------------------------------------
  output empty;
  output almost_empty;
  output half_full;
  output almost_full;
  output full;
  output error;
  output [width-1 : 0] data_out;

  //----------------------------------------------------------------------
  // wire declaration
  //----------------------------------------------------------------------
  wire [(log_depth-1):0] rd_addr;
  wire [(log_depth-1):0] wr_addr;
  wire                   we_n;
  wire                   ram_rst_n;



  assign ram_rst_n = (rst_mode < 2) ? rst_n : 1'b1;

  CW_fifoctl_s1_sf #(depth, ae_level, af_level, err_mode, ctl_rst_mode) fifo_ctl (
      .empty       (empty),
      .full        (full),
      .half_full   (half_full),
      .almost_full (almost_full),
      .almost_empty(almost_empty),
      .rd_addr     (rd_addr[(log_depth-1):0]),
      .wr_addr     (wr_addr[(log_depth-1):0]),
      .we_n        (we_n),
      .error       (error),
      .clk         (clk),
      .rst_n       (rst_n),
      .push_req_n  (push_req_n),
      .pop_req_n   (pop_req_n),
      .diag_n      (diag_n)
  );

  CW_ram_r_w_s_dff #(width, depth, ram_rst_mode) fifo_ram (
      .data_out(data_out[(width-1):0]),
      .data_in (data_in[(width-1):0]),
      .rd_addr (rd_addr[(log_depth-1):0]),
      .wr_addr (wr_addr[(log_depth-1):0]),
      .wr_n    (we_n),
      .rst_n   (ram_rst_n),
      .cs_n    (1'b0),
      .clk     (clk)
  );



  //----------------------------------------------------------------------
  //cadence translate_off
  //synopsys translate_off
  //----------------------------------------------------------------------
  initial begin : parameter_check
    integer err_flag;
    integer depth_r;
    integer err_moder_r;
    integer rst_mode_r;

    depth_r     = depth;
    err_moder_r = err_mode;
    rst_mode_r  = rst_mode;
    err_flag    = 0;


    if ((width < 1) || (width > 256)) begin
      $display("%m ERROR - Incorrect parameter, width=%0d (valid range: 1 to 256 )", width);
      err_flag = 1;
    end

    if ((depth < 2) || (depth > 256)) begin
      $display("%m ERROR - Incorrect parameter, depth=%0d (valid range: 2 to 256 )", depth);
      err_flag = 1;
    end

    if ((err_mode < 0) || (err_mode > 2)) begin
      $display("%m ERROR - Incorrect parameter, err_mode=%0d (valid range: 0 to 2 )", err_mode);
      err_flag = 1;
    end

    if ((rst_mode < 0) || (rst_mode > 3)) begin
      $display("%m ERROR - Incorrect parameter, rst_mode=%0d (valid range: 0 to 3 )", rst_mode);
      err_flag = 1;
    end


    if ((af_level < 1) || (af_level > depth - 1)) begin
      $display("%m ERROR - Incorrect parameter, af_level=%0d (valid range: 1 to %0d )", af_level,
               depth - 1);
      err_flag = 1;
    end

    if ((ae_level < 1) || (ae_level > depth - 1)) begin
      $display("%m ERROR - Incorrect parameter, ae_level=%0d (valid range: 1 to %0d )", ae_level,
               depth - 1);
      err_flag = 1;
    end

    if (err_flag) begin
      $display("%m ERROR - Simulation stopped due to incorrect parameter values");
      #1 $finish;
    end
  end

  //----------------------------------------------------------------------
  //synopsys translate_on
  //cadence translate_on
  //----------------------------------------------------------------------
endmodule
