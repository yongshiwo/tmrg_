`ifndef _PIN_UVC_SVE_SVB_SV
`define _PIN_UVC_SVE_SVB_SV

class pin_uvc_sve_scb extends uvm_scoreboard;
    `uvm_analysis_imp_decl(_rst)
    uvm_analysis_imp_rst#(pin_uvc_sequence_item, pin_uvc_sve_scb) rst_imp;

    `uvm_analysis_imp_decl(_en)
    uvm_analysis_imp_en#(pin_uvc_sequence_item, pin_uvc_sve_scb) en_imp;

    `uvm_analysis_imp_decl(_div_clk)
    uvm_analysis_imp_div_clk#(pin_uvc_sequence_item, pin_uvc_sve_scb) div_clk_imp;

    event activate_rst;
    event deactivate_rst;
    event disabled;
    event enabled;

    event div_clk_posedge;

    time expected_period;

    pin_uvc_hw_config hw_cfg;

    `uvm_component_utils(pin_uvc_sve_scb)

    function new (string name = "pin_uvc_sve_scb", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        rst_imp     = new("rst_imp", this);
        en_imp      = new("en_imp", this);
        div_clk_imp = new("div_clk_imp", this);

        `TOOLBOX_GET_OBJECT_OR_FAIL("hw_cfg", hw_cfg, pin_uvc_hw_config, null, "hw_cfg")
        expected_period = 8*hw_cfg.period*hw_cfg.time_base;
    endfunction

    function void write_rst(pin_uvc_sequence_item itm);
        if (itm.value == '0)
            ->activate_rst;
        else
            ->deactivate_rst;
    endfunction

    function void write_div_clk (pin_uvc_sequence_item itm);
        if (itm.value == '1)
            ->div_clk_posedge;
    endfunction

    function void write_en(pin_uvc_sequence_item itm);
        if (itm.value == '0)
            ->disabled;
        else
            ->enabled;
    endfunction

    task run_phase (uvm_phase phase);
        time last_posedge;
        time duration;
        bit is_reset;
        bit is_enable;

        is_reset = '1;
        is_enable = '0;

        forever begin
            fork
                begin
                    @(deactivate_rst);
                    is_reset = '0;
                end
                begin
                    @(enabled);
                    is_enable = '1;
                end
            join

            @(div_clk_posedge);
            last_posedge = $time;

            fork
                forever begin
                    @(div_clk_posedge);
                    duration = ($time-last_posedge);
                    last_posedge = $time;
                    if (duration != expected_period)
                        `uvm_error("PIN_SCB", $sformatf("Unexpected division clock period (expected %t, found %t)", expected_period, duration))
                end
                begin
                    @(activate_rst);
                    is_reset = '1;
                end
                begin
                    @(disabled);
                    is_enable = '0;
                end
            join_any
            disable fork;
        end
    endtask
endclass

`endif //_PIN_UVC_SVE_SVB_SV
