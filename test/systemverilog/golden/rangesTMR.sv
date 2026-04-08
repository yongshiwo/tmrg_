module rangesTMR (
  input logic [31:0] bus_iA,
  input logic [31:0] bus_iB,
  input logic [31:0] bus_iC,
  input logic [$bits(bus_iA) - 1:0] bus2_iA,
  input logic [$bits(bus_iA) - 1:0] bus2_iB,
  input logic [$bits(bus_iA) - 1:0] bus2_iC
);
typedef struct { 
    logic [$bits(bus_iA) - 1:1] data;
    struct { 
      logic [$bits(bus_iA) - 1:0] data;
    }  sub_bas;
  } my_interface_t;
wor internal_bus1TmrErrorC;
wor internal_bus1TmrErrorB;
wor internal_bus1TmrErrorA;
struct { 
  logic [$bits(bus_iA) - 1:0] data;
}  my_interfaceA;
struct { 
  logic [$bits(bus_iA) - 1:0] data;
}  my_interfaceB;
struct { 
  logic [$bits(bus_iA) - 1:0] data;
}  my_interfaceC;
logic [$bits(bus_iA) - 1:0] internal_bus1A;
logic [$bits(bus_iA) - 1:0] internal_bus1B;
logic [$bits(bus_iA) - 1:0] internal_bus1C;
logic [$bits(bus_iA) - 1:0] internal_bus1VotedA;
logic [$bits(bus_iA) - 1:0] internal_bus1VotedB;
logic [$bits(bus_iA) - 1:0] internal_bus1VotedC;
logic [$bits(my_interfaceA.data) - 1:0] internal_bus2A;
logic [$bits(my_interfaceA.data) - 1:0] internal_bus2B;
logic [$bits(my_interfaceA.data) - 1:0] internal_bus2C;
logic internal_bus3A [$bits(bus_iA)];
logic internal_bus3B [$bits(bus_iA)];
logic internal_bus3C [$bits(bus_iA)];
logic internal_bus4A [$bits(my_interfaceA.data) - 1:0];
logic internal_bus4B [$bits(my_interfaceA.data) - 1:0];
logic internal_bus4C [$bits(my_interfaceA.data) - 1:0];

majorityVoter #(.WIDTH( (((($bits(bus_iA)-1)>0) ? ($bits(bus_iA)-1) : - ( $bits(bus_iA)-1 ) )+1) )) internal_bus1VoterA (
    .inA(internal_bus1A),
    .inB(internal_bus1B),
    .inC(internal_bus1C),
    .out(internal_bus1VotedA),
    .tmrErr(internal_bus1TmrErrorA)
  );

majorityVoter #(.WIDTH( (((($bits(bus_iA)-1)>0) ? ($bits(bus_iA)-1) : - ( $bits(bus_iA)-1 ) )+1) )) internal_bus1VoterB (
    .inA(internal_bus1A),
    .inB(internal_bus1B),
    .inC(internal_bus1C),
    .out(internal_bus1VotedB),
    .tmrErr(internal_bus1TmrErrorB)
  );

majorityVoter #(.WIDTH( (((($bits(bus_iA)-1)>0) ? ($bits(bus_iA)-1) : - ( $bits(bus_iA)-1 ) )+1) )) internal_bus1VoterC (
    .inA(internal_bus1A),
    .inB(internal_bus1B),
    .inC(internal_bus1C),
    .out(internal_bus1VotedC),
    .tmrErr(internal_bus1TmrErrorC)
  );
endmodule
