# CLK_GEN_UVC

Generates clocks.

# HOW TO

Instantiate clk_gen_uvc_env_cfg in your sve_env and add any agent using the add_*_agent calls. Store this object in the config db, in the context of your sve_env, using the name of the clk_gen_uvc_env instance that you'll create as instance name, and cfg as field name.
Instantiate a clk_gen_uvc_env in your sve_env.

```
class my_sve_env extends uvm_env;
    ...
    clk_gen_uvc_env_cfg clk_cfg;
    clk_gen_uvc_env     clk_env;
    ...

    virtual function void build_phase (uvm_phase phase);
        ...
        clk_cfg = clk_gen_uvc_env_cfg::type_id::create("clk_cfg");
        clk_cfg.add_active_agent();
        clk_cfg.add_active_agent();
        uvm_config_db#(clk_gen_uvc_env_cfg)::set(this, "clk_env", "cfg", clk_cfg);
        ...
        clk_env = clk_gen_uvc_env::type_id::create("clk_env", this);
        ...
    endfunction
    ...
    virtual function void connect_phase (uvm_phase phase);
        ...
        vsqr.clk40_sqr = clk_env.agent[0].sqr;
        vsqr.clk160_sqr = clk_env.agent[1].sqr;
        ...
    endfunction
endclass
```

In your test, use the pre-reset phase to start your clock(s). You can wrap everything in a virtual sequence, if you wish.

```
class my_test extends uvm_test;
    ...
    my_sve_env sve_env;
    ...
    virtual function void build_phase (uvm_phase phase);
        ...
        sve_env = my_sve_env::type_id::create("sve_env");
        ...
    endfunction
    
    ...
    
    virtual task pre_reset_phase (uvm_phase phase);
        clk_gen_uvc_sequence_start clk_seq;

        clk_seq = clk_gen_uvc_sequence_start::type_id::create("clk_seq");
        if (!clk_seq.randomize() with { item.period == 25ns; })
            `uvm_fatal(get_type_name(), "Cannot randomize 40MHz clock generator")
        clk_seq.start(sve_env.vsqr.clk40_sqr);

        if (!clk_seq.randomize() with { item.period == 6250ps; })
            `uvm_fatal(get_type_name(), "Cannot randomize 160MHz clock generator")
        clk_seq.start(sve_env.vsqr.clk160_sqr);
    endtask

    ...
endclass
```

Be careful to connect the proper interface to the proper agent in the static testbench

```
clk_gen_uvc_interface clk40_if();
assign tb_if.clk40 = clk40_if.clk;

clk_gen_uvc_interface clk160_if();
assign tb_if.clk160 = clk160_if.clk;

initial begin
    uvm_config_db#(virutal clk_gen_uvc_interface)::set(null, "*sve_env.clk_env.agent[0]", "vif", clk40_if);
    uvm_config_db#(virutal clk_gen_uvc_interface)::set(null, "*sve_env.clk_env.agent[1]", "vif", clk160_if);
end
```
