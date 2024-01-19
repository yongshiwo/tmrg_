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

// check 'mosaix/rtl/defines' for defines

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
  wire [`NR_RSU:0] t_sbb_clk_p;
  wire [`NR_RSU:0] t_sbb_clk_n;
  wire [`NR_RSU:0][71:0] t_sbb_tx_data_p;
  wire [`NR_RSU:0][71:0] t_sbb_tx_data_n;
  wire [`NR_RSU:0][4:0] t_sbb_addr;
  wire [`NR_RSU:0] t_sc_clk;
  wire [`NR_RSU:0] t_sc_rst;
  wire [`NR_RSU:0] t_sc_sync;
  wire [`NR_RSU:0] t_sc_wr;
  wire [`NR_RSU:0] t_sc_rd;
  wire [`NR_RSU:0] t_srv_sr_rst;
  wire [`NR_RSU:0] t_srv_sr_clk;
  wire [`NR_RSU:0] t_srv_sr_sel;
  wire [`NR_RSU:0][1:0] t_srv_sr_ctr;
  wire [`NR_RSU:0] t_srv_sr_data_from_lec;
  wire [`NR_RSU:0] t_srv_sr_data_from_rec;
  wire t_ubias_mon_volt_mon;
  wire t_ubias_mon_curr_mon;

  wire [`NR_RSU:0] b_sbb_clk_p;
  wire [`NR_RSU:0] b_sbb_clk_n;
  wire [`NR_RSU:0][71:0] b_sbb_tx_data_p;
  wire [`NR_RSU:0][71:0] b_sbb_tx_data_n;
  wire [`NR_RSU:0][4:0] b_sbb_addr;
  wire [`NR_RSU:0] b_sc_clk;
  wire [`NR_RSU:0] b_sc_rst;
  wire [`NR_RSU:0] b_sc_sync;
  wire [`NR_RSU:0] b_sc_wr;
  wire [`NR_RSU:0] b_sc_rd;
  wire [`NR_RSU:0] b_srv_sr_rst;
  wire [`NR_RSU:0] b_srv_sr_clk;
  wire [`NR_RSU:0] b_srv_sr_sel;
  wire [`NR_RSU:0][1:0] b_srv_sr_ctr;
  wire [`NR_RSU:0] b_srv_sr_data_from_lec;
  wire [`NR_RSU:0] b_srv_sr_data_from_rec;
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

      .t_sbb_clk_p_o(t_sbb_clk_p[0]),
      .t_sbb_clk_n_o(t_sbb_clk_n[0]),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p[0]),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n[0]),
      .t_sbb_addr_o(t_sbb_addr[0]),
      .t_sc_clk_o(t_sc_clk[0]),
      .t_sc_rst_o(t_sc_rst[0]),
      .t_sc_sync_o(t_sc_sync[0]),
      .t_sc_wr_o(t_sc_wr[0]),
      .t_sc_rd_i(t_sc_rd[0]),
      .t_srv_sr_rst_o(t_srv_sr_rst[0]),
      .t_srv_sr_clk_o(t_srv_sr_clk[0]),
      .t_srv_sr_sel_o(t_srv_sr_sel[0]),
      .t_srv_sr_ctr_o(t_srv_sr_ctr[0]),
      .t_srv_sr_data_from_lec_o(t_srv_sr_data_from_lec[0]),
      .t_srv_sr_data_from_rec_i(t_srv_sr_data_from_rec[0]),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon),

      .b_sbb_clk_p_o(b_sbb_clk_p[0]),
      .b_sbb_clk_n_o(b_sbb_clk_n[0]),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p[0]),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n[0]),
      .b_sbb_addr_o(b_sbb_addr[0]),
      .b_sc_clk_o(b_sc_clk[0]),
      .b_sc_rst_o(b_sc_rst[0]),
      .b_sc_sync_o(b_sc_sync[0]),
      .b_sc_wr_o(b_sc_wr[0]),
      .b_sc_rd_i(b_sc_rd[0]),
      .b_srv_sr_rst_o(b_srv_sr_rst[0]),
      .b_srv_sr_clk_o(b_srv_sr_clk[0]),
      .b_srv_sr_sel_o(b_srv_sr_sel[0]),
      .b_srv_sr_ctr_o(b_srv_sr_ctr[0]),
      .b_srv_sr_data_from_lec_o(b_srv_sr_data_from_lec[0]),
      .b_srv_sr_data_from_rec_i(b_srv_sr_data_from_rec[0]),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon)

  );

  `define RSU_MOD(mod_name, index) \
      mod_name rsu_inst_``index (\
      .t_sbb_clk_p_i(t_sbb_clk_p[index]),\
      .t_sbb_clk_n_i(t_sbb_clk_n[index]),\
      .t_sbb_clk_p_o(t_sbb_clk_p[index+1]),\
      .t_sbb_clk_n_o(t_sbb_clk_n[index+1]),\
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p[index]),\
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n[index]),\
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p[index+1]),\
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n[index+1]),\
      .t_sbb_addr_i(t_sbb_addr[index]),\
      .t_sbb_addr_o(t_sbb_addr[index+1]),\
      .t_sc_clk_i(t_sc_clk[index]),\
      .t_sc_clk_o(t_sc_clk[index+1]),\
      .t_sc_rst_i(t_sc_rst[index]),\
      .t_sc_rst_o(t_sc_rst[index+1]),\
      .t_sc_sync_i(t_sc_sync[index]),\
      .t_sc_sync_o(t_sc_sync[index+1]),\
      .t_sc_wr_i(t_sc_wr[index]),\
      .t_sc_wr_o(t_sc_wr[index+1]),\
      .t_sc_rd_o(t_sc_rd[index]),\
      .t_sc_rd_i(t_sc_rd[index+1]),\
      .t_srv_sr_rst_i(t_srv_sr_rst[index]),\
      .t_srv_sr_rst_o(t_srv_sr_rst[index+1]),\
      .t_srv_sr_clk_i(t_srv_sr_clk[index]),\
      .t_srv_sr_clk_o(t_srv_sr_clk[index+1]),\
      .t_srv_sr_sel_i(t_srv_sr_sel[index]),\
      .t_srv_sr_sel_o(t_srv_sr_sel[index+1]),\
      .t_srv_sr_ctr_i(t_srv_sr_ctr[index]),\
      .t_srv_sr_ctr_o(t_srv_sr_ctr[index+1]),\
      .t_srv_sr_data_from_lec_i(t_srv_sr_data_from_lec[index+1]),\
      .t_srv_sr_data_from_lec_o(t_srv_sr_data_from_lec[index]),\
      .t_srv_sr_data_from_rec_i(t_srv_sr_data_from_rec[index]),\
      .t_srv_sr_data_from_rec_o(t_srv_sr_data_from_rec[index+1]),\
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),\
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon),\
      .b_sbb_clk_p_i(b_sbb_clk_p[index]),\
      .b_sbb_clk_n_i(b_sbb_clk_n[index]),\
      .b_sbb_clk_p_o(b_sbb_clk_p[index+1]),\
      .b_sbb_clk_n_o(b_sbb_clk_n[index+1]),\
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p[index]),\
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n[index]),\
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p[index+1]),\
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n[index+1]),\
      .b_sbb_addr_i(b_sbb_addr[index]),\
      .b_sbb_addr_o(b_sbb_addr[index+1]),\
      .b_sc_clk_i(b_sc_clk[index]),\
      .b_sc_clk_o(b_sc_clk[index+1]),\
      .b_sc_rst_i(b_sc_rst[index]),\
      .b_sc_rst_o(b_sc_rst[index+1]),\
      .b_sc_sync_i(b_sc_sync[index]),\
      .b_sc_sync_o(b_sc_sync[index+1]),\
      .b_sc_wr_i(b_sc_wr[index]),\
      .b_sc_wr_o(b_sc_wr[index+1]),\
      .b_sc_rd_o(b_sc_rd[index]),\
      .b_sc_rd_i(b_sc_rd[index+1]),\
      .b_srv_sr_rst_i(b_srv_sr_rst[index]),\
      .b_srv_sr_rst_o(b_srv_sr_rst[index+1]),\
      .b_srv_sr_clk_i(b_srv_sr_clk[index]),\
      .b_srv_sr_clk_o(b_srv_sr_clk[index+1]),\
      .b_srv_sr_sel_i(b_srv_sr_sel[index]),\
      .b_srv_sr_sel_o(b_srv_sr_sel[index+1]),\
      .b_srv_sr_ctr_i(b_srv_sr_ctr[index]),\
      .b_srv_sr_ctr_o(b_srv_sr_ctr[index+1]),\
      .b_srv_sr_data_from_lec_i(b_srv_sr_data_from_lec[index+1]),\
      .b_srv_sr_data_from_lec_o(b_srv_sr_data_from_lec[index]),\
      .b_srv_sr_data_from_rec_i(b_srv_sr_data_from_rec[index]),\
      .b_srv_sr_data_from_rec_o(b_srv_sr_data_from_rec[index+1]),\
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
    .t_sbb_clk_p_i(t_sbb_clk_p[`NR_RSU]),
    .t_sbb_clk_n_i(t_sbb_clk_n[`NR_RSU]),
    .t_sbb_tx_data_p_o(t_sbb_tx_data_p[`NR_RSU]),
    .t_sbb_tx_data_n_o(t_sbb_tx_data_n[`NR_RSU]),
    .t_sbb_addr_i(t_sbb_addr[`NR_RSU]),
    .t_sc_clk_i(t_sc_clk[`NR_RSU]),
    .t_sc_rst_i(t_sc_rst[`NR_RSU]),
    .t_sc_sync_i(t_sc_sync[`NR_RSU]),
    .t_sc_wr_i(t_sc_wr[`NR_RSU]),
    .t_sc_rd_o(t_sc_rd[`NR_RSU]),
    .t_srv_sr_rst_i(t_srv_sr_rst[`NR_RSU]),
    .t_srv_sr_clk_i(t_srv_sr_clk[`NR_RSU]),
    .t_srv_sr_sel_i(t_srv_sr_sel[`NR_RSU]),
    .t_srv_sr_ctr_i(t_srv_sr_ctr[`NR_RSU]),
    .t_srv_sr_data_from_lec_i(t_srv_sr_data_from_lec[`NR_RSU]),
    .t_srv_sr_data_from_rec_o(t_srv_sr_data_from_rec[`NR_RSU]),
    .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),
    .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon),

    .b_sbb_clk_p_i(t_sbb_clk_p[`NR_RSU]),
    .b_sbb_clk_n_i(t_sbb_clk_n[`NR_RSU]),
    .b_sbb_tx_data_p_o(t_sbb_tx_data_p[`NR_RSU]),
    .b_sbb_tx_data_n_o(t_sbb_tx_data_n[`NR_RSU]),
    .b_sbb_addr_i(t_sbb_addr[`NR_RSU]),
    .b_sc_clk_i(t_sc_clk[`NR_RSU]),
    .b_sc_rst_i(t_sc_rst[`NR_RSU]),
    .b_sc_sync_i(t_sc_sync[`NR_RSU]),
    .b_sc_wr_i(t_sc_wr[`NR_RSU]),
    .b_sc_rd_o(t_sc_rd[`NR_RSU]),
    .b_srv_sr_rst_i(t_srv_sr_rst[`NR_RSU]),
    .b_srv_sr_clk_i(t_srv_sr_clk[`NR_RSU]),
    .b_srv_sr_sel_i(t_srv_sr_sel[`NR_RSU]),
    .b_srv_sr_ctr_i(t_srv_sr_ctr[`NR_RSU]),
    .b_srv_sr_data_from_lec_i(t_srv_sr_data_from_lec[`NR_RSU]),
    .b_srv_sr_data_from_rec_o(t_srv_sr_data_from_rec[`NR_RSU]),
    .b_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon),
    .b_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon)
  );

endmodule
