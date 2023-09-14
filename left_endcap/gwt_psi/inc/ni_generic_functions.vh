// ================================================================ Header begin
// Copyright (c) 2017 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_generic_functions.vh
// DEVELOPER         : Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-09-01  Arseniy Vitkovskiy  Initial revision
// -----------------------------------------------------------------------------
// TITLE       : Generic functions
// DESCRIPTION : This header file contains generic functions to be used in the
//               entire project.
//               In order to use functions from this file, it must be included 
//               inside the module body as following:
//               `include "ni_generic_functions.vh"
// LANGUAGE    : Verilog IEEE 1364-2005
// -----------------------------------------------------------------------------
// STATUS      : --                        (Synthesized/Verified/Silicon proven)
// ================================================================== Header end

  // Ceiling of the logarithm to the base 2
  function automatic integer clog2_f;
  input integer value;
  begin
    value = value-1;
    for (clog2_f=0; value>0; clog2_f=clog2_f+1)
      value = value>>1;
    end
  endfunction
  
  // Least common multiple
  function automatic integer lcm_f;
  input integer val_a;
  input integer val_b;
  integer lcm, max, min;
  begin
    if ((val_a == 0) || (val_b == 0)) begin
      lcm_f = 0;
    end 
    else begin
      if (val_a > val_b) begin
        max = val_a;
        min = val_b;
      end
      else begin
        max = val_b;
        min = val_a;
      end
      lcm = max;
      while (lcm % min != 0) begin
        lcm = lcm + max;
      end
      lcm_f = lcm;
    end
  end
  endfunction

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
