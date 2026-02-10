// Filename        : elaboration_system_tasks.sv
// Description     : It tests support of the elaboration system tasks according to 20.11 of IEEE 1800-2017 SystemVerilog LRM
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch> 
// Created On      : Tue Feb 10 14:50:16 2026
//
// Copyright (c) 2026 by CERN.


module elaboration_system_tasks
  #(int unsigned WIDTH = 16)
    ( input logic [WIDTH-1:0] bus);

    generate
        // If statement
        if (WIDTH != 32) begin : g_bus_width_check_1
            $fatal("The BUS must be 32 bits but is %d bits", $bits(bus));
        end

        if (WIDTH != 32) begin : g_bus_width_check_2
            $error("The BUS must be 32 bits but is %d bits", $bits(bus));
        end

        if (WIDTH != 32) begin //not named block
            $warning("The BUS must be 32 bits but is %d bits", $bits(bus));
        end

        if (WIDTH == 32) //no begin..end
          $info("The BUS is 32 bits");

        // Else of the if statement
        if (WIDTH == 32) begin : g_bus_width_check_4
            $info("The BUS is 32 bits");
        end
        else begin
            $info("The BUS must be 32 bits but is %d bits", $bits(bus));
        end

        if (WIDTH == 32) //not named block
            $info("The BUS is 32 bits");
        else begin
            $fatal("The BUS must be 32 bits but is %d bits", $bits(bus));
        end

        if (WIDTH == 32) begin : g_bus_width_check_5
            $info("The BUS is 32 bits");
        end
        else //not named block
          $error("The BUS must be 32 bits but is %d bits", $bits(bus));

        if (WIDTH == 32) begin : g_bus_width_check_6
            $info("The BUS is 32 bits");
        end
        else begin
            $warning("The BUS must be 32 bits but is %d bits", $bits(bus));
        end

        //case statement
        case(WIDTH)
          16: begin
              $warning("The BUS must be 32 bits but is %d bits", $bits(bus));
          end
          32:
            $info("The BUS is 32 bits");
          64: begin
              $error("The BUS must be 32 bits but is %d bits", $bits(bus));
          end
          128: begin
              $fatal("The BUS must be 32 bits but is %d bits", $bits(bus));
          end
        endcase // case (WIDTH)

    endgenerate

endmodule // generate_if
