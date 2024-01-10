`ifndef _PIN_UVC_TEST_BASE_SV
`define _PIN_UVC_TEST_BASE_SV

class pin_uvc_test_base_vseq extends uvm_sequence_base;
    pin_uvc_sequence_item itm;

    `uvm_declare_p_sequencer(pin_uvc_sve_virtual_sequencer)

    `uvm_object_utils(pin_uvc_test_base_vseq)

    function new (string name = "pin_uvc_test_base_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    virtual task body();
        `uvm_info(get_name(), "Starting sequence", UVM_DEBUG)
        `uvm_do_on_with(itm, p_sequencer.en_pin_sqr, {itm.value == '1;})
        #(99900ns);
        `uvm_info(get_name(), "Sequence done", UVM_DEBUG)
    endtask
endclass

class pin_uvc_test_base extends uvm_test;
    pin_uvc_sve_env 		sve_env;
    pin_uvc_test_base_vseq 	vseq;
    pin_uvc_sve_reset_pulse_vseq reset_seq;

    pin_uvc_hw_config hw_cfg;

    `uvm_component_utils(pin_uvc_test_base)

    function new (string name = "pin_uvc_test_base", uvm_component parent);
        super.new(name, parent);
        set_type_overrides();
    endfunction

    virtual function void set_type_overrides();
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        sve_env = pin_uvc_sve_env::type_id::create("sve_env", this);
        `TOOLBOX_GET_OBJECT_OR_FAIL("hw_cfg", hw_cfg, pin_uvc_hw_config, null, "hw_cfg")
        `uvm_info(get_type_name(), hw_cfg.sprint(), UVM_HIGH)
    endfunction

    virtual task reset_phase (uvm_phase phase);
        reset_seq = pin_uvc_sve_reset_pulse_vseq::type_id::create("reset_vseq");
        reset_seq.set_starting_phase(phase);
        reset_seq.start(sve_env.vsqr.rst_pin_sqr);
    endtask

    virtual task main_phase (uvm_phase phase);
        vseq = pin_uvc_test_base_vseq::type_id::create("test_vseq");
        vseq.set_starting_phase(phase);
        vseq.start(sve_env.vsqr);
    endtask
endclass


`endif //_PIN_UVC_TEST_BASE_SV
