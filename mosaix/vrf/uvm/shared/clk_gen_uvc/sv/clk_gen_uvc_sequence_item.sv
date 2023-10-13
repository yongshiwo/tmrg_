`ifndef _CLK_GEN_UVC_SEQUENCE_ITEM_SV
`define _CLK_GEN_UVC_SEQUENCE_ITEM_SV

class clk_gen_uvc_sequence_item extends uvm_sequence_item;
    rand int unsigned period;       //clock period in base_units
    rand int unsigned max_jitter;   //Max p-p RMS jitter
    rand int unsigned phase;        //clock phase in degrees

    `uvm_object_utils_begin(clk_gen_uvc_sequence_item)
        `uvm_field_int(period, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(max_jitter, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(phase, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    constraint c_period {
        period%2 == 0;
    }

    constraint c_default {
        soft period inside {[2:1000]};
        soft max_jitter == 0;
        soft phase == 0;
    }

    constraint c_phase {
        phase inside {[0:359]};
    }

    function new (string name = "clk_gen_sequence_item");
        super.new(name);
    endfunction
endclass

`endif //_CLK_GEN_UVC_SEQUENCE_ITEM_SV
