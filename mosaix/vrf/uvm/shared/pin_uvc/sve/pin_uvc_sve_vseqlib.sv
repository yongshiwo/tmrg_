`ifndef __PIN_UVC_SVE_VSEQLIB_SV
`define __PIN_UVC_SVE_VSEQLIB_SV

class pin_uvc_sve_base_vseq extends uvm_sequence_base;
    `uvm_object_utils(pin_uvc_sve_base_vseq)

    function new (string name = "pin_uvc_sve_base_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction
endclass

class pin_uvc_sve_reset_pulse_vseq extends uvm_sequence_base;
    pin_uvc_sequence_pulse pls;

    `uvm_object_utils(pin_uvc_sve_reset_pulse_vseq)

    function new (string name = "pin_uvc_sve_reset_pulse_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    task body();
        `uvm_info(get_type_name(), "Starting sequence", UVM_HIGH)

        `uvm_do_with(pls, { duration == 100ns; pulse_high == '0; })

        `uvm_info(get_type_name(), "Sequence done", UVM_HIGH)
    endtask
endclass


`endif //__PIN_UVC_SVE_VSEQLIB_SV
