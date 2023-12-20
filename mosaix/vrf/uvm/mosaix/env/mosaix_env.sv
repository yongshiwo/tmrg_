`ifndef _MOSAIX_ENV__SV
`define _MOSAIX_ENV__SV
class mosaix_env extends uvm_env;

    mosaix_env_cfg  m_cfg;
    mosaix_vsqr     m_vsqr;
    lec_env         m_lec_env;
    lec_env_cfg     m_lec_cfg;
    tile_env        m_tile_env[144];
    tile_env_cfg    m_tile_cfg[144];

    `uvm_component_utils(mosaix_env)

    function new(string name="mosaix_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(mosaix_env_cfg)::get(this, "*", "mosaix_env_cfg", m_cfg)) begin
            `uvm_fatal("MOSAIX_ENV", "Configuration object is not set properly")
        end
        m_vsqr = mosaix_vsqr::type_id::create("vsqr", this);

        m_lec_env = lec_env::type_id::create("lec_env", this);
        m_lec_cfg = lec_env_cfg::type_id::create("lec_env_cfg", this);
        m_lec_cfg.is_active = UVM_PASSIVE;
        uvm_config_db#(lec_env_cfg)::set(m_lec_env, "*", "lec_env_cfg", m_lec_cfg);

        foreach(m_tile_env[i]) begin
            m_tile_env[i] = tile_env::type_id::create($sformatf("tile_env[%0d]", i), this);
            m_tile_cfg[i] = tile_env_cfg::type_id::create($sformatf("tile_env_cfg[%0d]", i), this);
            m_tile_cfg[i].is_active = UVM_PASSIVE;
            uvm_config_db#(tile_env_cfg)::set(m_tile_env[i], "*", "tile_env_cfg", m_tile_cfg[i]);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        m_vsqr.lec_sqr = m_lec_env.vsqr;
        foreach(m_tile_env[i]) m_vsqr.tile_sqr[i] = m_tile_env[i].vsqr;
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
