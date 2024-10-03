module test;
  bit [2:0] perip_hit_addr;
  initial begin
    bit [2:0] perip_hit_addr_init;
    if (!std::randomize(perip_hit_addr_init)) $error("Randomization error!");
    $deposit(perip_hit_addr_o, perip_hit_addr_init);
  end
endmodule
