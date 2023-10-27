`ifndef _CLK_GEN_UVC_TEST_BASE_SV
`define _CLK_GEN_UVC_TEST_BASE_SV

class clk_gen_uvc_test_vseq_base extends uvm_sequence_base;
    clk_gen_uvc_sequence_start start_seq;
    clk_gen_uvc_sequence_stop  stop_seq;

    `uvm_declare_p_sequencer(clk_gen_uvc_sve_vsqr)

    `uvm_object_utils(clk_gen_uvc_test_vseq_base)

    function new (string name = "clk_gen_uvc_test_vseq_base");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    virtual task wait_ns(int unsigned t = 0);
        string randstate;
        process p = process::self();

        if (t == 0) begin
            randstate = p.get_randstate();
            #($urandom_range(1,2000)*1ns);
            p.set_randstate(randstate);
        end
        else begin
            #(t*1ns);
        end
    endtask

    virtual task body();
        `uvm_do_on_with(start_seq, p_sequencer.clk_sqr, {start_seq.item.period == 10; start_seq.item.max_jitter == '0;})
        wait_ns(2000);
        `uvm_do_on(stop_seq, p_sequencer.clk_sqr)
        wait_ns(100);
        `uvm_do_on_with(start_seq, p_sequencer.clk_sqr, {start_seq.item.period == 10; start_seq.item.max_jitter == '0;})
        wait_ns(2000);
    endtask

endclass

class clk_gen_uvc_test_base extends uvm_test;
    clk_gen_uvc_sve_env sve_env;
    clk_gen_uvc_sve_reset_vseq reset_seq;
    clk_gen_uvc_sve_configure_vseq configure_seq;
    clk_gen_uvc_test_vseq_base main_seq;

    int unsigned reset_counter;
    bit randomize_agents;

    `uvm_component_utils(clk_gen_uvc_test_base)

    function new (string name = "clk_gen_uvc_test_base", uvm_component parent);
        super.new(name, parent);
        set_type_overrides();

        reset_counter = 0;
        randomize_agents = '0;
    endfunction

    virtual function void set_type_overrides();
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `uvm_info(get_name(), "Starting build phase", UVM_HIGH)
        sve_env = clk_gen_uvc_sve_env::type_id::create("sve_env", this);
        sve_env.randomize_agents = randomize_agents;
        `uvm_info(get_name(), "Build phase done", UVM_HIGH)
    endfunction

    task reset_phase (uvm_phase phase);
        `uvm_info(get_name(), "Starting reset phase", UVM_HIGH)
        reset_seq = clk_gen_uvc_sve_reset_vseq::type_id::create("reset_seq");
        reset_seq.set_starting_phase(phase);
        reset_seq.start(sve_env.vsqr);

        reset_counter++;
        `uvm_info(get_name(), "Reset phase done", UVM_HIGH)
    endtask

    task configure_phase(uvm_phase phase);
        `uvm_info(get_name(), "Starting configure phase", UVM_HIGH)
        configure_seq = clk_gen_uvc_sve_configure_vseq::type_id::create("configure_seq");
        configure_seq.set_starting_phase(phase);
        configure_seq.start(sve_env.vsqr);
        `uvm_info(get_name(), "Configure phase done", UVM_HIGH)
    endtask

    virtual task main_phase (uvm_phase phase);
        `uvm_info(get_name(), "Starting main phase", UVM_HIGH)
        main_seq = clk_gen_uvc_test_vseq_base::type_id::create("main_seq");
        if (!main_seq.randomize())
            `uvm_fatal(get_name(), "Could not randomize main sequence");
        main_seq.set_starting_phase(phase);
        main_seq.start(sve_env.vsqr);

        if (reset_counter < 2)
            phase.jump(uvm_reset_phase::get());
        `uvm_info(get_name(), "Main phase done", UVM_HIGH)
    endtask
endclass

`endif //_CLK_GEN_UVC_TEST_BASE_SV
