/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/08/03 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

// LEC IOs. Need to understand how to include power aware RTL simulations
// Power IOs:
//   - PSUB
//   - GAVDD
//   - GAVSS
//   - GDVDD
//   - GDVSS
//   - LAVDD
//   - LAVSS
//   - LDVDD
//   - LDVSS

// tile IOs. Need to understand how to include power aware RTL simulations
// For the moment: only power
// Power IOs:
//   - PSUB
//   - GAVDD
//   - GAVSS
//   - GDVDD
//   - GDVSS
//   - SVDD
//   - SVSS

// verilog_lint: waive-start module-filename

`ifdef SMOSAIXFP
  `define MOSAIX_MOD_NAME smosaixfp
  `define LEC_MOD_NAME lecfp
  `define RSU_MOD_NAME rsufp
  `define REC_MOD_NAME recfp
  `define NR_RSU 1
`elsif MOSAIXFP
  `define MOSAIX_MOD_NAME mosaixfp
  `define LEC_MOD_NAME lecfp
  `define RSU_MOD_NAME rsufp
  `define REC_MOD_NAME recfp
  `define NR_RSU 12
  `define RSU12
`elsif SMOSAIX
  `define MOSAIX_MOD_NAME smosaix
  `define LEC_MOD_NAME lec
  `define RSU_MOD_NAME rsu
  `define REC_MOD_NAME rec
  `define NR_RSU 1
`elsif MOSAIX
  `define MOSAIX_MOD_NAME mosaix
  `define LEC_MOD_NAME lec
  `define RSU_MOD_NAME rsu
  `define REC_MOD_NAME rec
  `define NR_RSU 12
  `define RSU12
`else
`endif

module `MOSAIX_MOD_NAME
(

    output wire [3:0] HSDATATOP_p_o,
    output wire [3:0] HSDATATOP_n_o,
    output wire [3:0] HSDATABOT_p_o,
    output wire [3:0] HSDATABOT_n_o,
    input wire PMWR_p_i,
    input wire PMWR_n_i,
    output wire PMRD_p_o,
    output wire PMRD_n_o,
    input wire GCLK_p_i,
    input wire GCLK_n_i,
    input wire GRSTB_p_i,
    input wire GRSTB_n_i,
    input wire SYNC_p_i,
    input wire SYNC_n_i,
    input wire SCWR_p_i,
    input wire SCWR_n_i,
    output wire SCRD_p_o,
    output wire SCRD_n_o

);

  // wire definition
  wire [`NR_RSU:0][4:0] t_sbb_addr_p;
  wire [`NR_RSU:0][4:0] t_sbb_addr_n;
  wire [`NR_RSU:0] t_sbb_clk_p;
  wire [`NR_RSU:0] t_sbb_clk_n;
  wire [`NR_RSU:0] t_sbb_rst_bar_p;
  wire [`NR_RSU:0] t_sbb_rst_bar_n;
  wire [`NR_RSU:0] t_sbb_sync_p;
  wire [`NR_RSU:0] t_sbb_sync_n;
  wire [`NR_RSU:0] t_sbb_scwr_p;
  wire [`NR_RSU:0] t_sbb_scwr_n;
  wire [`NR_RSU:0] t_sbb_scrd_p;
  wire [`NR_RSU:0] t_sbb_scrd_n;
  wire [`NR_RSU:0][71:0] t_sbb_tx_data_p;
  wire [`NR_RSU:0][71:0] t_sbb_tx_data_n;
  wire [`NR_RSU:0] t_pm_sc_rst;
  wire [`NR_RSU:0] t_pm_sc_clk;
  wire [`NR_RSU:0][1:0] t_pm_sc_ctr;
  wire [`NR_RSU:0] t_pm_sc_data_from_lec_side;
  wire [`NR_RSU:0] t_pm_sc_data_from_rec_side;
  wire t_ubias_mon_volt_mon;
  wire t_ubias_mon_curr_mon;

  wire [`NR_RSU:0][4:0] b_sbb_addr_p;
  wire [`NR_RSU:0][4:0] b_sbb_addr_n;
  wire [`NR_RSU:0] b_sbb_clk_p;
  wire [`NR_RSU:0] b_sbb_clk_n;
  wire [`NR_RSU:0] b_sbb_rst_bar_p;
  wire [`NR_RSU:0] b_sbb_rst_bar_n;
  wire [`NR_RSU:0] b_sbb_sync_p;
  wire [`NR_RSU:0] b_sbb_sync_n;
  wire [`NR_RSU:0] b_sbb_scwr_p;
  wire [`NR_RSU:0] b_sbb_scwr_n;
  wire [`NR_RSU:0] b_sbb_scrd_p;
  wire [`NR_RSU:0] b_sbb_scrd_n;
  wire [`NR_RSU:0][71:0] b_sbb_tx_data_p;
  wire [`NR_RSU:0][71:0] b_sbb_tx_data_n;
  wire [`NR_RSU:0] b_pm_sc_rst;
  wire [`NR_RSU:0] b_pm_sc_clk;
  wire [`NR_RSU:0][1:0] b_pm_sc_ctr;
  wire [`NR_RSU:0] b_pm_sc_data_from_lec_side;
  wire [`NR_RSU:0] b_pm_sc_data_from_rec_side;
  wire b_ubias_mon_volt_mon;
  wire b_ubias_mon_curr_mon;


  `LEC_MOD_NAME lec_inst (
      // pad interface
      .HSDATATOP_p_o(HSDATATOP_p_o),
      .HSDATATOP_n_o(HSDATATOP_n_o),
      .PMWR_p_i(PMWR_p_i),
      .PMWR_n_i(PMWR_n_i),
      .PMRD_p_o(PMRD_p_o),
      .PMRD_n_o(PMRD_n_o),
      .GCLK_p_i(GCLK_p_i),
      .GCLK_n_i(GCLK_n_i),
      .GRSTB_p_i(GRSTB_p_i),
      .GRSTB_n_i(GRSTB_n_i),
      .SYNC_p_i(SYNC_p_i),
      .SYNC_n_i(SYNC_n_i),
      .SCWR_p_i(SCWR_p_i),
      .SCWR_n_i(SCWR_n_i),
      .SCRD_p_o(SCRD_p_o),
      .SCRD_n_o(SCRD_n_o),
      .HSDATABOT_p_o(HSDATABOT_p_o),
      .HSDATABOT_n_o(HSDATABOT_n_o),

      // top mosaix
      .t_sbb_addr_p_o(t_sbb_addr_p[0]),
      .t_sbb_addr_n_o(t_sbb_addr_n[0]),
      .t_sbb_clk_p_o(t_sbb_clk_p[0]),
      .t_sbb_clk_n_o(t_sbb_clk_n[0]),
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_p[0]),
      .t_sbb_rst_bar_n_o(t_sbb_rst_bar_n[0]),
      .t_sbb_sync_p_o(t_sbb_sync_p[0]),
      .t_sbb_sync_n_o(t_sbb_sync_n[0]),
      .t_sbb_scwr_p_o(t_sbb_scwr_p[0]),
      .t_sbb_scwr_n_o(t_sbb_scwr_n[0]),
      .t_sbb_scrd_p_i(t_sbb_scrd_p[0]),
      .t_sbb_scrd_n_i(t_sbb_scrd_n[0]),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p[0]),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n[0]),
      .t_pm_sc_rst_o(t_pm_sc_rst[0]),
      .t_pm_sc_clk_o(t_pm_sc_clk[0]),
      .t_pm_sc_ctr_o(t_pm_sc_ctr[0]),
      .t_pm_sc_data_from_lec_side_o(t_pm_sc_data_from_lec_side[0]),
      .t_pm_sc_data_from_rec_side_i(t_pm_sc_data_from_rec_side[0]),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon),

      // bottom mosaix
      .b_sbb_addr_p_o(b_sbb_addr_p[0]),
      .b_sbb_addr_n_o(b_sbb_addr_n[0]),
      .b_sbb_clk_p_o(b_sbb_clk_p[0]),
      .b_sbb_clk_n_o(b_sbb_clk_n[0]),
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_p[0]),
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_n[0]),
      .b_sbb_sync_p_o(b_sbb_sync_p[0]),
      .b_sbb_sync_n_o(b_sbb_sync_n[0]),
      .b_sbb_scwr_p_o(b_sbb_scwr_p[0]),
      .b_sbb_scwr_n_o(b_sbb_scwr_n[0]),
      .b_sbb_scrd_p_i(b_sbb_scrd_p[0]),
      .b_sbb_scrd_n_i(b_sbb_scrd_n[0]),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p[0]),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n[0]),
      .b_pm_sc_rst_o(b_pm_sc_rst[0]),
      .b_pm_sc_clk_o(b_pm_sc_clk[0]),
      .b_pm_sc_ctr_o(b_pm_sc_ctr[0]),
      .b_pm_sc_data_from_lec_side_o(b_pm_sc_data_from_lec_side[0]),
      .b_pm_sc_data_from_rec_side_i(b_pm_sc_data_from_rec_side[0]),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon)
  );

  `define RSU_MOD(mod_name, index) \
      mod_name rsu_inst_``index (\
      .t_sbb_addr_p_i(t_sbb_addr_p[index]),\
      .t_sbb_addr_n_i(t_sbb_addr_n[index]),\
      .t_sbb_addr_p_o(t_sbb_addr_p[index+1]),\
      .t_sbb_addr_n_o(t_sbb_addr_n[index+1]),\
      .t_sbb_clk_p_i(t_sbb_clk_p[index]),\
      .t_sbb_clk_n_i(t_sbb_clk_n[index]),\
      .t_sbb_clk_p_o(t_sbb_clk_p[index+1]),\
      .t_sbb_clk_n_o(t_sbb_clk_n[index+1]),\
      .t_sbb_rst_bar_p_i(t_sbb_rst_bar_p[index]),\
      .t_sbb_rst_bar_n_i(t_sbb_rst_bar_n[index]),\
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_p[index+1]),\
      .t_sbb_rst_bar_n_o(t_sbb_rst_bar_n[index+1]),\
      .t_sbb_sync_p_i(t_sbb_sync_p[index]),\
      .t_sbb_sync_n_i(t_sbb_sync_n[index]),\
      .t_sbb_sync_p_o(t_sbb_sync_p[index+1]),\
      .t_sbb_sync_n_o(t_sbb_sync_n[index+1]),\
      .t_sbb_scwr_p_i(t_sbb_scwr_p[index]),\
      .t_sbb_scwr_n_i(t_sbb_scwr_n[index]),\
      .t_sbb_scwr_p_o(t_sbb_scwr_p[index+1]),\
      .t_sbb_scwr_n_o(t_sbb_scwr_n[index+1]),\
      .t_sbb_scrd_p_o(t_sbb_scrd_p[index]),\
      .t_sbb_scrd_n_o(t_sbb_scrd_n[index]),\
      .t_sbb_scrd_p_i(t_sbb_scrd_p[index+1]),\
      .t_sbb_scrd_n_i(t_sbb_scrd_n[index+1]),\
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p[index]),\
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n[index]),\
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p[index+1]),\
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n[index+1]),\
      .t_pm_sc_rst_i(t_pm_sc_rst[index]),\
      .t_pm_sc_rst_o(t_pm_sc_rst[index+1]),\
      .t_pm_sc_clk_i(t_pm_sc_clk[index]),\
      .t_pm_sc_clk_o(t_pm_sc_clk[index+1]),\
      .t_pm_sc_ctr_i(t_pm_sc_ctr[index]),\
      .t_pm_sc_ctr_o(t_pm_sc_ctr[index+1]),\
      .t_pm_sc_data_from_lec_side_i(t_pm_sc_data_from_lec_side[index+1]),\
      .t_pm_sc_data_from_lec_side_o(t_pm_sc_data_from_lec_side[index]),\
      .t_pm_sc_data_from_rec_side_i(t_pm_sc_data_from_rec_side[index]),\
      .t_pm_sc_data_from_rec_side_o(t_pm_sc_data_from_rec_side[index+1]),\
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),\
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon),\
      .b_sbb_addr_p_i(b_sbb_addr_p[index]),\
      .b_sbb_addr_n_i(b_sbb_addr_n[index]),\
      .b_sbb_addr_p_o(b_sbb_addr_p[index+1]),\
      .b_sbb_addr_n_o(b_sbb_addr_n[index+1]),\
      .b_sbb_clk_p_i(b_sbb_clk_p[index]),\
      .b_sbb_clk_n_i(b_sbb_clk_n[index]),\
      .b_sbb_clk_p_o(b_sbb_clk_p[index+1]),\
      .b_sbb_clk_n_o(b_sbb_clk_n[index+1]),\
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_p[index]),\
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_n[index]),\
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_p[index+1]),\
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_n[index+1]),\
      .b_sbb_sync_p_i(b_sbb_sync_p[index]),\
      .b_sbb_sync_n_i(b_sbb_sync_n[index]),\
      .b_sbb_sync_p_o(b_sbb_sync_p[index+1]),\
      .b_sbb_sync_n_o(b_sbb_sync_n[index+1]),\
      .b_sbb_scwr_p_i(b_sbb_scwr_p[index]),\
      .b_sbb_scwr_n_i(b_sbb_scwr_n[index]),\
      .b_sbb_scwr_p_o(b_sbb_scwr_p[index+1]),\
      .b_sbb_scwr_n_o(b_sbb_scwr_n[index+1]),\
      .b_sbb_scrd_p_o(b_sbb_scrd_p[index]),\
      .b_sbb_scrd_n_o(b_sbb_scrd_n[index]),\
      .b_sbb_scrd_p_i(b_sbb_scrd_p[index+1]),\
      .b_sbb_scrd_n_i(b_sbb_scrd_n[index+1]),\
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p[index]),\
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n[index]),\
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p[index+1]),\
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n[index+1]),\
      .b_pm_sc_rst_i(b_pm_sc_rst[index]),\
      .b_pm_sc_rst_o(b_pm_sc_rst[index+1]),\
      .b_pm_sc_clk_i(b_pm_sc_clk[index]),\
      .b_pm_sc_clk_o(b_pm_sc_clk[index+1]),\
      .b_pm_sc_ctr_i(b_pm_sc_ctr[index]),\
      .b_pm_sc_ctr_o(b_pm_sc_ctr[index+1]),\
      .b_pm_sc_data_from_lec_side_i(b_pm_sc_data_from_lec_side[index+1]),\
      .b_pm_sc_data_from_lec_side_o(b_pm_sc_data_from_lec_side[index]),\
      .b_pm_sc_data_from_rec_side_i(b_pm_sc_data_from_rec_side[index]),\
      .b_pm_sc_data_from_rec_side_o(b_pm_sc_data_from_rec_side[index+1]),\
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon),\
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon)\
    );

  `RSU_MOD(`RSU_MOD_NAME,0)
  `ifdef RSU12
    `RSU_MOD(`RSU_MOD_NAME,1)
    `RSU_MOD(`RSU_MOD_NAME,2)
    `RSU_MOD(`RSU_MOD_NAME,3)
    `RSU_MOD(`RSU_MOD_NAME,4)
    `RSU_MOD(`RSU_MOD_NAME,5)
    `RSU_MOD(`RSU_MOD_NAME,6)
    `RSU_MOD(`RSU_MOD_NAME,7)
    `RSU_MOD(`RSU_MOD_NAME,8)
    `RSU_MOD(`RSU_MOD_NAME,9)
    `RSU_MOD(`RSU_MOD_NAME,10)
    `RSU_MOD(`RSU_MOD_NAME,11)
  `endif

  `REC_MOD_NAME rec_inst (
      // top mosaix
      .t_sbb_addr_p_i(t_sbb_addr_p[`NR_RSU]),
      .t_sbb_addr_n_i(t_sbb_addr_n[`NR_RSU]),
      .t_sbb_clk_p_i(t_sbb_clk_p[`NR_RSU]),
      .t_sbb_clk_n_i(t_sbb_clk_n[`NR_RSU]),
      .t_sbb_rst_bar_p_i(t_sbb_rst_bar_p[`NR_RSU]),
      .t_sbb_rst_bar_n_i(t_sbb_rst_bar_n[`NR_RSU]),
      .t_sbb_sync_p_i(t_sbb_sync_p[`NR_RSU]),
      .t_sbb_sync_n_i(t_sbb_sync_n[`NR_RSU]),
      .t_sbb_scwr_p_i(t_sbb_scwr_p[`NR_RSU]),
      .t_sbb_scwr_n_i(t_sbb_scwr_n[`NR_RSU]),
      .t_sbb_scrd_p_o(t_sbb_scrd_p[`NR_RSU]),
      .t_sbb_scrd_n_o(t_sbb_scrd_n[`NR_RSU]),
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p[`NR_RSU]),
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n[`NR_RSU]),
      .t_pm_sc_rst_i(t_pm_sc_rst[`NR_RSU]),
      .t_pm_sc_clk_i(t_pm_sc_clk[`NR_RSU]),
      .t_pm_sc_ctr_i(t_pm_sc_ctr[`NR_RSU]),
      .t_pm_sc_data_from_lec_side_i(t_pm_sc_data_from_lec_side[`NR_RSU]),
      .t_pm_sc_data_from_rec_side_o(t_pm_sc_data_from_rec_side[`NR_RSU]),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon),

      .b_sbb_addr_p_i(b_sbb_addr_p[`NR_RSU]),
      .b_sbb_addr_n_i(b_sbb_addr_n[`NR_RSU]),
      .b_sbb_clk_p_i(b_sbb_clk_p[`NR_RSU]),
      .b_sbb_clk_n_i(b_sbb_clk_n[`NR_RSU]),
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_p[`NR_RSU]),
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_n[`NR_RSU]),
      .b_sbb_sync_p_i(b_sbb_sync_p[`NR_RSU]),
      .b_sbb_sync_n_i(b_sbb_sync_n[`NR_RSU]),
      .b_sbb_scwr_p_i(b_sbb_scwr_p[`NR_RSU]),
      .b_sbb_scwr_n_i(b_sbb_scwr_n[`NR_RSU]),
      .b_sbb_scrd_p_o(b_sbb_scrd_p[`NR_RSU]),
      .b_sbb_scrd_n_o(b_sbb_scrd_n[`NR_RSU]),
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p[`NR_RSU]),
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n[`NR_RSU]),
      .b_pm_sc_rst_i(b_pm_sc_rst[`NR_RSU]),
      .b_pm_sc_clk_i(b_pm_sc_clk[`NR_RSU]),
      .b_pm_sc_ctr_i(b_pm_sc_ctr[`NR_RSU]),
      .b_pm_sc_data_from_lec_side_i(b_pm_sc_data_from_lec_side[`NR_RSU]),
      .b_pm_sc_data_from_rec_side_o(b_pm_sc_data_from_rec_side[`NR_RSU]),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon)
  );

endmodule
