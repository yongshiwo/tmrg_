`ifndef _CLK_GEN_UVC_TEST_SV
`define _CLK_GEN_UVC_TEST_SV
package clk_gen_uvc_test_pkg;
    import uvm_pkg::*;
    import clk_gen_pkg::*;
    `include "uvm_macros.svh"

    parameter int CLK_10240MHz_PERIOD_FS = (2*48828);
    class clk_gen_uvc_test extends uvm_test;
        `uvm_component_utils(clk_gen_uvc_test)
        clk_gen_agent     clk_agent;
        clk_gen_agent_cfg clk_agent_cfg;

        function new (string name = "clk_gen_uvc_test", uvm_component parent);
            super.new(name, parent);
        endfunction
    
        function void build_phase(uvm_phase phase);
            clk_agent_cfg = clk_gen_agent_cfg::type_id::create("clk_agent_cfg");
            clk_agent_cfg.time_unit = CLK_GEN_UVC_TIME_UNIT_FS;
            clk_agent_cfg.base_clk_period = CLK_10240MHz_PERIOD_FS;
            clk_agent_cfg.max_clk_ratio = 2**NUM_CLKS;
            clk_agent_cfg.is_active = UVM_ACTIVE;
            for(int i=0 ; i<NUM_CLKS ; ++i) begin
                clk_agent_cfg.register_clk($sformatf("clk_%0d_mhz", 10240/(2**i)), i);
            end
            `uvm_info("CLK_GEN_TEST", {"Registered clocks:", clk_agent_cfg.sprint_registered_clocks()}, UVM_MEDIUM)
            uvm_config_db#(clk_gen_agent_cfg)::set(this, "clk_agent", "cfg", clk_agent_cfg);
            clk_agent = clk_gen_agent::type_id::create("clk_agent", this);
        endfunction

        task run_phase(uvm_phase phase);
            phase.raise_objection(this, "test");
            for(int i=0 ; i<NUM_CLKS ; ++i) begin
                clk_gen_sequence_start seq = clk_gen_sequence_start::type_id::create("seq");
                seq.clk_name = $sformatf("clk_%0d_mhz", 10240/(2**i));
                seq.clk_ratio = (2**i);
                seq.clk_jitter = 0ns;
                seq.clk_phase = 0;
                seq.start(clk_agent.sqr);
            end
            #10us;
            for(int i=0 ; i<NUM_CLKS ; ++i) begin
                clk_gen_sequence_stop seq = clk_gen_sequence_stop::type_id::create("seq");
                seq.clk_name = $sformatf("clk_%0d_mhz", 10240/(2**i));
                seq.start(clk_agent.sqr);
            end
            #1us;
            phase.drop_objection(this, "test");
        endtask

    endclass
endpackage

module tb();
    
    import uvm_pkg::*;
    import clk_gen_pkg::*;
    import clk_gen_uvc_test_pkg::*;

    clk_gen_if clk_if();

    initial begin
        uvm_config_db #(virtual clk_gen_if)::set(null, "uvm_test_top.clk_agent", "vif", clk_if);
        run_test();
    end

    property check_clk_period(int idx, int period);
        realtime current_time;
        disable iff (clk_if.running[idx] == 1'b0)
        ('1, current_time = $realtime()) |=> ($realtime()-current_time == period);
    endproperty

    for(genvar i=0 ; i<NUM_CLKS ; ++i) begin:CLK_CHECK
        CLK_PERIOD_CHECK: assert property (@(posedge clk_if.clk[i]) check_clk_period(i, (2**i)*CLK_10240MHz_PERIOD_FS));
    end
endmodule
`endif //_CLK_GEN_UVC_TEST_SV
