//-------------------------------------------------------------------------
// Copyright (c) 1997-2009 Cadence Design Systems, Inc.  All rights reserved.
// This work may not be copied, modified, re-published, uploaded, executed,
// or distributed in any way, in any medium, whether in whole or in part,
// without prior written permission from Cadence Design Systems, Inc.
//------------------------------------------------------------------------

//------------------------------------------------------------------------
//  Abstract   : Simulation Architecture for CW_fifoctl_s1_sf
//  RC Release : 21.10-p002_1
//------------------------------------------------------------------------

//----------------------------------------------------------------------
// Module         : CW_fifoctl_s1_sf
// Abstract       : Synchronous (Single-Clock) FIFO Controller with Static Flags
//------------------------------------------------------------------------
//    Pin Name     Width             Direction       Function
//  -----------------------------------------------------------------------------
//          clk     1 bit               Input       Input clock
//        rst_n     1 bit               Input       Reset input, active low
//                                                  asynchronous if rst_mode = 0,
//                                                  synchronous if rst_mode = 1
//   push_req_n     1 bit               Input       FIFO push request, active low
//    pop_req_n     1 bit               Input       FIFO pop request, active low
//       diag_n     1 bit               Input       Diagnostic control
//         we_n     1 bit               Output      Write enable output for write
//                                                  port of RAM, active low
//        empty     1 bit               Output      FIFO empty output, active high
// almost_empty     1 bit               Output      FIFO almost empty output, asserted when
//                                                  FIFO level  <= ae_level, active high
//    half_full     1 bit               Output      FIFO half full output, active high
//  almost_full     1 bit               Output      FIFO almost full output, asserted when
//                                                  FIFO level >= (depth ­ af_level), active high
//         full     1 bit               Output      FIFO full output, active high
//        error     1 bit               Output      FIFO error output, active high
//      wr_addr    ceil(log2[depth])    Output      Address output to write port of RAM
//      rd_addr    ceil(log2[depth])    Output      Address output to read port of RAM
//  -----------------------------------------------------------------------------
//
//    Parameter    Values             Description
//  -----------------------------------------------------------------------------
//     depth       2 to 2^24          Number of memory elements used in FIFO (used to size
//                                    the address ports) Default: 4
//     ae_level    1 to depth ­ 1     Almost empty level (the number of words in the FIFO at
//                                    or below which the almost_empty flag is active) Default: 1
//     af_level    1 to depth ­ 1     Almost full level (the number of empty memory locations
//                                    in the FIFO at which the this flag is active. Default: 1
//     err_mode    0 to 2             Error mode Default: 0
//                                      0 = underflow/overflow and pointer latched checking,
//                                      1 = underflow/overflow latched checking,
//                                      2 = underflow/overflow unlatched checking
//     rst_mode    0 or 1             Reset mode Default: 0
//                                      0 = asynchronous reset,
//                                      1 = synchronous reset
//  -----------------------------------------------------------------------------

// verilog_lint: waive-start parameter-name-style
// verilog_lint: waive-start module-parameter
// verilog_lint: waive-start unpacked-dimensions-range-ordering

module CW_fifoctl_s1_sf (
    clk,  // Clock
    rst_n,  // Reset
    push_req_n,  // Write request
    pop_req_n,  // Read request
    diag_n,  // synch reset of rd address
    we_n,  // Write enable
    empty,  // Fifo empty flag
    almost_empty,  // Fifo almost empty flag
    half_full,  // Fifo half full flag
    almost_full,  // Fifo almost full flag
    full,  // Fifo full flag
    error,  // error flag
    wr_addr,  // Write address
    rd_addr  // Read address
);


  //----------------------------------------------------------------------
  // parameters declaration
  //----------------------------------------------------------------------
  parameter depth = 4;
  parameter ae_level = 1;
  parameter af_level = 1;
  parameter err_mode = 0;
  parameter rst_mode = 0;

  parameter log_depth = depth > 8388608 ? 24 :
      (depth > 4194304   ? 23 :
       (depth > 2097152   ? 22 :
        (depth > 1048576   ? 21 :
         (depth > 524288    ? 20 :
          (depth > 262144    ? 19 :
           (depth > 131072    ? 18 :
        (depth > 65536     ? 17 :
         (depth > 32768     ? 16 :
          (depth > 16384     ? 15 :
           (depth > 8192      ? 14 :
            (depth > 4096      ? 13 :
             (depth > 2048      ? 12 :
              (depth > 1024      ? 11 :
               (depth > 512       ? 10 :
            (depth > 256       ? 9 :
             (depth > 128       ? 8 :
              (depth > 64        ? 7 :
               (depth > 32        ? 6 :
                (depth > 16        ? 5 :
                 (depth > 8         ? 4 :
                  (depth > 4         ? 3 :
                   (depth > 2 ? 2 : 1))))))))))))))))))))));

  parameter log_depth_antilog = 1 << log_depth;
  parameter offset = log_depth_antilog - depth;
  parameter zero = {log_depth{1'b0}};
  parameter minus_one = {log_depth + 1{1'b1}};
  parameter plus_one = {{log_depth{1'b0}}, {1'b1}};


  //----------------------------------------------------------------------
  // input declaration
  //----------------------------------------------------------------------
  input clk;
  input rst_n;
  input push_req_n;
  input pop_req_n;
  input diag_n;

  //----------------------------------------------------------------------
  // output declaration
  //----------------------------------------------------------------------
  output empty;
  output full;
  output half_full;
  output almost_full;
  output almost_empty;
  output [(log_depth - 1):0] rd_addr;
  output [(log_depth - 1):0] wr_addr;
  output we_n;
  output error;

  //----------------------------------------------------------------------
  // reg declaration
  //----------------------------------------------------------------------
  reg  [(log_depth - 1):0] rd_addr_async;
  reg  [(log_depth - 1):0] rd_addr_sync;
  reg  [(log_depth - 1):0] wr_addr_async;
  reg  [(log_depth - 1):0] wr_addr_sync;
  reg                      empty_async;
  reg                      empty_sync;
  reg                      full_async;
  reg                      full_sync;
  reg                      half_full_async;
  reg                      half_full_sync;
  reg                      almost_full_async;
  reg                      almost_full_sync;
  reg                      almost_empty_async;
  reg                      almost_empty_sync;
  reg                      error_async;
  reg                      error_sync;
  reg  [    log_depth : 0] num_element_async;
  reg  [    log_depth : 0] num_element_sync;

  //----------------------------------------------------------------------
  // wire declaration
  //----------------------------------------------------------------------
  wire [(log_depth - 1):0] rd_addr;
  wire [(log_depth - 1):0] wr_addr;
  wire                     empty;
  wire                     full;
  wire                     half_full;
  wire                     almost_full;
  wire                     almost_empty;
  wire                     error;
  wire [    log_depth : 0] num_element;
  wire                     read;  // 1 when a read is performed
  wire                     write;  // 1 when a write can be performed
  wire [(log_depth - 1):0] wr_addr_plus_1;  // incremented write addr
  wire [(log_depth - 1):0] rd_addr_plus_1;  // incremented read addr
  wire [    log_depth : 0] next_lvl;  // next value of # of elements
  wire                     wr_addr_equal;  // 1 when wr_addr_plus_1 is equal to rd_addr
  wire                     rd_addr_equal;  // 1 when rd_addr_plus_1 is equal to wr_addr
  wire                     ptr_not_equal;  // 1 when read and write pointer are not equal
  wire                     error_overflow;  // 1 when overflow occured
  wire                     error_underflow;  // 1 when underflow occured
  wire                     error_empty_ptr;  // 1 when empty and pointer mismatch
  wire                     error_full_ptr;  // 1 when full and pointer mismatch
  wire                     error_between_ptr;  // 1 when no full and empty and pointer match
  wire                     next_almost_full;  // next value of almost_full
  wire                     next_half_full;  // next value of half_full
  wire                     next_almost_empty;  // next value of almost_empty
  wire                     next_full;  // next value of full
  wire                     next_empty;  // next value of empty
  wire                     dummy;  //remove verplex warning

  // read can occur when fifo is not empty and there is a pop request
  assign read = ~pop_req_n & ~empty;

  // A push is executed when the push_req_n input is asserted (LOW), and either:
  // 1) The full flag is inactive (LOW), or:
  // 2) The full flag is active (HIGH), and
  // 3) The pop_req_n input is asserted (LOW).
  assign write = ~push_req_n & ~pop_req_n | ~full & ~push_req_n;

  // same as write but active low
  assign we_n = ~(~push_req_n & ~pop_req_n | ~full & ~push_req_n);

  assign wr_addr_plus_1 = (wr_addr == depth - 1) ? zero : wr_addr + 1'b1;
  assign wr_addr_equal = (wr_addr_plus_1 == rd_addr);
  assign rd_addr_plus_1 = (rd_addr == depth - 1) ? zero : rd_addr + 1'b1;
  assign rd_addr_equal = (rd_addr_plus_1 == wr_addr);
  assign error_overflow = ~push_req_n & full & pop_req_n;
  assign error_underflow = ~pop_req_n & empty;
  assign ptr_not_equal = (wr_addr != rd_addr);
  assign error_empty_ptr = empty & ptr_not_equal;
  assign error_full_ptr = full & ptr_not_equal;
  assign error_between_ptr = ~empty & ~full & ~ptr_not_equal;

  //----------------------------------------------------------------------
  // num_element_generation
  // Number of elements is modified in following manner
  //   read   write     modified by
  // ---------------------------------
  //    0       0          0
  //    0       1         +1
  //    1       0         -1
  //    1       1          0
  //----------------------------------------------------------------------
  assign {dummy, next_lvl} = (({read,write} == 2'b01) ? num_element + plus_one  :
                            ({read,write} == 2'b10) ? num_element + minus_one :
                          num_element + {zero,{1'b0}});

  assign num_element = rst_mode ? num_element_sync : num_element_async;

  always @(posedge clk or negedge rst_n) begin : num_element_generation_async_rst
    if (~rst_n) num_element_async <= {log_depth + 1{1'b0}};
    else num_element_async <= next_lvl;
  end

  always @(posedge clk) begin : num_element_generation_sync_rst
    if (~rst_n) num_element_sync <= {log_depth + 1{1'b0}};
    else num_element_sync <= next_lvl;
  end

  //----------------------------------------------------------------------
  // almost_full_generation
  // The almost_full output is asserted when there are no more than
  // depth - af_level empty locations in the FIFO.
  // The almost_full output is set LOW when rst_n is applied.
  //----------------------------------------------------------------------
  assign next_almost_full = (next_lvl >= (depth - af_level));

  assign almost_full = rst_mode ? almost_full_sync : almost_full_async;

  always @(posedge clk or negedge rst_n) begin : almost_full_generation_async_rst
    if (~rst_n) almost_full_async <= 1'b0;
    else almost_full_async <= next_almost_full;
  end

  always @(posedge clk) begin : almost_full_generation_sync_rst
    if (~rst_n) almost_full_sync <= 1'b0;
    else almost_full_sync <= next_almost_full;
  end

  //----------------------------------------------------------------------
  // half_full_generation
  // The half_full output is active HIGH when at least half the FIFO memory
  // locations are  occupied. The half_full output is set LOW when rst_n is
  // applied.
  //----------------------------------------------------------------------
  assign next_half_full = (next_lvl >= ((depth + 1) / 2));

  assign half_full = rst_mode ? half_full_sync : half_full_async;

  always @(posedge clk or negedge rst_n) begin : half_full_generation_async_rst
    if (~rst_n) half_full_async <= 1'b0;
    else half_full_async <= next_half_full;
  end

  always @(posedge clk) begin : half_full_generation_sync_rst
    if (~rst_n) half_full_sync <= 1'b0;
    else half_full_sync <= next_half_full;
  end

  //----------------------------------------------------------------------
  // almost_empty_generation
  // The almost_empty output is asserted when there are no more than
  // ae_level words currently in the FIFO available to be popped.
  // The almost_empty output is set HIGH when rst_n is applied.
  //----------------------------------------------------------------------
  assign next_almost_empty = (next_lvl <= ae_level);

  assign almost_empty = rst_mode ? almost_empty_sync : almost_empty_async;

  always @(posedge clk or negedge rst_n) begin : almost_empty_generation_async_rst
    if (~rst_n) almost_empty_async <= 1'b1;
    else almost_empty_async <= next_almost_empty;
  end

  always @(posedge clk) begin : almost_empty_generation_sync_rst
    if (~rst_n) almost_empty_sync <= 1'b1;
    else almost_empty_sync <= next_almost_empty;
  end

  //----------------------------------------------------------------------
  // full_generation
  // The full output indicates that the FIFO is full and there is no space
  // available for push data. The full output is set LOW when rst_n is applied.
  //
  // The next value (next_full) of full is 1 when next level is equal to depth
  //----------------------------------------------------------------------
  assign next_full = (next_lvl == depth);

  assign full = rst_mode ? full_sync : full_async;

  always @(posedge clk or negedge rst_n) begin : full_generation_async_rst
    if (~rst_n) full_async <= 1'b0;
    else full_async <= next_full;
  end

  always @(posedge clk) begin : full_generation_sync_rst
    if (~rst_n) full_sync <= 1'b0;
    else full_sync <= next_full;
  end

  //----------------------------------------------------------------------
  // empty_generation
  // The empty output indicates that there are no words in the FIFO
  // available to be popped. The empty output is set HIGH when rst_n is applied.
  //
  // The next value (next_empty) of empty is 1 when next level is zero
  //----------------------------------------------------------------------
  assign next_empty = (next_lvl == 0);

  assign empty = rst_mode ? empty_sync : empty_async;

  always @(posedge clk or negedge rst_n) begin : empty_generation_async_rst
    if (~rst_n) empty_async <= 1'b1;
    else empty_async <= next_empty;
  end

  always @(posedge clk) begin : empty_generation_sync_rst
    if (~rst_n) empty_sync <= 1'b1;
    else empty_sync <= next_empty;
  end

  //----------------------------------------------------------------------
  // read_address_generation
  // rd_addr is incremented on the same rising edge of clk the first clock
  // after read is performed. Read is performed when fifo is not empty and
  // pop_req_n is asserted.
  // On reset rd_addr is initialised to 0.
  // When the err_mode =  0, the diag_n provides an unconditional synchronous
  // reset to the value of the rd_addr output port.
  //----------------------------------------------------------------------
  assign rd_addr = rst_mode ? rd_addr_sync : rd_addr_async;

  always @(posedge clk or negedge rst_n) begin : rd_addr_generation_async_rst
    if (~rst_n) rd_addr_async <= zero;
    else if ((err_mode == 0) & ~diag_n) rd_addr_async <= zero;
    else if (~empty & ~pop_req_n) rd_addr_async <= rd_addr_plus_1;
  end

  always @(posedge clk) begin : rd_addr_generation_sync_rst
    if (~rst_n) rd_addr_sync <= zero;
    else if ((err_mode == 0) & ~diag_n) rd_addr_sync <= zero;
    else if (~empty & ~pop_req_n) rd_addr_sync <= rd_addr_plus_1;
  end

  //----------------------------------------------------------------------
  // write_address_generation
  // wr_addr is incremented on the same rising edge of clk the first clock
  // after push is executed.
  // A push is executed when the push_req_n input is asserted (LOW), and
  // either:
  // 1) The full flag is inactive (LOW), or:
  // 2) The full flag is active (HIGH), and
  // 3) The pop_req_n input is asserted (LOW).
  //----------------------------------------------------------------------
  assign wr_addr = rst_mode ? wr_addr_sync : wr_addr_async;

  always @(posedge clk or negedge rst_n) begin : wr_addr_generation_async_rst
    if (~rst_n) wr_addr_async <= zero;
    else if (~push_req_n & ~pop_req_n | ~full & ~push_req_n) wr_addr_async <= wr_addr_plus_1;
  end

  always @(posedge clk) begin : wr_addr_generation_sync_rst
    if (~rst_n) wr_addr_sync <= zero;
    else if (~push_req_n & ~pop_req_n | ~full & ~push_req_n) wr_addr_sync <= wr_addr_plus_1;
  end

  //----------------------------------------------------------------------
  // error_generation
  // The error output indicates a fault in the operation of the FIFO control
  // logic. Several possible causes for the error output to be activated:
  // 1. Overflow (push and no pop while full).
  // 2. Underflow (pop while empty).
  // 3. Empty pointer mismatch (rd_addr   wr_addr when empty).
  // 4. Full pointer mismatch (rd_addr   wr_addr when full).
  // 5. In between pointer mismatch (rd_addr = wr_addr when neither empty nor full).
  //
  // When err_mode = 0,
  // all five causes are detected, and the error output (once activated)
  // remains active until reset.
  //
  // When err_mode = 1,
  // only causes 1 and 2 are detected, and the  error output (once activated)
  // remains active until reset.
  // When err_mode = 2,
  // only causes 1 and 2 are detected, and the error output only stays active
  // for the clock cycle in which the error is detected.
  //
  // error output is set LOW when rst_n is applied.
  //----------------------------------------------------------------------
  assign error = rst_mode ? error_sync : error_async;

  always @(posedge clk or negedge rst_n) begin : error_generation_async_rst
    if (~rst_n) error_async <= 1'b0;
    else if(error_underflow | error_overflow | error_empty_ptr |
           error_full_ptr  | error_between_ptr && (err_mode == 0))
      error_async <= 1'b1;
    else if (error_underflow | error_overflow && (err_mode == 1)) error_async <= 1'b1;
    else if (err_mode == 2) error_async <= error_underflow | error_overflow;
  end

  always @(posedge clk) begin : error_generation_sync_rst
    if (~rst_n) error_sync <= 1'b0;
    else if(error_underflow | error_overflow | error_empty_ptr |
           error_full_ptr  | error_between_ptr && (err_mode == 0))
      error_sync <= 1'b1;
    else if (error_underflow | error_overflow && (err_mode == 1)) error_sync <= 1'b1;
    else if (err_mode == 2) error_sync <= error_underflow | error_overflow;
  end

  //----------------------------------------------------------------------
  //cadence translate_off
  //----------------------------------------------------------------------
  initial begin : parameter_check
    integer err_flag;
    err_flag = 0;

    if ((depth < 2) || (depth > 16777216)) begin
      $display("%m ERROR - Incorrect parameter, depth=%0d (valid range: 4 to 16777216 )", depth);
      err_flag = 1;
    end

    if ((err_mode < 0) || (err_mode > 2)) begin
      $display("%m ERROR - Incorrect parameter, err_mode=%0d (valid range: 0 to 2 )", err_mode);
      err_flag = 1;
    end

    if ((rst_mode < 0) || (rst_mode > 1)) begin
      $display("%m ERROR - Incorrect parameter, rst_mode=%0d (valid range: 0 to 1 )", rst_mode);
      err_flag = 1;
    end

    if ((af_level < 1) || (af_level > depth - 1)) begin
      $display("%m ERROR - Incorrect parameter, af_level=%0d (valid range: 1 to %0d )", af_level,
               depth - 1);
      err_flag = 1;
    end

    if ((ae_level < 1) || (ae_level > depth - 1)) begin
      $display("%m ERROR - Incorrect parameter, af_level=%0d (valid range: 1 to %0d )", ae_level,
               depth - 1);
      err_flag = 1;
    end

    if (err_flag) begin
      $display("%m ERROR - Simulation stopped due to incorrect parameter values");
      #1 $finish;
    end
  end
  //----------------------------------------------------------------------
  //cadence translate_on
  //----------------------------------------------------------------------

endmodule
