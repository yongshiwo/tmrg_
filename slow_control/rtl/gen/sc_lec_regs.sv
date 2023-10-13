
//This is a generated file
module sc_lec_regs (

  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux0,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux1,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux2,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux3,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux4,
  output logic [2:0] cfg_rw_data_router_5_cfg__mux5,
  output logic cfg_rw_timeout_wdg_cfg__watchdog_en,
  output logic cfg_rw_timeout_wdg_cfg__timeout_en,
  output logic [4:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt,
  output logic [7:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg,
  output logic cfg_rw_hsch1_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch1_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch1_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch1_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch1_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch1_uplink_pattern_hi_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch1_uplink_pattern_lo_cfg__constant_test_pattern,
  output logic cfg_rw_hsch1_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch1_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch1_gwt_cfg__gwt_startup_enable,
  input  logic cfg_ro_hsch1_gwt_lock_status__lock_gwt,
  output logic cfg_rw_hsch2_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch2_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch2_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch2_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch2_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch2_uplink_pattern_hi_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch2_uplink_pattern_lo_cfg__constant_test_pattern,
  output logic cfg_rw_hsch2_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch2_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch2_gwt_cfg__gwt_startup_enable,
  input  logic cfg_ro_hsch2_gwt_lock_status__lock_gwt,
  output logic cfg_rw_hsch3_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch3_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch3_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch3_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch3_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch3_uplink_pattern_hi_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch3_uplink_pattern_lo_cfg__constant_test_pattern,
  output logic cfg_rw_hsch3_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch3_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch3_gwt_cfg__gwt_startup_enable,
  input  logic cfg_ro_hsch3_gwt_lock_status__lock_gwt,
  output logic cfg_rw_hsch4_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch4_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch4_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch4_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch4_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch4_uplink_pattern_hi_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch4_uplink_pattern_lo_cfg__constant_test_pattern,
  output logic cfg_rw_hsch4_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch4_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch4_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch4_gwt_cfg__gwt_startup_enable,
  input  logic cfg_ro_hsch4_gwt_lock_status__lock_gwt,
  output logic cfg_rw_hsch5_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch5_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch5_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch5_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch5_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch5_uplink_pattern_hi_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch5_uplink_pattern_lo_cfg__constant_test_pattern,
  output logic cfg_rw_hsch5_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch5_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch5_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch5_gwt_cfg__gwt_startup_enable,
  input  logic cfg_ro_hsch5_gwt_lock_status__lock_gwt,
  output logic cfg_rw_hsch6_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch6_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch6_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch6_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch6_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch6_uplink_pattern_hi_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch6_uplink_pattern_lo_cfg__constant_test_pattern,
  output logic cfg_rw_hsch6_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch6_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch6_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch6_gwt_cfg__gwt_startup_enable,
  input  logic cfg_ro_hsch6_gwt_lock_status__lock_gwt,

  input  logic clk,
  input  logic rst,
  input  logic wen_i,
  input  logic [6:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: data_router_4_0_cfg address:7'h0
  logic reg_data_router_4_0_cfg_wen;
  logic [14:0] reg_data_router_4_0_cfg_q;
  logic [14:0] reg_data_router_4_0_cfg_rst;

  assign reg_data_router_4_0_cfg_wen = wen_i & (adr_i == 7'h0);

  assign reg_data_router_4_0_cfg_rst[2:0] = 3'h0;
  assign reg_data_router_4_0_cfg_rst[5:3] = 3'h1;
  assign reg_data_router_4_0_cfg_rst[8:6] = 3'h2;
  assign reg_data_router_4_0_cfg_rst[11:9] = 3'h3;
  assign reg_data_router_4_0_cfg_rst[14:12] = 3'h4;

  assign cfg_rw_data_router_4_0_cfg__mux0 = reg_data_router_4_0_cfg_q[2:0];
  assign cfg_rw_data_router_4_0_cfg__mux1 = reg_data_router_4_0_cfg_q[5:3];
  assign cfg_rw_data_router_4_0_cfg__mux2 = reg_data_router_4_0_cfg_q[8:6];
  assign cfg_rw_data_router_4_0_cfg__mux3 = reg_data_router_4_0_cfg_q[11:9];
  assign cfg_rw_data_router_4_0_cfg__mux4 = reg_data_router_4_0_cfg_q[14:12];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_data_router_4_0_cfg_q <= reg_data_router_4_0_cfg_rst;
    end else begin
      reg_data_router_4_0_cfg_q <= reg_data_router_4_0_cfg_wen ? dat_i[14:0] : reg_data_router_4_0_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: data_router_5_cfg address:7'h1
  logic reg_data_router_5_cfg_wen;
  logic [2:0] reg_data_router_5_cfg_q;
  logic [2:0] reg_data_router_5_cfg_rst;

  assign reg_data_router_5_cfg_wen = wen_i & (adr_i == 7'h1);

  assign reg_data_router_5_cfg_rst[2:0] = 3'h5;

  assign cfg_rw_data_router_5_cfg__mux5 = reg_data_router_5_cfg_q[2:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_data_router_5_cfg_q <= reg_data_router_5_cfg_rst;
    end else begin
      reg_data_router_5_cfg_q <= reg_data_router_5_cfg_wen ? dat_i[2:0] : reg_data_router_5_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: timeout_wdg_cfg address:7'h2
  logic reg_timeout_wdg_cfg_wen;
  logic [14:0] reg_timeout_wdg_cfg_q;
  logic [14:0] reg_timeout_wdg_cfg_rst;

  assign reg_timeout_wdg_cfg_wen = wen_i & (adr_i == 7'h2);

  assign reg_timeout_wdg_cfg_rst[0:0] = 1'h1;
  assign reg_timeout_wdg_cfg_rst[1:1] = 1'h1;
  assign reg_timeout_wdg_cfg_rst[6:2] = 5'h1e;
  assign reg_timeout_wdg_cfg_rst[14:7] = 8'hfe;

  assign cfg_rw_timeout_wdg_cfg__watchdog_en = reg_timeout_wdg_cfg_q[0:0];
  assign cfg_rw_timeout_wdg_cfg__timeout_en = reg_timeout_wdg_cfg_q[1:1];
  assign cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt = reg_timeout_wdg_cfg_q[6:2];
  assign cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg = reg_timeout_wdg_cfg_q[14:7];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_timeout_wdg_cfg_q <= reg_timeout_wdg_cfg_rst;
    end else begin
      reg_timeout_wdg_cfg_q <= reg_timeout_wdg_cfg_wen ? dat_i[14:0] : reg_timeout_wdg_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_cfg address:7'h3
  logic reg_hsch1_cfg_wen;
  logic [7:0] reg_hsch1_cfg_q;
  logic [7:0] reg_hsch1_cfg_rst;

  assign reg_hsch1_cfg_wen = wen_i & (adr_i == 7'h3);

  assign reg_hsch1_cfg_rst[0:0] = 1'h1;
  assign reg_hsch1_cfg_rst[1:1] = 1'h0;
  assign reg_hsch1_cfg_rst[2:2] = 1'h1;
  assign reg_hsch1_cfg_rst[3:3] = 1'h1;
  assign reg_hsch1_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_hsch1_cfg__uplink_scrambler_bypass = reg_hsch1_cfg_q[0:0];
  assign cfg_rw_hsch1_cfg__uplink_scrambler_rst = reg_hsch1_cfg_q[1:1];
  assign cfg_rw_hsch1_cfg__uplink_fec_bypass = reg_hsch1_cfg_q[2:2];
  assign cfg_rw_hsch1_cfg__uplink_interleaver_bypass = reg_hsch1_cfg_q[3:3];
  assign cfg_rw_hsch1_cfg__uplink_test_pattern = reg_hsch1_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_cfg_q <= reg_hsch1_cfg_rst;
    end else begin
      reg_hsch1_cfg_q <= reg_hsch1_cfg_wen ? dat_i[7:0] : reg_hsch1_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_uplink_pattern_hi_cfg address:7'h4
  logic reg_hsch1_uplink_pattern_hi_cfg_wen;
  logic [15:0] reg_hsch1_uplink_pattern_hi_cfg_q;
  logic [15:0] reg_hsch1_uplink_pattern_hi_cfg_rst;

  assign reg_hsch1_uplink_pattern_hi_cfg_wen = wen_i & (adr_i == 7'h4);

  assign reg_hsch1_uplink_pattern_hi_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_hsch1_uplink_pattern_hi_cfg__constant_test_pattern = reg_hsch1_uplink_pattern_hi_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_uplink_pattern_hi_cfg_q <= reg_hsch1_uplink_pattern_hi_cfg_rst;
    end else begin
      reg_hsch1_uplink_pattern_hi_cfg_q <= reg_hsch1_uplink_pattern_hi_cfg_wen ? dat_i[15:0] : reg_hsch1_uplink_pattern_hi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_uplink_pattern_lo_cfg address:7'h5
  logic reg_hsch1_uplink_pattern_lo_cfg_wen;
  logic [15:0] reg_hsch1_uplink_pattern_lo_cfg_q;
  logic [15:0] reg_hsch1_uplink_pattern_lo_cfg_rst;

  assign reg_hsch1_uplink_pattern_lo_cfg_wen = wen_i & (adr_i == 7'h5);

  assign reg_hsch1_uplink_pattern_lo_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_hsch1_uplink_pattern_lo_cfg__constant_test_pattern = reg_hsch1_uplink_pattern_lo_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_uplink_pattern_lo_cfg_q <= reg_hsch1_uplink_pattern_lo_cfg_rst;
    end else begin
      reg_hsch1_uplink_pattern_lo_cfg_q <= reg_hsch1_uplink_pattern_lo_cfg_wen ? dat_i[15:0] : reg_hsch1_uplink_pattern_lo_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_gwt_cfg address:7'h6
  logic reg_hsch1_gwt_cfg_wen;
  logic [9:0] reg_hsch1_gwt_cfg_q;
  logic [9:0] reg_hsch1_gwt_cfg_rst;

  assign reg_hsch1_gwt_cfg_wen = wen_i & (adr_i == 7'h6);

  assign reg_hsch1_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch1_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch1_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch1_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch1_gwt_cfg__gwt_psi_en = reg_hsch1_gwt_cfg_q[0:0];
  assign cfg_rw_hsch1_gwt_cfg__dll_lock_threshold = reg_hsch1_gwt_cfg_q[6:1];
  assign cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select = reg_hsch1_gwt_cfg_q[8:7];
  assign cfg_rw_hsch1_gwt_cfg__gwt_startup_enable = reg_hsch1_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_gwt_cfg_q <= reg_hsch1_gwt_cfg_rst;
    end else begin
      reg_hsch1_gwt_cfg_q <= reg_hsch1_gwt_cfg_wen ? dat_i[9:0] : reg_hsch1_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_cfg address:7'h8
  logic reg_hsch2_cfg_wen;
  logic [7:0] reg_hsch2_cfg_q;
  logic [7:0] reg_hsch2_cfg_rst;

  assign reg_hsch2_cfg_wen = wen_i & (adr_i == 7'h8);

  assign reg_hsch2_cfg_rst[0:0] = 1'h1;
  assign reg_hsch2_cfg_rst[1:1] = 1'h0;
  assign reg_hsch2_cfg_rst[2:2] = 1'h1;
  assign reg_hsch2_cfg_rst[3:3] = 1'h1;
  assign reg_hsch2_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_hsch2_cfg__uplink_scrambler_bypass = reg_hsch2_cfg_q[0:0];
  assign cfg_rw_hsch2_cfg__uplink_scrambler_rst = reg_hsch2_cfg_q[1:1];
  assign cfg_rw_hsch2_cfg__uplink_fec_bypass = reg_hsch2_cfg_q[2:2];
  assign cfg_rw_hsch2_cfg__uplink_interleaver_bypass = reg_hsch2_cfg_q[3:3];
  assign cfg_rw_hsch2_cfg__uplink_test_pattern = reg_hsch2_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_cfg_q <= reg_hsch2_cfg_rst;
    end else begin
      reg_hsch2_cfg_q <= reg_hsch2_cfg_wen ? dat_i[7:0] : reg_hsch2_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_uplink_pattern_hi_cfg address:7'h9
  logic reg_hsch2_uplink_pattern_hi_cfg_wen;
  logic [15:0] reg_hsch2_uplink_pattern_hi_cfg_q;
  logic [15:0] reg_hsch2_uplink_pattern_hi_cfg_rst;

  assign reg_hsch2_uplink_pattern_hi_cfg_wen = wen_i & (adr_i == 7'h9);

  assign reg_hsch2_uplink_pattern_hi_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_hsch2_uplink_pattern_hi_cfg__constant_test_pattern = reg_hsch2_uplink_pattern_hi_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_uplink_pattern_hi_cfg_q <= reg_hsch2_uplink_pattern_hi_cfg_rst;
    end else begin
      reg_hsch2_uplink_pattern_hi_cfg_q <= reg_hsch2_uplink_pattern_hi_cfg_wen ? dat_i[15:0] : reg_hsch2_uplink_pattern_hi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_uplink_pattern_lo_cfg address:7'ha
  logic reg_hsch2_uplink_pattern_lo_cfg_wen;
  logic [15:0] reg_hsch2_uplink_pattern_lo_cfg_q;
  logic [15:0] reg_hsch2_uplink_pattern_lo_cfg_rst;

  assign reg_hsch2_uplink_pattern_lo_cfg_wen = wen_i & (adr_i == 7'ha);

  assign reg_hsch2_uplink_pattern_lo_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_hsch2_uplink_pattern_lo_cfg__constant_test_pattern = reg_hsch2_uplink_pattern_lo_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_uplink_pattern_lo_cfg_q <= reg_hsch2_uplink_pattern_lo_cfg_rst;
    end else begin
      reg_hsch2_uplink_pattern_lo_cfg_q <= reg_hsch2_uplink_pattern_lo_cfg_wen ? dat_i[15:0] : reg_hsch2_uplink_pattern_lo_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_gwt_cfg address:7'hb
  logic reg_hsch2_gwt_cfg_wen;
  logic [9:0] reg_hsch2_gwt_cfg_q;
  logic [9:0] reg_hsch2_gwt_cfg_rst;

  assign reg_hsch2_gwt_cfg_wen = wen_i & (adr_i == 7'hb);

  assign reg_hsch2_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch2_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch2_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch2_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch2_gwt_cfg__gwt_psi_en = reg_hsch2_gwt_cfg_q[0:0];
  assign cfg_rw_hsch2_gwt_cfg__dll_lock_threshold = reg_hsch2_gwt_cfg_q[6:1];
  assign cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select = reg_hsch2_gwt_cfg_q[8:7];
  assign cfg_rw_hsch2_gwt_cfg__gwt_startup_enable = reg_hsch2_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_gwt_cfg_q <= reg_hsch2_gwt_cfg_rst;
    end else begin
      reg_hsch2_gwt_cfg_q <= reg_hsch2_gwt_cfg_wen ? dat_i[9:0] : reg_hsch2_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_cfg address:7'hd
  logic reg_hsch3_cfg_wen;
  logic [7:0] reg_hsch3_cfg_q;
  logic [7:0] reg_hsch3_cfg_rst;

  assign reg_hsch3_cfg_wen = wen_i & (adr_i == 7'hd);

  assign reg_hsch3_cfg_rst[0:0] = 1'h1;
  assign reg_hsch3_cfg_rst[1:1] = 1'h0;
  assign reg_hsch3_cfg_rst[2:2] = 1'h1;
  assign reg_hsch3_cfg_rst[3:3] = 1'h1;
  assign reg_hsch3_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_hsch3_cfg__uplink_scrambler_bypass = reg_hsch3_cfg_q[0:0];
  assign cfg_rw_hsch3_cfg__uplink_scrambler_rst = reg_hsch3_cfg_q[1:1];
  assign cfg_rw_hsch3_cfg__uplink_fec_bypass = reg_hsch3_cfg_q[2:2];
  assign cfg_rw_hsch3_cfg__uplink_interleaver_bypass = reg_hsch3_cfg_q[3:3];
  assign cfg_rw_hsch3_cfg__uplink_test_pattern = reg_hsch3_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_cfg_q <= reg_hsch3_cfg_rst;
    end else begin
      reg_hsch3_cfg_q <= reg_hsch3_cfg_wen ? dat_i[7:0] : reg_hsch3_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_uplink_pattern_hi_cfg address:7'he
  logic reg_hsch3_uplink_pattern_hi_cfg_wen;
  logic [15:0] reg_hsch3_uplink_pattern_hi_cfg_q;
  logic [15:0] reg_hsch3_uplink_pattern_hi_cfg_rst;

  assign reg_hsch3_uplink_pattern_hi_cfg_wen = wen_i & (adr_i == 7'he);

  assign reg_hsch3_uplink_pattern_hi_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_hsch3_uplink_pattern_hi_cfg__constant_test_pattern = reg_hsch3_uplink_pattern_hi_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_uplink_pattern_hi_cfg_q <= reg_hsch3_uplink_pattern_hi_cfg_rst;
    end else begin
      reg_hsch3_uplink_pattern_hi_cfg_q <= reg_hsch3_uplink_pattern_hi_cfg_wen ? dat_i[15:0] : reg_hsch3_uplink_pattern_hi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_uplink_pattern_lo_cfg address:7'hf
  logic reg_hsch3_uplink_pattern_lo_cfg_wen;
  logic [15:0] reg_hsch3_uplink_pattern_lo_cfg_q;
  logic [15:0] reg_hsch3_uplink_pattern_lo_cfg_rst;

  assign reg_hsch3_uplink_pattern_lo_cfg_wen = wen_i & (adr_i == 7'hf);

  assign reg_hsch3_uplink_pattern_lo_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_hsch3_uplink_pattern_lo_cfg__constant_test_pattern = reg_hsch3_uplink_pattern_lo_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_uplink_pattern_lo_cfg_q <= reg_hsch3_uplink_pattern_lo_cfg_rst;
    end else begin
      reg_hsch3_uplink_pattern_lo_cfg_q <= reg_hsch3_uplink_pattern_lo_cfg_wen ? dat_i[15:0] : reg_hsch3_uplink_pattern_lo_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_gwt_cfg address:7'h10
  logic reg_hsch3_gwt_cfg_wen;
  logic [9:0] reg_hsch3_gwt_cfg_q;
  logic [9:0] reg_hsch3_gwt_cfg_rst;

  assign reg_hsch3_gwt_cfg_wen = wen_i & (adr_i == 7'h10);

  assign reg_hsch3_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch3_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch3_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch3_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch3_gwt_cfg__gwt_psi_en = reg_hsch3_gwt_cfg_q[0:0];
  assign cfg_rw_hsch3_gwt_cfg__dll_lock_threshold = reg_hsch3_gwt_cfg_q[6:1];
  assign cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select = reg_hsch3_gwt_cfg_q[8:7];
  assign cfg_rw_hsch3_gwt_cfg__gwt_startup_enable = reg_hsch3_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_gwt_cfg_q <= reg_hsch3_gwt_cfg_rst;
    end else begin
      reg_hsch3_gwt_cfg_q <= reg_hsch3_gwt_cfg_wen ? dat_i[9:0] : reg_hsch3_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch4_cfg address:7'h12
  logic reg_hsch4_cfg_wen;
  logic [7:0] reg_hsch4_cfg_q;
  logic [7:0] reg_hsch4_cfg_rst;

  assign reg_hsch4_cfg_wen = wen_i & (adr_i == 7'h12);

  assign reg_hsch4_cfg_rst[0:0] = 1'h1;
  assign reg_hsch4_cfg_rst[1:1] = 1'h0;
  assign reg_hsch4_cfg_rst[2:2] = 1'h1;
  assign reg_hsch4_cfg_rst[3:3] = 1'h1;
  assign reg_hsch4_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_hsch4_cfg__uplink_scrambler_bypass = reg_hsch4_cfg_q[0:0];
  assign cfg_rw_hsch4_cfg__uplink_scrambler_rst = reg_hsch4_cfg_q[1:1];
  assign cfg_rw_hsch4_cfg__uplink_fec_bypass = reg_hsch4_cfg_q[2:2];
  assign cfg_rw_hsch4_cfg__uplink_interleaver_bypass = reg_hsch4_cfg_q[3:3];
  assign cfg_rw_hsch4_cfg__uplink_test_pattern = reg_hsch4_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch4_cfg_q <= reg_hsch4_cfg_rst;
    end else begin
      reg_hsch4_cfg_q <= reg_hsch4_cfg_wen ? dat_i[7:0] : reg_hsch4_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch4_uplink_pattern_hi_cfg address:7'h13
  logic reg_hsch4_uplink_pattern_hi_cfg_wen;
  logic [15:0] reg_hsch4_uplink_pattern_hi_cfg_q;
  logic [15:0] reg_hsch4_uplink_pattern_hi_cfg_rst;

  assign reg_hsch4_uplink_pattern_hi_cfg_wen = wen_i & (adr_i == 7'h13);

  assign reg_hsch4_uplink_pattern_hi_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_hsch4_uplink_pattern_hi_cfg__constant_test_pattern = reg_hsch4_uplink_pattern_hi_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch4_uplink_pattern_hi_cfg_q <= reg_hsch4_uplink_pattern_hi_cfg_rst;
    end else begin
      reg_hsch4_uplink_pattern_hi_cfg_q <= reg_hsch4_uplink_pattern_hi_cfg_wen ? dat_i[15:0] : reg_hsch4_uplink_pattern_hi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch4_uplink_pattern_lo_cfg address:7'h14
  logic reg_hsch4_uplink_pattern_lo_cfg_wen;
  logic [15:0] reg_hsch4_uplink_pattern_lo_cfg_q;
  logic [15:0] reg_hsch4_uplink_pattern_lo_cfg_rst;

  assign reg_hsch4_uplink_pattern_lo_cfg_wen = wen_i & (adr_i == 7'h14);

  assign reg_hsch4_uplink_pattern_lo_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_hsch4_uplink_pattern_lo_cfg__constant_test_pattern = reg_hsch4_uplink_pattern_lo_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch4_uplink_pattern_lo_cfg_q <= reg_hsch4_uplink_pattern_lo_cfg_rst;
    end else begin
      reg_hsch4_uplink_pattern_lo_cfg_q <= reg_hsch4_uplink_pattern_lo_cfg_wen ? dat_i[15:0] : reg_hsch4_uplink_pattern_lo_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch4_gwt_cfg address:7'h15
  logic reg_hsch4_gwt_cfg_wen;
  logic [9:0] reg_hsch4_gwt_cfg_q;
  logic [9:0] reg_hsch4_gwt_cfg_rst;

  assign reg_hsch4_gwt_cfg_wen = wen_i & (adr_i == 7'h15);

  assign reg_hsch4_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch4_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch4_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch4_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch4_gwt_cfg__gwt_psi_en = reg_hsch4_gwt_cfg_q[0:0];
  assign cfg_rw_hsch4_gwt_cfg__dll_lock_threshold = reg_hsch4_gwt_cfg_q[6:1];
  assign cfg_rw_hsch4_gwt_cfg__dll_confirm_count_select = reg_hsch4_gwt_cfg_q[8:7];
  assign cfg_rw_hsch4_gwt_cfg__gwt_startup_enable = reg_hsch4_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch4_gwt_cfg_q <= reg_hsch4_gwt_cfg_rst;
    end else begin
      reg_hsch4_gwt_cfg_q <= reg_hsch4_gwt_cfg_wen ? dat_i[9:0] : reg_hsch4_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch5_cfg address:7'h17
  logic reg_hsch5_cfg_wen;
  logic [7:0] reg_hsch5_cfg_q;
  logic [7:0] reg_hsch5_cfg_rst;

  assign reg_hsch5_cfg_wen = wen_i & (adr_i == 7'h17);

  assign reg_hsch5_cfg_rst[0:0] = 1'h1;
  assign reg_hsch5_cfg_rst[1:1] = 1'h0;
  assign reg_hsch5_cfg_rst[2:2] = 1'h1;
  assign reg_hsch5_cfg_rst[3:3] = 1'h1;
  assign reg_hsch5_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_hsch5_cfg__uplink_scrambler_bypass = reg_hsch5_cfg_q[0:0];
  assign cfg_rw_hsch5_cfg__uplink_scrambler_rst = reg_hsch5_cfg_q[1:1];
  assign cfg_rw_hsch5_cfg__uplink_fec_bypass = reg_hsch5_cfg_q[2:2];
  assign cfg_rw_hsch5_cfg__uplink_interleaver_bypass = reg_hsch5_cfg_q[3:3];
  assign cfg_rw_hsch5_cfg__uplink_test_pattern = reg_hsch5_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch5_cfg_q <= reg_hsch5_cfg_rst;
    end else begin
      reg_hsch5_cfg_q <= reg_hsch5_cfg_wen ? dat_i[7:0] : reg_hsch5_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch5_uplink_pattern_hi_cfg address:7'h18
  logic reg_hsch5_uplink_pattern_hi_cfg_wen;
  logic [15:0] reg_hsch5_uplink_pattern_hi_cfg_q;
  logic [15:0] reg_hsch5_uplink_pattern_hi_cfg_rst;

  assign reg_hsch5_uplink_pattern_hi_cfg_wen = wen_i & (adr_i == 7'h18);

  assign reg_hsch5_uplink_pattern_hi_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_hsch5_uplink_pattern_hi_cfg__constant_test_pattern = reg_hsch5_uplink_pattern_hi_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch5_uplink_pattern_hi_cfg_q <= reg_hsch5_uplink_pattern_hi_cfg_rst;
    end else begin
      reg_hsch5_uplink_pattern_hi_cfg_q <= reg_hsch5_uplink_pattern_hi_cfg_wen ? dat_i[15:0] : reg_hsch5_uplink_pattern_hi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch5_uplink_pattern_lo_cfg address:7'h19
  logic reg_hsch5_uplink_pattern_lo_cfg_wen;
  logic [15:0] reg_hsch5_uplink_pattern_lo_cfg_q;
  logic [15:0] reg_hsch5_uplink_pattern_lo_cfg_rst;

  assign reg_hsch5_uplink_pattern_lo_cfg_wen = wen_i & (adr_i == 7'h19);

  assign reg_hsch5_uplink_pattern_lo_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_hsch5_uplink_pattern_lo_cfg__constant_test_pattern = reg_hsch5_uplink_pattern_lo_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch5_uplink_pattern_lo_cfg_q <= reg_hsch5_uplink_pattern_lo_cfg_rst;
    end else begin
      reg_hsch5_uplink_pattern_lo_cfg_q <= reg_hsch5_uplink_pattern_lo_cfg_wen ? dat_i[15:0] : reg_hsch5_uplink_pattern_lo_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch5_gwt_cfg address:7'h1a
  logic reg_hsch5_gwt_cfg_wen;
  logic [9:0] reg_hsch5_gwt_cfg_q;
  logic [9:0] reg_hsch5_gwt_cfg_rst;

  assign reg_hsch5_gwt_cfg_wen = wen_i & (adr_i == 7'h1a);

  assign reg_hsch5_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch5_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch5_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch5_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch5_gwt_cfg__gwt_psi_en = reg_hsch5_gwt_cfg_q[0:0];
  assign cfg_rw_hsch5_gwt_cfg__dll_lock_threshold = reg_hsch5_gwt_cfg_q[6:1];
  assign cfg_rw_hsch5_gwt_cfg__dll_confirm_count_select = reg_hsch5_gwt_cfg_q[8:7];
  assign cfg_rw_hsch5_gwt_cfg__gwt_startup_enable = reg_hsch5_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch5_gwt_cfg_q <= reg_hsch5_gwt_cfg_rst;
    end else begin
      reg_hsch5_gwt_cfg_q <= reg_hsch5_gwt_cfg_wen ? dat_i[9:0] : reg_hsch5_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch6_cfg address:7'h1c
  logic reg_hsch6_cfg_wen;
  logic [7:0] reg_hsch6_cfg_q;
  logic [7:0] reg_hsch6_cfg_rst;

  assign reg_hsch6_cfg_wen = wen_i & (adr_i == 7'h1c);

  assign reg_hsch6_cfg_rst[0:0] = 1'h1;
  assign reg_hsch6_cfg_rst[1:1] = 1'h0;
  assign reg_hsch6_cfg_rst[2:2] = 1'h1;
  assign reg_hsch6_cfg_rst[3:3] = 1'h1;
  assign reg_hsch6_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_hsch6_cfg__uplink_scrambler_bypass = reg_hsch6_cfg_q[0:0];
  assign cfg_rw_hsch6_cfg__uplink_scrambler_rst = reg_hsch6_cfg_q[1:1];
  assign cfg_rw_hsch6_cfg__uplink_fec_bypass = reg_hsch6_cfg_q[2:2];
  assign cfg_rw_hsch6_cfg__uplink_interleaver_bypass = reg_hsch6_cfg_q[3:3];
  assign cfg_rw_hsch6_cfg__uplink_test_pattern = reg_hsch6_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch6_cfg_q <= reg_hsch6_cfg_rst;
    end else begin
      reg_hsch6_cfg_q <= reg_hsch6_cfg_wen ? dat_i[7:0] : reg_hsch6_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch6_uplink_pattern_hi_cfg address:7'h1d
  logic reg_hsch6_uplink_pattern_hi_cfg_wen;
  logic [15:0] reg_hsch6_uplink_pattern_hi_cfg_q;
  logic [15:0] reg_hsch6_uplink_pattern_hi_cfg_rst;

  assign reg_hsch6_uplink_pattern_hi_cfg_wen = wen_i & (adr_i == 7'h1d);

  assign reg_hsch6_uplink_pattern_hi_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_hsch6_uplink_pattern_hi_cfg__constant_test_pattern = reg_hsch6_uplink_pattern_hi_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch6_uplink_pattern_hi_cfg_q <= reg_hsch6_uplink_pattern_hi_cfg_rst;
    end else begin
      reg_hsch6_uplink_pattern_hi_cfg_q <= reg_hsch6_uplink_pattern_hi_cfg_wen ? dat_i[15:0] : reg_hsch6_uplink_pattern_hi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch6_uplink_pattern_lo_cfg address:7'h1e
  logic reg_hsch6_uplink_pattern_lo_cfg_wen;
  logic [15:0] reg_hsch6_uplink_pattern_lo_cfg_q;
  logic [15:0] reg_hsch6_uplink_pattern_lo_cfg_rst;

  assign reg_hsch6_uplink_pattern_lo_cfg_wen = wen_i & (adr_i == 7'h1e);

  assign reg_hsch6_uplink_pattern_lo_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_hsch6_uplink_pattern_lo_cfg__constant_test_pattern = reg_hsch6_uplink_pattern_lo_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch6_uplink_pattern_lo_cfg_q <= reg_hsch6_uplink_pattern_lo_cfg_rst;
    end else begin
      reg_hsch6_uplink_pattern_lo_cfg_q <= reg_hsch6_uplink_pattern_lo_cfg_wen ? dat_i[15:0] : reg_hsch6_uplink_pattern_lo_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch6_gwt_cfg address:7'h1f
  logic reg_hsch6_gwt_cfg_wen;
  logic [9:0] reg_hsch6_gwt_cfg_q;
  logic [9:0] reg_hsch6_gwt_cfg_rst;

  assign reg_hsch6_gwt_cfg_wen = wen_i & (adr_i == 7'h1f);

  assign reg_hsch6_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch6_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch6_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch6_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch6_gwt_cfg__gwt_psi_en = reg_hsch6_gwt_cfg_q[0:0];
  assign cfg_rw_hsch6_gwt_cfg__dll_lock_threshold = reg_hsch6_gwt_cfg_q[6:1];
  assign cfg_rw_hsch6_gwt_cfg__dll_confirm_count_select = reg_hsch6_gwt_cfg_q[8:7];
  assign cfg_rw_hsch6_gwt_cfg__gwt_startup_enable = reg_hsch6_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch6_gwt_cfg_q <= reg_hsch6_gwt_cfg_rst;
    end else begin
      reg_hsch6_gwt_cfg_q <= reg_hsch6_gwt_cfg_wen ? dat_i[9:0] : reg_hsch6_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_gwt_lock_status address:7'h7
  logic [0:0] reg_hsch1_gwt_lock_status_q;
  assign reg_hsch1_gwt_lock_status_q[0:0] = cfg_ro_hsch1_gwt_lock_status__lock_gwt;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_gwt_lock_status address:7'hc
  logic [0:0] reg_hsch2_gwt_lock_status_q;
  assign reg_hsch2_gwt_lock_status_q[0:0] = cfg_ro_hsch2_gwt_lock_status__lock_gwt;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_gwt_lock_status address:7'h11
  logic [0:0] reg_hsch3_gwt_lock_status_q;
  assign reg_hsch3_gwt_lock_status_q[0:0] = cfg_ro_hsch3_gwt_lock_status__lock_gwt;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch4_gwt_lock_status address:7'h16
  logic [0:0] reg_hsch4_gwt_lock_status_q;
  assign reg_hsch4_gwt_lock_status_q[0:0] = cfg_ro_hsch4_gwt_lock_status__lock_gwt;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch5_gwt_lock_status address:7'h1b
  logic [0:0] reg_hsch5_gwt_lock_status_q;
  assign reg_hsch5_gwt_lock_status_q[0:0] = cfg_ro_hsch5_gwt_lock_status__lock_gwt;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch6_gwt_lock_status address:7'h20
  logic [0:0] reg_hsch6_gwt_lock_status_q;
  assign reg_hsch6_gwt_lock_status_q[0:0] = cfg_ro_hsch6_gwt_lock_status__lock_gwt;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      7'h0: data_read_mux = {1'h0, reg_data_router_4_0_cfg_q};
      7'h1: data_read_mux = {13'h0, reg_data_router_5_cfg_q};
      7'h2: data_read_mux = {1'h0, reg_timeout_wdg_cfg_q};
      7'h3: data_read_mux = {8'h0, reg_hsch1_cfg_q};
      7'h4: data_read_mux = reg_hsch1_uplink_pattern_hi_cfg_q;
      7'h5: data_read_mux = reg_hsch1_uplink_pattern_lo_cfg_q;
      7'h6: data_read_mux = {6'h0, reg_hsch1_gwt_cfg_q};
      7'h7: data_read_mux = {15'h0, reg_hsch1_gwt_lock_status_q};
      7'h8: data_read_mux = {8'h0, reg_hsch2_cfg_q};
      7'h9: data_read_mux = reg_hsch2_uplink_pattern_hi_cfg_q;
      7'ha: data_read_mux = reg_hsch2_uplink_pattern_lo_cfg_q;
      7'hb: data_read_mux = {6'h0, reg_hsch2_gwt_cfg_q};
      7'hc: data_read_mux = {15'h0, reg_hsch2_gwt_lock_status_q};
      7'hd: data_read_mux = {8'h0, reg_hsch3_cfg_q};
      7'he: data_read_mux = reg_hsch3_uplink_pattern_hi_cfg_q;
      7'hf: data_read_mux = reg_hsch3_uplink_pattern_lo_cfg_q;
      7'h10: data_read_mux = {6'h0, reg_hsch3_gwt_cfg_q};
      7'h11: data_read_mux = {15'h0, reg_hsch3_gwt_lock_status_q};
      7'h12: data_read_mux = {8'h0, reg_hsch4_cfg_q};
      7'h13: data_read_mux = reg_hsch4_uplink_pattern_hi_cfg_q;
      7'h14: data_read_mux = reg_hsch4_uplink_pattern_lo_cfg_q;
      7'h15: data_read_mux = {6'h0, reg_hsch4_gwt_cfg_q};
      7'h16: data_read_mux = {15'h0, reg_hsch4_gwt_lock_status_q};
      7'h17: data_read_mux = {8'h0, reg_hsch5_cfg_q};
      7'h18: data_read_mux = reg_hsch5_uplink_pattern_hi_cfg_q;
      7'h19: data_read_mux = reg_hsch5_uplink_pattern_lo_cfg_q;
      7'h1a: data_read_mux = {6'h0, reg_hsch5_gwt_cfg_q};
      7'h1b: data_read_mux = {15'h0, reg_hsch5_gwt_lock_status_q};
      7'h1c: data_read_mux = {8'h0, reg_hsch6_cfg_q};
      7'h1d: data_read_mux = reg_hsch6_uplink_pattern_hi_cfg_q;
      7'h1e: data_read_mux = reg_hsch6_uplink_pattern_lo_cfg_q;
      7'h1f: data_read_mux = {6'h0, reg_hsch6_gwt_cfg_q};
      7'h20: data_read_mux = {15'h0, reg_hsch6_gwt_lock_status_q};
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
