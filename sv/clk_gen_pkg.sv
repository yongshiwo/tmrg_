package clk_gen_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

  `ifndef CLK_GEN_UVC_NUM_CLKS
    `define CLK_GEN_UVC_NUM_CLKS 12
  `endif

    parameter int NUM_CLKS = `CLK_GEN_UVC_NUM_CLKS;
    timeunit 1fs;
    timeprecision 1fs;

    typedef longint unsigned clk_gen_uvc_time_t;
    typedef enum {
        CLK_GEN_UVC_TIME_UNIT_US = 1000_000_000,
        CLK_GEN_UVC_TIME_UNIT_NS = 1000_000,
        CLK_GEN_UVC_TIME_UNIT_PS = 1000,
        CLK_GEN_UVC_TIME_UNIT_FS = 1
    } clk_gen_uvc_time_unit_e;

    `include "clk_gen_agent_cfg.sv"
    `include "clk_gen_sequence_item.sv"
    `include "clk_gen_driver.sv"
    `include "clk_gen_monitor.sv"
    `include "clk_gen_sequencer.sv"
    `include "clk_gen_agent.sv"

    `include "clk_gen_seqlib.sv"
endpackage
