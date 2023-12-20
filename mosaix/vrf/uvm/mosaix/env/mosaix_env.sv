`ifndef _MOSAIX_ENV__SV
`define _MOSAIX_ENV__SV
class mosaix_env extends uvm_env;

    mosaix_env_cfg  cfg;
    mosaix_vsqr     vsqr;
    lec_env         lec_env;
    lec_env_cfg     lec_cfg;
    tile_env        tile_env[144];
    tile_env_cfg    tile_cfg[144];

    `uvm_component_utils(mosaix_env)

    function new(string name="mosaix_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(mosaix_env_cfg)::get(this, "*", "mosaix_env_cfg", cfg)) begin
            `uvm_fatal("MOSAIX_ENV", "Configuration object is not set properly")
        end
        vsqr    = mosaix_vsqr::type_id::create("vsqr", this);

        lec_env = lec_env::type_id::create("lec_env", this);
        lec_cfg = lec_env_cfg::type_id::create("lec_env_cfg", this);
        uvm_config_db#(lec_env_cfg)::set(lec_env, "*", "lec_env_cfg", lec_cfg);

        foreach(tile_env[i]) begin
            tile_env[i] = tile_env::type_id::create($sformatf("tile_env[%0d]", i), this);
            tile_cfg[i] = tile_env_cfg::type_id::create($sformatf("tile_env_cfg[%0d]", i), this);
            uvm_config_db#(tile_env_cfg)::set(tile_env[i], "*", "tile_env_cfg", tile_cfg[i]);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        vsqr.lec_sqr = lec_env.vsqr;
        foreach(tile_env[i]) vsqr.tile_sqr[i] = tile_env.vsqr;
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
