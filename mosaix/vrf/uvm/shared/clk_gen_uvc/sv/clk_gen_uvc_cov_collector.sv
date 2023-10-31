`ifndef _CLK_GEN_UVC_COV_COLLECTOR_SV
`define _CLK_GEN_UVC_COV_COLLECTOR_SV

class clk_gen_uvc_cov_collector extends uvm_subscriber#(clk_gen_uvc_sequence_item);
    `uvm_component_utils(clk_gen_uvc_cov_collector)

    covergroup clk_gen_cov with function sample(clk_gen_uvc_sequence_item itm);
        jitter_value: coverpoint itm.max_jitter {
            bins jitter_off = {0};
            bins low_jitter = {[1:3]};
            bins mid_jitter = {[4:7]};
            bins high_jitter = {[8:10]};
            ignore_bins jitter_out_of_bound = {[11:$]};
        }

        period_value: coverpoint itm.period {
            bins period_off = {0};
            bins low_period = {[2:10]} with (item%2 == 0);
            bins mid_period = {[12:750]} with (item%2 == 0);
            bins high_period = {[752:1000]} with (item%2 == 0);
            ignore_bins odd_period = {[1:999]} with (item%2 != 0);
            ignore_bins over_1000 = {[1001:$]};
        }

        cross jitter_value, period_value;

        option.per_instance = '1;
    endgroup

    function new (string name = "clk_gen_uvc_cov_collector", uvm_component parent);
        super.new(name, parent);
        `uvm_info(get_name(), "Instantiating covgroup", UVM_DEBUG)
        clk_gen_cov = new();
        `uvm_info(get_name(), "covgroup created", UVM_DEBUG)
    endfunction

    function void write(clk_gen_uvc_sequence_item t);
        `uvm_info(get_name(), {"Received item\n", t.sprint()}, UVM_HIGH)
        clk_gen_cov.sample(t);
    endfunction
endclass


`endif //_CLK_GEN_UVC_COV_COLLECTOR_SV
