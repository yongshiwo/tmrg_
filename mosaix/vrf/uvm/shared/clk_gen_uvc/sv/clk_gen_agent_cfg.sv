`ifndef _CLK_GEN_AGENT_CFG_SV
`define _CLK_GEN_AGENT_CFG_SV

class clk_gen_agent_cfg extends uvm_object;

    uvm_active_passive_enum is_active;

    //Time unit of clk_gen_uvc_time_t. Defaults to ps (CLK_GEN_UVC_TIME_UNIT_PS)
    clk_gen_uvc_time_unit_e time_unit = CLK_GEN_UVC_TIME_UNIT_PS;

    //Clock period of the base clock from which other clocks are derived
    //This is essentially the fastest clock that you want to generate
    clk_gen_uvc_time_t base_clk_period;

    //Maximum clock frequency division allowed in this agent. If the user 
    //requests a clock slower than base_clk_period*max_clk_ratio, then driver
    //throws an error
    int max_clk_ratio;

    local int derived_clk_index[string];
    local string derived_clk_name[int];

    `uvm_object_utils(clk_gen_agent_cfg)

    function new (string name = "clk_gen_agent_cfg");
        super.new(name);
    endfunction

    function void register_clk(string clk_name, int index);
        if(index >= NUM_CLKS) begin
            `uvm_fatal("CLK_GEN_UVC", $sformatf("Clock registration failure. Invalid clock index %0d. Max allowed = %0d", index, NUM_CLKS))
        end else if(derived_clk_name.exists(index)) begin
            `uvm_fatal("CLK_GEN_UVC", $sformatf("Clock registration failure. Clock index %0d is already registred for %s", index, derived_clk_name[index]))
        end else if(derived_clk_index.exists(clk_name)) begin
            `uvm_fatal("CLK_GEN_UVC", $sformatf("Clock registration failure. Clock name %s is already registred with index %0d", derived_clk_index[clk_name], clk_name))
        end
        derived_clk_index[clk_name] = index;
        derived_clk_name[index] = clk_name;
    endfunction

    function string sprint_registered_clocks();
      string ret;
      foreach(derived_clk_name[i]) begin
          ret = $sformatf("%s\n%3d : %s", ret, i, derived_clk_name[i]);
      end
      return ret;
    endfunction

    function string get_clk_name(int index);
        if(!derived_clk_name.exists(index)) begin
            `uvm_fatal("CLK_GEN_UVC", $sformatf("No registered clock for index %0d. Registered clocks:%s", index, sprint_registered_clocks()))
        end
        return derived_clk_name[index];
    endfunction

    function int get_clk_index(string name);
        if(!derived_clk_index.exists(name)) begin
            `uvm_fatal("CLK_GEN_UVC", $sformatf("No registered clock %s. Registered clocks:%s", name, sprint_registered_clocks()))
        end
        return derived_clk_index[name];
    endfunction

    function int convert_to_fs(clk_gen_uvc_time_t t);
      return int'(t*time_unit);
    endfunction

endclass

`endif //_CLK_GEN_AGENT_CFG_SV
