`timescale 1ps/1ps

package clk_gen_uvc_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import toolbox_pkg::*;
    `include "toolbox_macros.svh"

    `include "clk_gen_uvc_agent_cfg.sv"
    `include "clk_gen_uvc_sequence_item.sv"
    `include "clk_gen_uvc_driver.sv"
    `include "clk_gen_uvc_monitor.sv"
    `include "clk_gen_uvc_sequencer.sv"
    `include "clk_gen_uvc_cov_collector.sv"
    `include "clk_gen_uvc_agent.sv"

    `include "clk_gen_uvc_env_cfg.sv"
    `include "clk_gen_uvc_env.sv"

    `include "clk_gen_uvc_seqlib.sv"
endpackage
