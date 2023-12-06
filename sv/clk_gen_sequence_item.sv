`ifndef _CLK_GEN_SEQUENCE_ITEM_SV
`define _CLK_GEN_SEQUENCE_ITEM_SV

class clk_gen_sequence_item extends uvm_sequence_item;
    
    int unsigned index;         //Index of the derived clock
    string name;                //Name of derived clock (that is registered in cfg)
    bit enable;                 //Enables the clock
    int unsigned ratio;         //Clock frequency division ratio with respect to fast clock
    clk_gen_uvc_time_t jitter;  //Peak-to-peak RMS jitter on the derived clock
    int unsigned phase;         //Phase of the derived clock in degree

    `uvm_object_utils_begin(clk_gen_sequence_item)
        `uvm_field_int(index, UVM_DEFAULT | UVM_DEC)
        `uvm_field_string(name, UVM_DEFAULT)
        `uvm_field_int(enable, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(ratio, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(jitter, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(phase, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    function new (string name = "clk_gen_sequence_item");
        super.new(name);
    endfunction
endclass

`endif //_CLK_GEN_SEQUENCE_ITEM_SV
