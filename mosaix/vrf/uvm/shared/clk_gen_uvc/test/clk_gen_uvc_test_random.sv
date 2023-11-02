`ifndef _CLK_GEN_UVC_TEST_RANDOM_SV
`define _CLK_GEN_UVC_TEST_RANDOM_SV

class clk_gen_uvc_test_vseq_random extends clk_gen_uvc_test_vseq_base;
    rand int unsigned repetitions;
    `uvm_object_utils(clk_gen_uvc_test_vseq_random)

    constraint c_repetitions {
        repetitions inside {[1:100]};
    }

    function new (string name = "clk_gen_uvc_test_vseq_random");
        super.new(name);
        set_automatic_phase_objection(1);

        repetitions = 1;
    endfunction

    task body();
        `uvm_info(get_name(), $sformatf("Starting for %0d repetitions", repetitions), UVM_MEDIUM)
        repeat (repetitions) begin
            `uvm_do_on(start_seq, p_sequencer.clk_sqr)
            wait_ns();
            `uvm_do_on(stop_seq, p_sequencer.clk_sqr)
            wait_ns();
            `uvm_do_on(start_seq, p_sequencer.clk_sqr)
            wait_ns();
        end
    endtask
endclass

class clk_gen_uvc_test_random extends clk_gen_uvc_test_base;
    `uvm_component_utils(clk_gen_uvc_test_random)

    function new (string name = "clk_gen_uvc_test_random", uvm_component parent);
        super.new(name, parent);
        randomize_agents = '1;
    endfunction

    function void set_type_overrides();
        set_type_override_by_type(clk_gen_uvc_test_vseq_base::get_type(), clk_gen_uvc_test_vseq_random::get_type());
    endfunction
endclass

`endif //_CLK_GEN_UVC_TEST_RANDOM_SV
