interface slow_control_if;

    logic clk; //Slow control clock must be provided by the instantiating module
    logic wr;
    logic rd;

endinterface
