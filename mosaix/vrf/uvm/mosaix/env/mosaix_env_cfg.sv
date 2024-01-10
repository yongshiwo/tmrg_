`ifndef _MOSAIX_ENV_CFG__SV
`define _MOSAIX_ENV_CFG__SV
class mosaix_env_cfg extends uvm_object;
    `uvm_object_utils(mosaix_env_cfg)

    bit has_function_coverage = 1'b1;
    bit has_scoreboard = 1'b1;

    function new(string name = "mosaix_env_cfg");
        super.new(name);
    endfunction
endclass
`endif
