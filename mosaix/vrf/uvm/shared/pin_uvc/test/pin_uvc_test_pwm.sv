`ifndef _PIN_UVC_TEST_PWM_SV
`define _PIN_UVC_TEST_PWM_SV

class pin_uvc_test_pwm_vseq extends pin_uvc_test_base_vseq;
    pin_uvc_sequence_pwm pwm_seq;
    pin_uvc_sequence_pulse rst_pls_seq;

    `uvm_object_utils(pin_uvc_test_pwm_vseq)

    function new (string name = "pin_uvc_test_pwm_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    virtual task body();
        `uvm_info(get_type_name(), "Starting sequence", UVM_HIGH);

        `uvm_do_on_with(pwm_seq, p_sequencer.en_pin_sqr, { pwm_seq.period == 1000; })

        `uvm_do_on_with(rst_pls_seq, p_sequencer.rst_pin_sqr, { duration == 100ns; pulse_high == '0; })

        `uvm_do_on_with(pwm_seq, p_sequencer.en_pin_sqr, { pwm_seq.period == 1000; })

        `uvm_info(get_type_name(), "Sequence done", UVM_HIGH);
    endtask
endclass

class pin_uvc_test_pwm extends pin_uvc_test_base;
    `uvm_component_utils(pin_uvc_test_pwm)

    function new (string name = "pin_uvc_test_pwm", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void set_type_overrides();
        set_type_override_by_type(pin_uvc_test_base_vseq::get_type(), pin_uvc_test_pwm_vseq::get_type());
    endfunction
endclass

`endif //_PIN_UVC_TEST_PWM_SV
