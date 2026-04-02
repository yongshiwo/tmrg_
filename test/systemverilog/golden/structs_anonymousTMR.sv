package structs_anonymous_pkg;
  parameter WIDTH = 16;
    typedef logic [WIDTH - 1:0] bus_t;
    typedef struct { 
      struct { 
        logic valid;
        bus_t bus;
      }  channel [2];
    } anonStruct5;
endpackage

module structs_anonymousTMR import structs_anonymous_pkg::*; (
  input anonStruct5 bus_iA,
  input anonStruct5 bus_iB,
  input anonStruct5 bus_iC,
  output anonStruct5 bus_oA,
  output anonStruct5 bus_oB,
  output anonStruct5 bus_oC
);
struct { 
  logic [15:0] bus;
}  anonStruct1A;
struct { 
  logic [15:0] bus;
}  anonStruct1B;
struct { 
  logic [15:0] bus;
}  anonStruct1C;
struct packed { 
  logic [15:0] bus;
}  anonStruct2A;
struct packed { 
  logic [15:0] bus;
}  anonStruct2B;
struct packed { 
  logic [15:0] bus;
}  anonStruct2C;
struct { 
  logic [15:0] bus;
}  anonStruct3A [2];
struct { 
  logic [15:0] bus;
}  anonStruct3B [2];
struct { 
  logic [15:0] bus;
}  anonStruct3C [2];
struct packed { 
  logic [15:0] bus;
}  anonStruct4A [2];
struct packed { 
  logic [15:0] bus;
}  anonStruct4B [2];
struct packed { 
  logic [15:0] bus;
}  anonStruct4C [2];
assign bus_oA.channel[0] = bus_iA.channel[1];
assign bus_oB.channel[0] = bus_iB.channel[1];
assign bus_oC.channel[0] = bus_iC.channel[1];
assign bus_oA.channel[1] = bus_iA.channel[0];
assign bus_oB.channel[1] = bus_iB.channel[0];
assign bus_oC.channel[1] = bus_iC.channel[0];
endmodule

