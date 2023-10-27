`ifndef _CLK_GEN_UVC_SVE_SCB_SV
`define _CLK_GEN_UVC_SVE_SCB_SV

class clk_gen_uvc_sve_scb extends uvm_subscriber#(clk_gen_uvc_sequence_item);
    clk_gen_uvc_agent_cfg agent_cfg;

    `uvm_component_utils(clk_gen_uvc_sve_scb)

    function new (string name = "clk_gen_uvc_sve_scb", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_OBJECT_OR_FAIL("cfg", agent_cfg, clk_gen_uvc_agent_cfg, get_parent(), "clk_env.agents[0]")
    endfunction

    function void write(clk_gen_uvc_sequence_item t);
        if (t.period > 1000) begin
            `uvm_error(
                "[CLK_GEN_UVC_OUT_OF_BOUND_PERIOD]",
                $sformatf(
                    "Measured a period of %0d ps, expected period to be within 0 and %0d ps",
                    agent_cfg.base_units_to_ps(t.period),
                    agent_cfg.base_units_to_ps(1000)
                )
            )
        end
        else if (t.period%2 != 0) begin
            `uvm_error(
                "[CLK_GEN_UVC_ODD_PERIOD]",
                $sformatf(
                    "Measured an odd period (%0d base units  = %0d ps), period should always be an even number of base units",
                    t.period,
                    agent_cfg.base_units_to_ps(t.period)
                )
            )
        end

        if (t.max_jitter > 10) begin
            `uvm_error(
                "[CLK_GEN_UVC_OUT_OF_BOUND_JITTER]",
                $sformatf(
                    "Measured a jitter of %0d %%, expected a jitter within [-10%%:10%%]",
                    t.max_jitter
                )
            )
        end
    endfunction
endclass
`endif //_CLK_GEN_UVC_SVE_SCB_SV
