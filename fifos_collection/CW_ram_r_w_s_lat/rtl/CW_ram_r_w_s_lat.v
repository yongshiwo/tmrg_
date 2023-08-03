//-------------------------------------------------------------------------
// Copyright (c) 1997-2009 Cadence Design Systems, Inc.  All rights reserved.
// This work may not be copied, modified, re-published, uploaded, executed,
// or distributed in any way, in any medium, whether in whole or in part,
// without prior written permission from Cadence Design Systems, Inc.
//------------------------------------------------------------------------

//------------------------------------------------------------------------
//  Abstract   : Simulation Architecture for CW_ram_r_w_s_lat
//  RC Release : 21.10-p002_1
//------------------------------------------------------------------------

////////////////////////////////////////////////////////////////////////////
//
// ChipWare -  Cadence Design Systems Ireland.
//
// Name:        CW_ram_r_w_s_lat.v
//
// Description: CW_ram_r_w_s_lat is a LATCH based synchronous, parameterized,
//              dual port, static RAM.
//
//
// Module:      CW_ram_r_w_s_lat
// Description: This is the top module of CW_ram_r_w_s_lat
//
////////////////////////////////////////////////////////////////////////////

// verilog_lint: waive-start parameter-name-style
// verilog_lint: waive-start unpacked-dimensions-range-ordering

module CW_ram_r_w_s_lat (
    clk,
    cs_n,
    wr_n,
    rd_addr,
    wr_addr,
    data_in,
    data_out
);


  // parameter declaration
  parameter data_width = 16, depth = 128;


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




  // inputs declaration
  input clk;
  input cs_n;
  input wr_n;
  input [(log_depth - 1):0] rd_addr;
  input [(log_depth - 1):0] wr_addr;
  input [(data_width - 1):0] data_in;

  // outputs declaration
  output [(data_width - 1):0] data_out;

  // regs declaration
  reg [(data_width - 1):0] mem[(depth - 1):0];




  // Read
  // The read operation is asynchronous to the 'clk'. Output 'data_out' is zero when the address has gone
  // beyond the maximum depth. Otherwise 'data_out' gets assigned with the value of mem[rd_addr].
  // Sim model only: 'data_out' is all XX's when 'rd_addr' is invalid i.e. an X or Z value
  assign data_out[(data_width -1):0] = (rd_addr > depth - 1 ? 0 : ( (^rd_addr == 1'b0 || ^rd_addr == 1'b1)
                                    ? mem[rd_addr] : {data_width{1'bx}} )) ;



  // Write
  // The LATCH is in TRANSPARENT MODE when 'cs_n', 'wr_n', & 'clk' are low.
  // The RAM is in LATCHED MODE during write operation on the posedge of 'clk'.
  // Sim model only: For an invalid value of 'wr_n', Xs are written into the RAM at current address.
  always @(clk or data_in or wr_addr or cs_n or wr_n) begin

    if (!clk) begin
      if (!cs_n && !wr_n) mem[wr_addr] = data_in;
      else if (cs_n == 1'b0 && (wr_n === 1'bx || wr_n === 1'bz)) mem[wr_addr] = {data_width{1'bx}};
    end

  end


  // Parameter checking
  //cadence translate_off
  initial begin

    if (data_width < 1) begin
      $display("FAILURE: CW_ram_r_w_s_lat - Bad parameter, data_width=%0d.", data_width);
      $display("         Minimum data_width is 1.");
      $finish;
    end

    if (data_width > 256) begin
      $display("WARNING: CW_ram_r_w_s_lat - data_width=%0d.", data_width);
      $display("         Suggested maximum data_width is 256.");
    end

    if (depth < 2) begin
      $display("FAILURE: CW_ram_r_w_s_lat - depth=%0d.", depth);
      $display("         Minimum depth is 2.");
      $finish;
    end

    if (depth > 256) begin
      $display("WARNING: CW_ram_r_w_s_lat - depth=%0d.", depth);
      $display("         Suggested maximum depth is 256.");
    end

  end
  //cadence translate_on


  // Processes to generate WARNINGS on illegal inputs.
  //cadence translate_off
  always @(cs_n) begin
    if (cs_n === 1'bx || cs_n === 1'bz)
      $display("WARNING: CW_ram_r_w_s_lat: Invalid input on pin 'cs_n': %0b", cs_n);
  end
  //cadence translate_on

  //cadence translate_off
  always @(wr_n) begin
    if (wr_n === 1'bx || wr_n === 1'bz)
      $display("WARNING: CW_ram_r_w_s_lat: Invalid input on pin 'wr_n': %0b", wr_n);
  end
  //cadence translate_on

  //cadence translate_off
  always @(rd_addr) begin
    if (^rd_addr == 1'b0 || ^rd_addr === 1'b1) begin
    end else $display("WARNING: CW_ram_r_w_s_lat: Invalid input on pin 'rd_addr': %0b", rd_addr);
  end
  //cadence translate_on

  //cadence translate_off
  always @(wr_addr) begin
    if (^wr_addr == 1'b0 || ^wr_addr === 1'b1) begin
    end else $display("WARNING: CW_ram_r_w_s_lat: Invalid input on pin 'wr_addr': %0b", wr_addr);
  end
  //cadence translate_on

  // Input 'wr_addr' should be stable before RAM enters TRANSPARENT/writable mode. If 'wr_addr' updates during
  // this time, output a warning.
  //cadence translate_off
  always @(wr_addr) begin
    if (!clk && !cs_n && !wr_n) begin
      $display("WARNING: CW_ram_r_w_s_lat: 'wr_addr' changes while RAM is in TRANSPARENT mode!");
      $display("WARNING: CW_ram_r_w_s_lat: 'wr_addr' should be stable at this point!");
      $display("WARNING: CW_ram_r_w_s_lat: 'data_in' is LATCHED into original address!");
      $display(
          "WARNING: CW_ram_r_w_s_lat: 'data_in' should only be LATCHED by rising edge of the clock!");
    end
  end
  //cadence translate_on

  // Input 'wr_n' should be stable before RAM enters TRANSPARENT/writable mode. If 'wr_n' updates during
  // this time, output a warning.
  //cadence translate_off
  always @(posedge wr_n) begin
    if (!clk && !cs_n) begin
      $display("WARNING: CW_ram_r_w_s_lat: 'wr_n' rises while RAM is in TRANSPARENT mode!");
      $display("WARNING: CW_ram_r_w_s_lat: 'wr_n' should be stable at this point!");
      $display("WARNING: CW_ram_r_w_s_lat: 'data_in' is LATCHED into current address!");
      $display(
          "WARNING: CW_ram_r_w_s_lat: 'data_in' should only be LATCHED by rising edge of the clock!");
    end
  end
  //cadence translate_on

  // Input 'cs_n' should be stable before RAM enters TRANSPARENT/writable mode. If 'cs_n' updates during
  // this time, output a warning.
  //cadence translate_off
  always @(posedge cs_n) begin
    if (!clk && !wr_n) begin
      $display("WARNING: CW_ram_r_w_s_lat: 'cs_n' rises while RAM is in TRANSPARENT mode!");
      $display("WARNING: CW_ram_r_w_s_lat: 'cs_n' should be stable at this point!");
      $display("WARNING: CW_ram_r_w_s_lat: 'data_in' is LATCHED into current address!");
      $display(
          "WARNING: CW_ram_r_w_s_lat: 'data_in' should only be LATCHED by rising edge of the clock!");
    end
  end
  //cadence translate_on

endmodule
