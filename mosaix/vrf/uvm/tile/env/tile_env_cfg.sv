`ifndef _TILE_ENV_CFG__SV
`define _TILE_ENV_CFG__SV
class tile_env_cfg extends uvm_object;
    `uvm_object_utils(tile_env_cfg)

    uvm_active_passive_enum is_active = UVM_ACTIVE;
    bit has_function_coverage = 1'b1;
    bit has_scoreboard = 1'b1;

    function new(string name = "tile_env_cfg");
        super.new(name);
    endfunction
endclass
`endif
