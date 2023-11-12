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
  wire [3:0] t_sbb_addr_p[`NR_RSU+1];
  wire [3:0] t_sbb_addr_n[`NR_RSU+1];
  wire [`NR_RSU:0] t_sbb_clk_p;
  wire [`NR_RSU:0] t_sbb_clk_n;
  wire [`NR_RSU:0] t_sbb_rst_bar_p;
  wire [`NR_RSU:0] t_sbb_rst_bar_n;
  wire [`NR_RSU:0] t_sbb_sync_p;
  wire [`NR_RSU:0] t_sbb_sync_n;
  wire [`NR_RSU:0] t_sbb_scclk_p;
  wire [`NR_RSU:0] t_sbb_scclk_n;
  wire [`NR_RSU:0] t_sbb_scwr_p;
  wire [`NR_RSU:0] t_sbb_scwr_n;
  wire [`NR_RSU:0] t_sbb_scrd_p;
  wire [`NR_RSU:0] t_sbb_scrd_n;
  wire [71:0] t_sbb_tx_data_p[`NR_RSU+1];
  wire [71:0] t_sbb_tx_data_n[`NR_RSU+1];
  wire [`NR_RSU:0] t_sbb_pmclk_p;
  wire [`NR_RSU:0] t_sbb_pmclk_n;
  wire [`NR_RSU:0] t_sbb_pmrstb_p;
  wire [`NR_RSU:0] t_sbb_pmrstb_n;
  wire [`NR_RSU:0] t_sbb_pmwr_p;
  wire [`NR_RSU:0] t_sbb_pmwr_n;
  wire [`NR_RSU:0] t_sbb_pmrd_p;
  wire [`NR_RSU:0] t_sbb_pmrd_n;

  wire [3:0] b_sbb_addr_p[`NR_RSU+1];
  wire [3:0] b_sbb_addr_n[`NR_RSU+1];
  wire [`NR_RSU:0] b_sbb_clk_p;
  wire [`NR_RSU:0] b_sbb_clk_n;
  wire [`NR_RSU:0] b_sbb_rst_bar_p;
  wire [`NR_RSU:0] b_sbb_rst_bar_n;
  wire [`NR_RSU:0] b_sbb_sync_p;
  wire [`NR_RSU:0] b_sbb_sync_n;
  wire [`NR_RSU:0] b_sbb_scclk_p;
  wire [`NR_RSU:0] b_sbb_scclk_n;
  wire [`NR_RSU:0] b_sbb_scwr_p;
  wire [`NR_RSU:0] b_sbb_scwr_n;
  wire [`NR_RSU:0] b_sbb_scrd_p;
  wire [`NR_RSU:0] b_sbb_scrd_n;
  wire [71:0] b_sbb_tx_data_p[`NR_RSU+1];
  wire [71:0] b_sbb_tx_data_n[`NR_RSU+1];
  wire [`NR_RSU:0] b_sbb_pmclk_p;
  wire [`NR_RSU:0] b_sbb_pmclk_n;
  wire [`NR_RSU:0] b_sbb_pmrstb_p;
  wire [`NR_RSU:0] b_sbb_pmrstb_n;
  wire [`NR_RSU:0] b_sbb_pmwr_p;
  wire [`NR_RSU:0] b_sbb_pmwr_n;
  wire [`NR_RSU:0] b_sbb_pmrd_p;
  wire [`NR_RSU:0] b_sbb_pmrd_n;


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
      .t_sbb_scclk_p_o(t_sbb_scclk_p[0]),
      .t_sbb_scclk_n_o(t_sbb_scclk_n[0]),
      .t_sbb_scwr_p_o(t_sbb_scwr_p[0]),
      .t_sbb_scwr_n_o(t_sbb_scwr_n[0]),
      .t_sbb_scrd_p_i(t_sbb_scrd_p[0]),
      .t_sbb_scrd_n_i(t_sbb_scrd_n[0]),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p[0]),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n[0]),
      .t_sbb_pmclk_p_o(t_sbb_pmclk_p[0]),
      .t_sbb_pmclk_n_o(t_sbb_pmclk_n[0]),
      .t_sbb_pmrstb_p_o(t_sbb_pmrstb_p[0]),
      .t_sbb_pmrstb_n_o(t_sbb_pmrstb_n[0]),
      .t_sbb_pmwr_p_o(t_sbb_pmwr_p[0]),
      .t_sbb_pmwr_n_o(t_sbb_pmwr_n[0]),
      .t_sbb_pmrd_p_i(t_sbb_pmrd_p[0]),
      .t_sbb_pmrd_n_i(t_sbb_pmrd_n[0]),

      // bottom mosaix
      .b_sbb_addr_p_o(b_sbb_addr_p[0]),
      .b_sbb_addr_n_o(b_sbb_addr_n[0]),
      .b_sbb_clk_p_o(b_sbb_clk_p[0]),
      .b_sbb_clk_n_o(b_sbb_clk_n[0]),
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_p[0]),
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_n[0]),
      .b_sbb_sync_p_o(b_sbb_sync_p[0]),
      .b_sbb_sync_n_o(b_sbb_sync_n[0]),
      .b_sbb_scclk_p_o(b_sbb_scclk_p[0]),
      .b_sbb_scclk_n_o(b_sbb_scclk_n[0]),
      .b_sbb_scwr_p_o(b_sbb_scwr_p[0]),
      .b_sbb_scwr_n_o(b_sbb_scwr_n[0]),
      .b_sbb_scrd_p_i(b_sbb_scrd_p[0]),
      .b_sbb_scrd_n_i(b_sbb_scrd_n[0]),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p[0]),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n[0]),
      .b_sbb_pmclk_p_o(b_sbb_pmclk_p[0]),
      .b_sbb_pmclk_n_o(b_sbb_pmclk_n[0]),
      .b_sbb_pmrstb_p_o(b_sbb_pmrstb_p[0]),
      .b_sbb_pmrstb_n_o(b_sbb_pmrstb_n[0]),
      .b_sbb_pmwr_p_o(b_sbb_pmwr_p[0]),
      .b_sbb_pmwr_n_o(b_sbb_pmwr_n[0]),
      .b_sbb_pmrd_p_i(b_sbb_pmrd_p[0]),
      .b_sbb_pmrd_n_i(b_sbb_pmrd_n[0])
  );

  `define RSU(mod_name, index) \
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
      .t_sbb_scclk_p_i(t_sbb_scclk_p[index]),\
      .t_sbb_scclk_n_i(t_sbb_scclk_n[index]),\
      .t_sbb_scclk_p_o(t_sbb_scclk_p[index+1]),\
      .t_sbb_scclk_n_o(t_sbb_scclk_n[index+1]),\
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
      .t_sbb_pmclk_p_i(t_sbb_pmclk_p[index]),\
      .t_sbb_pmclk_n_i(t_sbb_pmclk_n[index]),\
      .t_sbb_pmclk_p_o(t_sbb_pmclk_p[index+1]),\
      .t_sbb_pmclk_n_o(t_sbb_pmclk_n[index+1]),\
      .t_sbb_pmrstb_p_i(t_sbb_pmrstb_p[index]),\
      .t_sbb_pmrstb_n_i(t_sbb_pmrstb_n[index]),\
      .t_sbb_pmrstb_p_o(t_sbb_pmrstb_p[index+1]),\
      .t_sbb_pmrstb_n_o(t_sbb_pmrstb_n[index+1]),\
      .t_sbb_pmwr_p_i(t_sbb_pmwr_p[index]),\
      .t_sbb_pmwr_n_i(t_sbb_pmwr_n[index]),\
      .t_sbb_pmwr_p_o(t_sbb_pmwr_p[index+1]),\
      .t_sbb_pmwr_n_o(t_sbb_pmwr_n[index+1]),\
      .t_sbb_pmrd_p_o(t_sbb_pmrd_p[index]),\
      .t_sbb_pmrd_n_o(t_sbb_pmrd_n[index]),\
      .t_sbb_pmrd_p_i(t_sbb_pmrd_p[index+1]),\
      .t_sbb_pmrd_n_i(t_sbb_pmrd_n[index+1]),\
      .b_sbb_addr_p_i(b_sbb_addr_p[0]),\
      .b_sbb_addr_n_i(b_sbb_addr_n[0]),\
      .b_sbb_addr_p_o(b_sbb_addr_p[0+1]),\
      .b_sbb_addr_n_o(b_sbb_addr_n[0+1]),\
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
      .b_sbb_scclk_p_i(b_sbb_scclk_p[index]),\
      .b_sbb_scclk_n_i(b_sbb_scclk_n[index]),\
      .b_sbb_scclk_p_o(b_sbb_scclk_p[index+1]),\
      .b_sbb_scclk_n_o(b_sbb_scclk_n[index+1]),\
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
      .b_sbb_pmclk_p_i(b_sbb_pmclk_p[index]),\
      .b_sbb_pmclk_n_i(b_sbb_pmclk_n[index]),\
      .b_sbb_pmclk_p_o(b_sbb_pmclk_p[index+1]),\
      .b_sbb_pmclk_n_o(b_sbb_pmclk_n[index+1]),\
      .b_sbb_pmrstb_p_i(b_sbb_pmrstb_p[index]),\
      .b_sbb_pmrstb_n_i(b_sbb_pmrstb_n[index]),\
      .b_sbb_pmrstb_p_o(b_sbb_pmrstb_p[index+1]),\
      .b_sbb_pmrstb_n_o(b_sbb_pmrstb_n[index+1]),\
      .b_sbb_pmwr_p_i(b_sbb_pmwr_p[index]),\
      .b_sbb_pmwr_n_i(b_sbb_pmwr_n[index]),\
      .b_sbb_pmwr_p_o(b_sbb_pmwr_p[index+1]),\
      .b_sbb_pmwr_n_o(b_sbb_pmwr_n[index+1]),\
      .b_sbb_pmrd_p_o(b_sbb_pmrd_p[index]),\
      .b_sbb_pmrd_n_o(b_sbb_pmrd_n[index]),\
      .b_sbb_pmrd_p_i(b_sbb_pmrd_p[index+1]),\
      .b_sbb_pmrd_n_i(b_sbb_pmrd_n[index+1])\
    );

  `RSU(`RSU_MOD_NAME,0)
  `ifdef RSU12
    `RSU(`RSU_MOD_NAME,1)
    `RSU(`RSU_MOD_NAME,2)
    `RSU(`RSU_MOD_NAME,3)
    `RSU(`RSU_MOD_NAME,4)
    `RSU(`RSU_MOD_NAME,5)
    `RSU(`RSU_MOD_NAME,6)
    `RSU(`RSU_MOD_NAME,7)
    `RSU(`RSU_MOD_NAME,8)
    `RSU(`RSU_MOD_NAME,9)
    `RSU(`RSU_MOD_NAME,10)
    `RSU(`RSU_MOD_NAME,11)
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
      .t_sbb_scclk_p_i(t_sbb_scclk_p[`NR_RSU]),
      .t_sbb_scclk_n_i(t_sbb_scclk_n[`NR_RSU]),
      .t_sbb_scwr_p_i(t_sbb_scwr_p[`NR_RSU]),
      .t_sbb_scwr_n_i(t_sbb_scwr_n[`NR_RSU]),
      .t_sbb_scrd_p_o(t_sbb_scrd_p[`NR_RSU]),
      .t_sbb_scrd_n_o(t_sbb_scrd_n[`NR_RSU]),
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p[`NR_RSU]),
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n[`NR_RSU]),
      .t_sbb_pmclk_p_i(t_sbb_pmclk_p[`NR_RSU]),
      .t_sbb_pmclk_n_i(t_sbb_pmclk_n[`NR_RSU]),
      .t_sbb_pmrstb_p_i(t_sbb_pmrstb_p[`NR_RSU]),
      .t_sbb_pmrstb_n_i(t_sbb_pmrstb_n[`NR_RSU]),
      .t_sbb_pmwr_p_i(t_sbb_pmwr_p[`NR_RSU]),
      .t_sbb_pmwr_n_i(t_sbb_pmwr_n[`NR_RSU]),
      .t_sbb_pmrd_p_o(t_sbb_pmrd_p[`NR_RSU]),
      .t_sbb_pmrd_n_o(t_sbb_pmrd_n[`NR_RSU]),

      // bottom mosaix
      .b_sbb_addr_p_i(b_sbb_addr_p[`NR_RSU]),
      .b_sbb_addr_n_i(b_sbb_addr_n[`NR_RSU]),
      .b_sbb_clk_p_i(b_sbb_clk_p[`NR_RSU]),
      .b_sbb_clk_n_i(b_sbb_clk_n[`NR_RSU]),
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_p[`NR_RSU]),
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_n[`NR_RSU]),
      .b_sbb_sync_p_i(b_sbb_sync_p[`NR_RSU]),
      .b_sbb_sync_n_i(b_sbb_sync_n[`NR_RSU]),
      .b_sbb_scclk_p_i(b_sbb_scclk_p[`NR_RSU]),
      .b_sbb_scclk_n_i(b_sbb_scclk_n[`NR_RSU]),
      .b_sbb_scwr_p_i(b_sbb_scwr_p[`NR_RSU]),
      .b_sbb_scwr_n_i(b_sbb_scwr_n[`NR_RSU]),
      .b_sbb_scrd_p_o(b_sbb_scrd_p[`NR_RSU]),
      .b_sbb_scrd_n_o(b_sbb_scrd_n[`NR_RSU]),
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p[`NR_RSU]),
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n[`NR_RSU]),
      .b_sbb_pmclk_p_i(b_sbb_pmclk_p[`NR_RSU]),
      .b_sbb_pmclk_n_i(b_sbb_pmclk_n[`NR_RSU]),
      .b_sbb_pmrstb_p_i(b_sbb_pmrstb_p[`NR_RSU]),
      .b_sbb_pmrstb_n_i(b_sbb_pmrstb_n[`NR_RSU]),
      .b_sbb_pmwr_p_i(b_sbb_pmwr_p[`NR_RSU]),
      .b_sbb_pmwr_n_i(b_sbb_pmwr_n[`NR_RSU]),
      .b_sbb_pmrd_p_o(b_sbb_pmrd_p[`NR_RSU]),
      .b_sbb_pmrd_n_o(b_sbb_pmrd_n[`NR_RSU])
  );

endmodule
