`ifndef _CLK_GEN_UVC_AGENT_CFG_SV
`define _CLK_GEN_UVC_AGENT_CFG_SV

class clk_gen_uvc_agent_cfg extends uvm_object;
    uvm_active_passive_enum is_active;
    rand time base_unit;

    bit cov_en;

    constraint c_base_unit {
        base_unit inside {1ps, 10ps, 100ps, 1ns, 10ns, 100ns, 1us, 10us};
    }

    `uvm_object_utils_begin(clk_gen_uvc_agent_cfg)
        `uvm_field_enum(uvm_active_passive_enum, is_active, UVM_DEFAULT)
    `uvm_object_utils_end

    function new (string name = "clk_gen_agent_cfg");
        super.new(name);
    endfunction

    function int unsigned base_units_to_ps (int unsigned bu);
        return bu*base_unit/1ps;
    endfunction

    function int unsigned ps_to_base_units (int unsigned t_ps);
        return t_ps*1ps/base_unit;
    endfunction
endclass

`endif //_CLK_GEN_UVC_AGENT_CFG_SV
