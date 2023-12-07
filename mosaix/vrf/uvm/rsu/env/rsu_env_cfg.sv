`ifndef _RSU_ENV_CFG__SV
`define _RSU_ENV_CFG__SV
class rsu_env_cfg extends uvm_object;
    `uvm_object_utils(rsu_env_cfg)

    uvm_active_passive_enum active = UVM_ACTIVE;
    bit has_function_coverage = 1'b1;
    bit has_scoreboard = 1'b1;

    function new(string name = "rsu_env_cfg");
        super.new(name);
    endfunction
endclass
`endif
