/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
 *  www.cern.ch/mosaix                                                         *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *                                                                             *
 *  History:                                                                   *
 *  2024/01/08 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

module services_node (
    input wire [4:0] sbb_addr_i,
    input wire sc_clk_i,
    input wire sc_rst_i,
    input wire sc_sync_i,
    input wire sc_wr_i,
    input wire [3:0] sc_rd_i,
    input wire sr_rst_i,
    input wire sr_clk_i,
    input wire sr_sel_i,
    input wire [1:0] sr_ctr_i,
    input wire sr_dat_from_lec_i,
    input wire sr_dat_from_rec_i,

    output wire [4:0] sbb_addr_o,
    output wire sc_clk_o,
    output wire sc_rst_o,
    output wire sc_sync_o,
    output wire sc_wr_o,
    output wire sc_rd_o,
    output wire sr_rst_o,
    output wire sr_clk_o,
    output wire sr_sel_o,
    output wire [1:0] sr_ctr_o,
    output wire sr_dat_from_lec_o,
    output wire sr_dat_from_rec_o,

    output wire [2:0] sw_avdd_en_o,
    output wire [2:0] sw_dvdd_en_o,
    output wire [2:0] sw_psub_en_o,
    output wire [2:0] tilemon_en_o,

    output wire [7:0] sbb_cfg_o
);
  // //////////////////////////////////////////////////
  // tmr directives
  // tmrg default triplicate
  // tmrg do_not_triplicate sbb_addr_i sbb_addr_o
  // tmrg do_not_triplicate sc_clk_i sc_clk_o
  // tmrg do_not_triplicate sc_wr_i sc_wr_o
  // tmrg do_not_triplicate sc_rd_i sc_rd_o
  // tmrg do_not_triplicate sr_clk_i sr_clk_o
  // tmrg do_not_triplicate sr_sel_i sr_sel_o
  // tmrg do_not_triplicate sr_ctr_i sr_ctr_o
  // tmrg do_not_triplicate sr_dat_from_lec_i sr_dat_from_lec_o
  // tmrg do_not_triplicate sr_dat_from_rec_i sr_dat_from_rec_o
  // tmrg do_not_triplicate sw_avdd_en_o
  // tmrg do_not_triplicate sw_dvdd_en_o
  // tmrg do_not_triplicate sw_psub_en_o
  // tmrg do_not_triplicate tilemon_en_o
  // tmrg do_not_triplicate sbb_cfg_o

  localparam PmChipSel = 1'b0;
  localparam SbbChipSel = 1'b1;

  // //////////////////////////////////////////////////
  // Addr increment
  wire [4:0] sbb_addr;
  assign sbb_addr = sbb_addr_i + 5'd1;

  // //////////////////////////////////////////////////
  // shift register nodes
  wire sr_rst;
  assign sr_rst = sr_rst_i;
  wire sr_clk;
  assign sr_clk = sr_clk_i;
  wire sr_sel;
  assign sr_sel = sr_sel_i;
  wire [1:0] sr_ctr;
  assign sr_ctr = sr_ctr_i;
  wire sr_dat_from_lec;
  assign sr_dat_from_lec = sr_dat_from_lec_i;

  wire pm_sr_node_dat;
  wire sbb_sr_node_dat;

  wire [11:0] pm_sr_node_mem;
  wire [7:0] sbb_sr_node_mem;
  wire sr_dat_to_lec;

  wire [2:0] sw_avdd_en;
  wire [2:0] sw_dvdd_en;
  wire [2:0] sw_psub_en;
  wire [2:0] tilemon_en;
  wire [7:0] sbb_cfg;

  // power management shift register node
  sr_node #(
      .MemWidth(12)
  ) pm_sr_node_inst (
      .rst_i(sr_rst),
      .clk_i(sr_clk),
      .sel_i(sr_sel === PmChipSel),
      .ctr_i(sr_ctr),
      .dat_i(sr_dat_from_lec),
      .dat_o(pm_sr_node_dat),
      .mem_o(pm_sr_node_mem)
  );

  // sbb shift register node
  sr_node #(
      .MemWidth(8)
  ) sbb_sr_node_inst (
      .rst_i(sr_rst),
      .clk_i(sr_clk),
      .sel_i(sr_sel === SbbChipSel),
      .ctr_i(sr_ctr),
      .dat_i(sr_dat_from_lec),
      .dat_o(sbb_sr_node_dat),
      .mem_o(sbb_sr_node_mem)
  );

  assign sr_dat_to_lec =  sr_sel === PmChipSel ? pm_sr_node_dat :
                            sr_sel === SbbChipSel ? sbb_sr_node_dat :
                            1'b0;

  assign sw_avdd_en = pm_sr_node_mem[2:0];
  assign sw_dvdd_en = pm_sr_node_mem[5:3];
  assign sw_psub_en = pm_sr_node_mem[8:6];
  assign tilemon_en = pm_sr_node_mem[11:9];
  assign sbb_cfg = sbb_sr_node_mem;

  // //////////////////////////////////////////////////
  // slow control read
  reg sc_rd, next_sc_rd;
  wire next_sc_rdVoted = next_sc_rd;
  always @* next_sc_rd = |sc_rd_i;
  always @(posedge sc_clk_i) sc_rd <= next_sc_rdVoted;

  // //////////////////////////////////////////////////
  // resampling stage for slow control write
  reg sc_wr, next_sc_wr;
  wire next_sc_wrVoted = next_sc_wr;
  always @* next_sc_wr = sc_wr_i;
  always @(posedge sc_clk_i) sc_wr <= next_sc_wrVoted;

  // //////////////////////////////////////////////////
  // rebuffering and driving stages
  DFMCLKBUFD16A sbb_addr_0_preserve (
      .A(sbb_addr[0]),
      .Y(sbb_addr_o[0])
  );
  DFMCLKBUFD16A sbb_addr_1_preserve (
      .A(sbb_addr[1]),
      .Y(sbb_addr_o[1])
  );
  DFMCLKBUFD16A sbb_addr_2_preserve (
      .A(sbb_addr[2]),
      .Y(sbb_addr_o[2])
  );
  DFMCLKBUFD16A sbb_addr_3_preserve (
      .A(sbb_addr[3]),
      .Y(sbb_addr_o[3])
  );
  DFMCLKBUFD16A sbb_addr_4_preserve (
      .A(sbb_addr[4]),
      .Y(sbb_addr_o[4])
  );
  DFMCLKBUFD16A grst_preserve (
      .A(sc_rst_i),
      .Y(sc_rst_o)
  );
  DFMCLKBUFD16A gsync_preserve (
      .A(sc_sync_i),
      .Y(sc_sync_o)
  );
  DFMCLKBUFD16A sc_clk_preserve (
      .A(sc_clk_i),
      .Y(sc_clk_o)
  );
  DFMCLKBUFD16A sc_wr_preserve (
      .A(sc_wr),
      .Y(sc_wr_o)
  );
  DFMCLKBUFD16A sc_rd_preserve (
      .A(sc_rd),
      .Y(sc_rd_o)
  );
  DFMCLKBUFD16A sr_rst_preserve (
      .A(sr_rst_i),
      .Y(sr_rst_o)
  );
  DFMCLKBUFD16A sr_clk_preserve (
      .A(sr_clk_i),
      .Y(sr_clk_o)
  );
  DFMCLKBUFD16A sr_sel_o_preserve (
      .A(sr_sel_i),
      .Y(sr_sel_o)
  );
  DFMCLKBUFD16A sr_ctr_0_preserve (
      .A(sr_ctr_i[0]),
      .Y(sr_ctr_o[0])
  );
  DFMCLKBUFD16A sr_ctr_1_preserve (
      .A(sr_ctr_i[1]),
      .Y(sr_ctr_o[1])
  );
  DFMCLKBUFD16A sr_dat_from_lec_preserve (
      .A(sr_dat_to_lec),
      .Y(sr_dat_from_lec_o)
  );
  DFMCLKBUFD16A sr_dat_from_rec_preserve (
      .A(sr_dat_from_rec_i),
      .Y(sr_dat_from_rec_o)
  );

  DFMCLKBUFD16A sw_avdd_en_0_preserve (
      .A(sw_avdd_en[0]),
      .Y(sw_avdd_en_o[0])
  );
  DFMCLKBUFD16A sw_avdd_en_1_preserve (
      .A(sw_avdd_en[1]),
      .Y(sw_avdd_en_o[1])
  );
  DFMCLKBUFD16A sw_avdd_en_2_preserve (
      .A(sw_avdd_en[2]),
      .Y(sw_avdd_en_o[2])
  );
  DFMCLKBUFD16A sw_dvdd_en_0_preserve (
      .A(sw_dvdd_en[0]),
      .Y(sw_dvdd_en_o[0])
  );
  DFMCLKBUFD16A sw_dvdd_en_1_preserve (
      .A(sw_dvdd_en[1]),
      .Y(sw_dvdd_en_o[1])
  );
  DFMCLKBUFD16A sw_dvdd_en_2_preserve (
      .A(sw_dvdd_en[2]),
      .Y(sw_dvdd_en_o[2])
  );
  DFMCLKBUFD16A sw_psub_en_0_preserve (
      .A(sw_psub_en[0]),
      .Y(sw_psub_en_o[0])
  );
  DFMCLKBUFD16A sw_psub_en_1_preserve (
      .A(sw_psub_en[1]),
      .Y(sw_psub_en_o[1])
  );
  DFMCLKBUFD16A sw_psub_en_2_preserve (
      .A(sw_psub_en[2]),
      .Y(sw_psub_en_o[2])
  );
  DFMCLKBUFD16A tilemon_en_0_preserve (
      .A(tilemon_en[0]),
      .Y(tilemon_en_o[0])
  );
  DFMCLKBUFD16A tilemon_en_1_preserve (
      .A(tilemon_en[1]),
      .Y(tilemon_en_o[1])
  );
  DFMCLKBUFD16A tilemon_en_2_preserve (
      .A(tilemon_en[2]),
      .Y(tilemon_en_o[2])
  );

  DFMCLKBUFD16A sbb_cfg_0_preserve (
      .A(sbb_cfg[0]),
      .Y(sbb_cfg_o[0])
  );
  DFMCLKBUFD16A sbb_cfg_1_preserve (
      .A(sbb_cfg[1]),
      .Y(sbb_cfg_o[1])
  );
  DFMCLKBUFD16A sbb_cfg_2_preserve (
      .A(sbb_cfg[2]),
      .Y(sbb_cfg_o[2])
  );
  DFMCLKBUFD16A sbb_cfg_3_preserve (
      .A(sbb_cfg[3]),
      .Y(sbb_cfg_o[3])
  );
  DFMCLKBUFD16A sbb_cfg_4_preserve (
      .A(sbb_cfg[4]),
      .Y(sbb_cfg_o[4])
  );
  DFMCLKBUFD16A sbb_cfg_5_preserve (
      .A(sbb_cfg[5]),
      .Y(sbb_cfg_o[5])
  );
  DFMCLKBUFD16A sbb_cfg_6_preserve (
      .A(sbb_cfg[6]),
      .Y(sbb_cfg_o[6])
  );
  DFMCLKBUFD16A sbb_cfg_7_preserve (
      .A(sbb_cfg[7]),
      .Y(sbb_cfg_o[7])
  );


  // tmrg do_not_triplicate sbb_addr_0_preserve
  // tmrg do_not_triplicate sbb_addr_1_preserve
  // tmrg do_not_triplicate sbb_addr_2_preserve
  // tmrg do_not_triplicate sbb_addr_3_preserve
  // tmrg do_not_triplicate grst_preserve
  // tmrg do_not_triplicate gsync_preserve
  // tmrg do_not_triplicate sc_wr_preserve
  // tmrg do_not_triplicate sc_rd_preserve
  // tmrg do_not_triplicate sr_rst_preserve
  // tmrg do_not_triplicate sr_clk_preserve
  // tmrg do_not_triplicate sr_sel_o_preserve
  // tmrg do_not_triplicate sr_ctr_0_preserve
  // tmrg do_not_triplicate sr_ctr_1_preserve
  // tmrg do_not_triplicate sr_dat_from_lec_preserve
  // tmrg do_not_triplicate sr_dat_from_rec_preserve
  // tmrg do_not_triplicate sw_avdd_en_0_preserve
  // tmrg do_not_triplicate sw_avdd_en_1_preserve
  // tmrg do_not_triplicate sw_avdd_en_2_preserve
  // tmrg do_not_triplicate sw_dvdd_en_0_preserve
  // tmrg do_not_triplicate sw_dvdd_en_1_preserve
  // tmrg do_not_triplicate sw_dvdd_en_2_preserve
  // tmrg do_not_triplicate sw_psub_en_0_preserve
  // tmrg do_not_triplicate sw_psub_en_1_preserve
  // tmrg do_not_triplicate sw_psub_en_2_preserve
  // tmrg do_not_triplicate tilemon_en_0_preserve
  // tmrg do_not_triplicate tilemon_en_1_preserve
  // tmrg do_not_triplicate tilemon_en_2_preserve
  // tmrg do_not_triplicate sbb_cfg_0_preserve
  // tmrg do_not_triplicate sbb_cfg_1_preserve
  // tmrg do_not_triplicate sbb_cfg_2_preserve
  // tmrg do_not_triplicate sbb_cfg_3_preserve
  // tmrg do_not_triplicate sbb_cfg_4_preserve
  // tmrg do_not_triplicate sbb_cfg_5_preserve
  // tmrg do_not_triplicate sbb_cfg_6_preserve
  // tmrg do_not_triplicate sbb_cfg_7_preserve

endmodule
