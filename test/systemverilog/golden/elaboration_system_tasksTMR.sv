module elaboration_system_tasksTMR #(
  parameter int unsigned WIDTH = 16
) (
  input logic [WIDTH - 1:0] busA,
  input logic [WIDTH - 1:0] busB,
  input logic [WIDTH - 1:0] busC
);

generate
  if (WIDTH!=32)
      begin : g_bus_width_check_1
$fatal ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;     end

  if (WIDTH!=32)
      begin : g_bus_width_check_2
$error ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;     end

  if (WIDTH!=32)
      begin
$warning ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;     end

  if (WIDTH==32)
  $info ( "The BUS is 32 bits" ) ; 
  if (WIDTH==32)
      begin : g_bus_width_check_4
$info ( "The BUS is 32 bits" ) ;     end

  else
      begin
$info ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;     end

  if (WIDTH==32)
  $info ( "The BUS is 32 bits" ) ; 
  else
      begin
$fatal ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;     end

  if (WIDTH==32)
      begin : g_bus_width_check_5
$info ( "The BUS is 32 bits" ) ;     end

  else
  $error ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ; 
  if (WIDTH==32)
      begin : g_bus_width_check_6
$info ( "The BUS is 32 bits" ) ;     end

  else
      begin
$warning ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;     end

case (WIDTH)
    16 :           begin
$warning ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;       end

    32 :     $info ( "The BUS is 32 bits" ) ; 
    64 :           begin
$error ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;       end

    128 :           begin
$fatal ( "The BUS must be 32 bits but is %d bits", $bits(bus) ) ;       end

  endcase
endgenerate
endmodule

