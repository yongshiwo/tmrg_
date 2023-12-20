`ifndef _PIN_UVC_SEQLIB_SV
`define _PIN_UVC_SEQLIB_SV

class pin_uvc_sequence_base extends uvm_sequence_base;
    rand pin_uvc_sequence_item item;
    `uvm_object_utils(pin_uvc_sequence_base)

    function new (string name = "pin_uvc_sequence_base");
        super.new(name);
        set_automatic_phase_objection(1);
        `uvm_create(item)
    endfunction

    function void post_randomize();
        item.do_not_randomize = '1;
    endfunction

    task body();
        `uvm_info(get_name(), {"Starting sequence\n", item.sprint()}, UVM_DEBUG)
        `uvm_send(item)
        `uvm_info(get_name(), "Sequence done", UVM_DEBUG)
    endtask
endclass

class pin_uvc_sequence_pulse extends pin_uvc_sequence_base;
    rand time   duration;
    rand bit    pulse_high;

    `uvm_object_utils_begin(pin_uvc_sequence_pulse)
        `uvm_field_int(pulse_high, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(duration, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    constraint c_duration {
        soft duration inside {[1ns:1us]};
    }

    function new (string name = "pin_uvc_sequence_pulse");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    task body();
        `uvm_info(get_type_name(), $sformatf("Starting sequence with duration %0d ns", duration/1ns), UVM_HIGH)

        `uvm_do_with(item, { value == pulse_high; })
        #(duration);
        `uvm_do_with(item, { value == ~pulse_high; })

        `uvm_info(get_type_name(), $sformatf("Sequence done"), UVM_HIGH)
    endtask
endclass

class pin_uvc_sequence_pwm extends pin_uvc_sequence_base;
    rand int unsigned pulses;
    rand time         period;
    rand int unsigned duty_cycle;
    rand bit          end_high;

    time      high_duration;
    time      low_duration;

    `uvm_object_utils_begin(pin_uvc_sequence_pwm)
        `uvm_field_int(pulses, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(period, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(duty_cycle, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(end_high, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    constraint c_pulses {
        soft pulses inside {[1:100]};
    }

    constraint c_period {
        soft period inside {[1ns:100ns]};
    }

    constraint c_duty_cycle {
        soft duty_cycle inside {[10:80]};
    }

    function new (string name = "pin_uvc_sequence_pwm");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    function void post_randomize();
        high_duration   = period*duty_cycle/100;
        low_duration    = period-high_duration;
    endfunction

    task body();
        `uvm_info(get_type_name(), $sformatf("Starting PWM sequence with %0d pulses of period %t and %0d%% duty cycle (%t high, %t low)", pulses, period, duty_cycle, high_duration, low_duration), UVM_HIGH)
        repeat (pulses) begin
            `uvm_info(get_type_name(), "Rising signal", UVM_DEBUG)
            `uvm_do_with(item, { value == '1; })
            `uvm_info(get_type_name(), $sformatf("Signal high, waiting %t", high_duration), UVM_DEBUG)
            #(high_duration);
            `uvm_info(get_type_name(), "Lowering signal", UVM_DEBUG)
            `uvm_do_with(item, { value == '0; })
            `uvm_info(get_type_name(), $sformatf("Signal low, waiting %t", low_duration), UVM_DEBUG)
            #(low_duration);
        end
        `uvm_info(get_type_name(), "PWM sequence done", UVM_HIGH)
    endtask
endclass


// This sequence sets the pin at the value specified
class pin_uvc_sequence_set extends pin_uvc_sequence_base;
    rand bit    value;

    `uvm_object_utils_begin(pin_uvc_sequence_set)
        `uvm_field_int(value, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    function new (string name = "pin_uvc_sequence_set");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction


    task body();
        `uvm_info(get_type_name(), $sformatf("Setting pin to 1'b%b",value), UVM_HIGH)
        `uvm_do_with(item, { value == value; })
        `uvm_info(get_type_name(), $sformatf("Sequence done"), UVM_HIGH)
    endtask
endclass


`endif //_PIN_UVC_SEQLIB_SV
