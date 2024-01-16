
//This is a generated file
module sc_lec_regs (

  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink0,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink1,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink2,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink3,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink4,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink5,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink6,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink7,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7,
  output logic cfg_rw_data_router_cfg__mux_80Mbs_2bit,
  output logic [1:0] cfg_rw_data_router_cfg__mux_40Mbs_1bit,
  output logic [1:0] cfg_rw_data_router_cfg__sbb_data_rate,
  output logic cfg_rw_data_router_cfg__uplink_mode_10G,
  output logic [3:0] cfg_rw_prbs_cfg__prbs_cnt,
  output logic [15:0] cfg_rw_prbs_144_129_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_128_113_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_112_97_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_96_81_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_80_65_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_64_49_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_48_33_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_32_17_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_16_1_cfg__prbs_on,
  input  logic [15:0] cfg_ro_prbs_error_144_129_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_128_113_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_112_97_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_96_81_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_80_65_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_64_49_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_48_33_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_32_17_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_16_1_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_144_129_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_128_113_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_112_97_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_96_81_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_80_65_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_64_49_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_48_33_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_32_17_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_16_1_status__ch16,

  input  logic clk_i,
  input  logic rst_i,
  input  logic wen_i,
  input  logic [7:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: data_router_10G_mode_mux_cfg address:8'h0
  logic reg_data_router_10G_mode_mux_cfg_wen;
  logic [15:0] reg_data_router_10G_mode_mux_cfg_q;
  logic [15:0] reg_data_router_10G_mode_mux_cfg_rst;

  assign reg_data_router_10G_mode_mux_cfg_wen = wen_i & (adr_i == 8'h0);

  assign reg_data_router_10G_mode_mux_cfg_rst[1:0] = 2'h0;
  assign reg_data_router_10G_mode_mux_cfg_rst[3:2] = 2'h1;
  assign reg_data_router_10G_mode_mux_cfg_rst[5:4] = 2'h2;
  assign reg_data_router_10G_mode_mux_cfg_rst[7:6] = 2'h3;
  assign reg_data_router_10G_mode_mux_cfg_rst[9:8] = 2'h0;
  assign reg_data_router_10G_mode_mux_cfg_rst[11:10] = 2'h1;
  assign reg_data_router_10G_mode_mux_cfg_rst[13:12] = 2'h2;
  assign reg_data_router_10G_mode_mux_cfg_rst[15:14] = 2'h3;

  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink0 = reg_data_router_10G_mode_mux_cfg_q[1:0];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink1 = reg_data_router_10G_mode_mux_cfg_q[3:2];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink2 = reg_data_router_10G_mode_mux_cfg_q[5:4];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink3 = reg_data_router_10G_mode_mux_cfg_q[7:6];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink4 = reg_data_router_10G_mode_mux_cfg_q[9:8];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink5 = reg_data_router_10G_mode_mux_cfg_q[11:10];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink6 = reg_data_router_10G_mode_mux_cfg_q[13:12];
  assign cfg_rw_data_router_10G_mode_mux_cfg__uplink7 = reg_data_router_10G_mode_mux_cfg_q[15:14];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_data_router_10G_mode_mux_cfg_q <= reg_data_router_10G_mode_mux_cfg_rst;
    end else begin
      reg_data_router_10G_mode_mux_cfg_q <= reg_data_router_10G_mode_mux_cfg_wen ? dat_i[15:0] : reg_data_router_10G_mode_mux_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: data_router_5G_mode_mux_4_0_cfg address:8'h1
  logic reg_data_router_5G_mode_mux_4_0_cfg_wen;
  logic [14:0] reg_data_router_5G_mode_mux_4_0_cfg_q;
  logic [14:0] reg_data_router_5G_mode_mux_4_0_cfg_rst;

  assign reg_data_router_5G_mode_mux_4_0_cfg_wen = wen_i & (adr_i == 8'h1);

  assign reg_data_router_5G_mode_mux_4_0_cfg_rst[2:0] = 3'h0;
  assign reg_data_router_5G_mode_mux_4_0_cfg_rst[5:3] = 3'h1;
  assign reg_data_router_5G_mode_mux_4_0_cfg_rst[8:6] = 3'h2;
  assign reg_data_router_5G_mode_mux_4_0_cfg_rst[11:9] = 3'h3;
  assign reg_data_router_5G_mode_mux_4_0_cfg_rst[14:12] = 3'h4;

  assign cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0 = reg_data_router_5G_mode_mux_4_0_cfg_q[2:0];
  assign cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1 = reg_data_router_5G_mode_mux_4_0_cfg_q[5:3];
  assign cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2 = reg_data_router_5G_mode_mux_4_0_cfg_q[8:6];
  assign cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3 = reg_data_router_5G_mode_mux_4_0_cfg_q[11:9];
  assign cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4 = reg_data_router_5G_mode_mux_4_0_cfg_q[14:12];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_data_router_5G_mode_mux_4_0_cfg_q <= reg_data_router_5G_mode_mux_4_0_cfg_rst;
    end else begin
      reg_data_router_5G_mode_mux_4_0_cfg_q <= reg_data_router_5G_mode_mux_4_0_cfg_wen ? dat_i[14:0] : reg_data_router_5G_mode_mux_4_0_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: data_router_5G_mode_mux_7_5_cfg address:8'h2
  logic reg_data_router_5G_mode_mux_7_5_cfg_wen;
  logic [8:0] reg_data_router_5G_mode_mux_7_5_cfg_q;
  logic [8:0] reg_data_router_5G_mode_mux_7_5_cfg_rst;

  assign reg_data_router_5G_mode_mux_7_5_cfg_wen = wen_i & (adr_i == 8'h2);

  assign reg_data_router_5G_mode_mux_7_5_cfg_rst[2:0] = 3'h5;
  assign reg_data_router_5G_mode_mux_7_5_cfg_rst[5:3] = 3'h7;
  assign reg_data_router_5G_mode_mux_7_5_cfg_rst[8:6] = 3'h7;

  assign cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5 = reg_data_router_5G_mode_mux_7_5_cfg_q[2:0];
  assign cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6 = reg_data_router_5G_mode_mux_7_5_cfg_q[5:3];
  assign cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7 = reg_data_router_5G_mode_mux_7_5_cfg_q[8:6];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_data_router_5G_mode_mux_7_5_cfg_q <= reg_data_router_5G_mode_mux_7_5_cfg_rst;
    end else begin
      reg_data_router_5G_mode_mux_7_5_cfg_q <= reg_data_router_5G_mode_mux_7_5_cfg_wen ? dat_i[8:0] : reg_data_router_5G_mode_mux_7_5_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: data_router_cfg address:8'h3
  logic reg_data_router_cfg_wen;
  logic [5:0] reg_data_router_cfg_q;
  logic [5:0] reg_data_router_cfg_rst;

  assign reg_data_router_cfg_wen = wen_i & (adr_i == 8'h3);

  assign reg_data_router_cfg_rst[0:0] = 1'h0;
  assign reg_data_router_cfg_rst[2:1] = 2'h0;
  assign reg_data_router_cfg_rst[4:3] = 2'h2;
  assign reg_data_router_cfg_rst[5:5] = 1'h0;

  assign cfg_rw_data_router_cfg__mux_80Mbs_2bit = reg_data_router_cfg_q[0:0];
  assign cfg_rw_data_router_cfg__mux_40Mbs_1bit = reg_data_router_cfg_q[2:1];
  assign cfg_rw_data_router_cfg__sbb_data_rate = reg_data_router_cfg_q[4:3];
  assign cfg_rw_data_router_cfg__uplink_mode_10G = reg_data_router_cfg_q[5:5];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_data_router_cfg_q <= reg_data_router_cfg_rst;
    end else begin
      reg_data_router_cfg_q <= reg_data_router_cfg_wen ? dat_i[5:0] : reg_data_router_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_cfg address:8'h4
  logic reg_prbs_cfg_wen;
  logic [3:0] reg_prbs_cfg_q;
  logic [3:0] reg_prbs_cfg_rst;

  assign reg_prbs_cfg_wen = wen_i & (adr_i == 8'h4);

  assign reg_prbs_cfg_rst[3:0] = 4'hf;

  assign cfg_rw_prbs_cfg__prbs_cnt = reg_prbs_cfg_q[3:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_cfg_q <= reg_prbs_cfg_rst;
    end else begin
      reg_prbs_cfg_q <= reg_prbs_cfg_wen ? dat_i[3:0] : reg_prbs_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_144_129_cfg address:8'h5
  logic reg_prbs_144_129_cfg_wen;
  logic [15:0] reg_prbs_144_129_cfg_q;
  logic [15:0] reg_prbs_144_129_cfg_rst;

  assign reg_prbs_144_129_cfg_wen = wen_i & (adr_i == 8'h5);

  assign reg_prbs_144_129_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_144_129_cfg__prbs_on = reg_prbs_144_129_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_144_129_cfg_q <= reg_prbs_144_129_cfg_rst;
    end else begin
      reg_prbs_144_129_cfg_q <= reg_prbs_144_129_cfg_wen ? dat_i[15:0] : reg_prbs_144_129_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_128_113_cfg address:8'h6
  logic reg_prbs_128_113_cfg_wen;
  logic [15:0] reg_prbs_128_113_cfg_q;
  logic [15:0] reg_prbs_128_113_cfg_rst;

  assign reg_prbs_128_113_cfg_wen = wen_i & (adr_i == 8'h6);

  assign reg_prbs_128_113_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_128_113_cfg__prbs_on = reg_prbs_128_113_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_128_113_cfg_q <= reg_prbs_128_113_cfg_rst;
    end else begin
      reg_prbs_128_113_cfg_q <= reg_prbs_128_113_cfg_wen ? dat_i[15:0] : reg_prbs_128_113_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_112_97_cfg address:8'h7
  logic reg_prbs_112_97_cfg_wen;
  logic [15:0] reg_prbs_112_97_cfg_q;
  logic [15:0] reg_prbs_112_97_cfg_rst;

  assign reg_prbs_112_97_cfg_wen = wen_i & (adr_i == 8'h7);

  assign reg_prbs_112_97_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_112_97_cfg__prbs_on = reg_prbs_112_97_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_112_97_cfg_q <= reg_prbs_112_97_cfg_rst;
    end else begin
      reg_prbs_112_97_cfg_q <= reg_prbs_112_97_cfg_wen ? dat_i[15:0] : reg_prbs_112_97_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_96_81_cfg address:8'h8
  logic reg_prbs_96_81_cfg_wen;
  logic [15:0] reg_prbs_96_81_cfg_q;
  logic [15:0] reg_prbs_96_81_cfg_rst;

  assign reg_prbs_96_81_cfg_wen = wen_i & (adr_i == 8'h8);

  assign reg_prbs_96_81_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_96_81_cfg__prbs_on = reg_prbs_96_81_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_96_81_cfg_q <= reg_prbs_96_81_cfg_rst;
    end else begin
      reg_prbs_96_81_cfg_q <= reg_prbs_96_81_cfg_wen ? dat_i[15:0] : reg_prbs_96_81_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_80_65_cfg address:8'h9
  logic reg_prbs_80_65_cfg_wen;
  logic [15:0] reg_prbs_80_65_cfg_q;
  logic [15:0] reg_prbs_80_65_cfg_rst;

  assign reg_prbs_80_65_cfg_wen = wen_i & (adr_i == 8'h9);

  assign reg_prbs_80_65_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_80_65_cfg__prbs_on = reg_prbs_80_65_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_80_65_cfg_q <= reg_prbs_80_65_cfg_rst;
    end else begin
      reg_prbs_80_65_cfg_q <= reg_prbs_80_65_cfg_wen ? dat_i[15:0] : reg_prbs_80_65_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_64_49_cfg address:8'ha
  logic reg_prbs_64_49_cfg_wen;
  logic [15:0] reg_prbs_64_49_cfg_q;
  logic [15:0] reg_prbs_64_49_cfg_rst;

  assign reg_prbs_64_49_cfg_wen = wen_i & (adr_i == 8'ha);

  assign reg_prbs_64_49_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_64_49_cfg__prbs_on = reg_prbs_64_49_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_64_49_cfg_q <= reg_prbs_64_49_cfg_rst;
    end else begin
      reg_prbs_64_49_cfg_q <= reg_prbs_64_49_cfg_wen ? dat_i[15:0] : reg_prbs_64_49_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_48_33_cfg address:8'hb
  logic reg_prbs_48_33_cfg_wen;
  logic [15:0] reg_prbs_48_33_cfg_q;
  logic [15:0] reg_prbs_48_33_cfg_rst;

  assign reg_prbs_48_33_cfg_wen = wen_i & (adr_i == 8'hb);

  assign reg_prbs_48_33_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_48_33_cfg__prbs_on = reg_prbs_48_33_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_48_33_cfg_q <= reg_prbs_48_33_cfg_rst;
    end else begin
      reg_prbs_48_33_cfg_q <= reg_prbs_48_33_cfg_wen ? dat_i[15:0] : reg_prbs_48_33_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_32_17_cfg address:8'hc
  logic reg_prbs_32_17_cfg_wen;
  logic [15:0] reg_prbs_32_17_cfg_q;
  logic [15:0] reg_prbs_32_17_cfg_rst;

  assign reg_prbs_32_17_cfg_wen = wen_i & (adr_i == 8'hc);

  assign reg_prbs_32_17_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_32_17_cfg__prbs_on = reg_prbs_32_17_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_32_17_cfg_q <= reg_prbs_32_17_cfg_rst;
    end else begin
      reg_prbs_32_17_cfg_q <= reg_prbs_32_17_cfg_wen ? dat_i[15:0] : reg_prbs_32_17_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_16_1_cfg address:8'hd
  logic reg_prbs_16_1_cfg_wen;
  logic [15:0] reg_prbs_16_1_cfg_q;
  logic [15:0] reg_prbs_16_1_cfg_rst;

  assign reg_prbs_16_1_cfg_wen = wen_i & (adr_i == 8'hd);

  assign reg_prbs_16_1_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_prbs_16_1_cfg__prbs_on = reg_prbs_16_1_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_16_1_cfg_q <= reg_prbs_16_1_cfg_rst;
    end else begin
      reg_prbs_16_1_cfg_q <= reg_prbs_16_1_cfg_wen ? dat_i[15:0] : reg_prbs_16_1_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_144_129_status address:8'he
  logic [15:0] reg_prbs_error_144_129_status_q;
  assign reg_prbs_error_144_129_status_q[15:0] = cfg_ro_prbs_error_144_129_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_128_113_status address:8'hf
  logic [15:0] reg_prbs_error_128_113_status_q;
  assign reg_prbs_error_128_113_status_q[15:0] = cfg_ro_prbs_error_128_113_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_112_97_status address:8'h10
  logic [15:0] reg_prbs_error_112_97_status_q;
  assign reg_prbs_error_112_97_status_q[15:0] = cfg_ro_prbs_error_112_97_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_96_81_status address:8'h11
  logic [15:0] reg_prbs_error_96_81_status_q;
  assign reg_prbs_error_96_81_status_q[15:0] = cfg_ro_prbs_error_96_81_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_80_65_status address:8'h12
  logic [15:0] reg_prbs_error_80_65_status_q;
  assign reg_prbs_error_80_65_status_q[15:0] = cfg_ro_prbs_error_80_65_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_64_49_status address:8'h13
  logic [15:0] reg_prbs_error_64_49_status_q;
  assign reg_prbs_error_64_49_status_q[15:0] = cfg_ro_prbs_error_64_49_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_48_33_status address:8'h14
  logic [15:0] reg_prbs_error_48_33_status_q;
  assign reg_prbs_error_48_33_status_q[15:0] = cfg_ro_prbs_error_48_33_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_32_17_status address:8'h15
  logic [15:0] reg_prbs_error_32_17_status_q;
  assign reg_prbs_error_32_17_status_q[15:0] = cfg_ro_prbs_error_32_17_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_16_1_status address:8'h16
  logic [15:0] reg_prbs_error_16_1_status_q;
  assign reg_prbs_error_16_1_status_q[15:0] = cfg_ro_prbs_error_16_1_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_144_129_status address:8'h17
  logic [15:0] reg_prbs_valid_144_129_status_q;
  assign reg_prbs_valid_144_129_status_q[15:0] = cfg_ro_prbs_valid_144_129_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_128_113_status address:8'h18
  logic [15:0] reg_prbs_valid_128_113_status_q;
  assign reg_prbs_valid_128_113_status_q[15:0] = cfg_ro_prbs_valid_128_113_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_112_97_status address:8'h19
  logic [15:0] reg_prbs_valid_112_97_status_q;
  assign reg_prbs_valid_112_97_status_q[15:0] = cfg_ro_prbs_valid_112_97_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_96_81_status address:8'h1a
  logic [15:0] reg_prbs_valid_96_81_status_q;
  assign reg_prbs_valid_96_81_status_q[15:0] = cfg_ro_prbs_valid_96_81_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_80_65_status address:8'h1b
  logic [15:0] reg_prbs_valid_80_65_status_q;
  assign reg_prbs_valid_80_65_status_q[15:0] = cfg_ro_prbs_valid_80_65_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_64_49_status address:8'h1c
  logic [15:0] reg_prbs_valid_64_49_status_q;
  assign reg_prbs_valid_64_49_status_q[15:0] = cfg_ro_prbs_valid_64_49_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_48_33_status address:8'h1d
  logic [15:0] reg_prbs_valid_48_33_status_q;
  assign reg_prbs_valid_48_33_status_q[15:0] = cfg_ro_prbs_valid_48_33_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_32_17_status address:8'h1e
  logic [15:0] reg_prbs_valid_32_17_status_q;
  assign reg_prbs_valid_32_17_status_q[15:0] = cfg_ro_prbs_valid_32_17_status__ch16;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_16_1_status address:8'h1f
  logic [15:0] reg_prbs_valid_16_1_status_q;
  assign reg_prbs_valid_16_1_status_q[15:0] = cfg_ro_prbs_valid_16_1_status__ch16;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      8'h0: data_read_mux = reg_data_router_10G_mode_mux_cfg_q;
      8'h1: data_read_mux = {1'h0, reg_data_router_5G_mode_mux_4_0_cfg_q};
      8'h2: data_read_mux = {7'h0, reg_data_router_5G_mode_mux_7_5_cfg_q};
      8'h3: data_read_mux = {10'h0, reg_data_router_cfg_q};
      8'h4: data_read_mux = {12'h0, reg_prbs_cfg_q};
      8'h5: data_read_mux = reg_prbs_144_129_cfg_q;
      8'h6: data_read_mux = reg_prbs_128_113_cfg_q;
      8'h7: data_read_mux = reg_prbs_112_97_cfg_q;
      8'h8: data_read_mux = reg_prbs_96_81_cfg_q;
      8'h9: data_read_mux = reg_prbs_80_65_cfg_q;
      8'ha: data_read_mux = reg_prbs_64_49_cfg_q;
      8'hb: data_read_mux = reg_prbs_48_33_cfg_q;
      8'hc: data_read_mux = reg_prbs_32_17_cfg_q;
      8'hd: data_read_mux = reg_prbs_16_1_cfg_q;
      8'he: data_read_mux = reg_prbs_error_144_129_status_q;
      8'hf: data_read_mux = reg_prbs_error_128_113_status_q;
      8'h10: data_read_mux = reg_prbs_error_112_97_status_q;
      8'h11: data_read_mux = reg_prbs_error_96_81_status_q;
      8'h12: data_read_mux = reg_prbs_error_80_65_status_q;
      8'h13: data_read_mux = reg_prbs_error_64_49_status_q;
      8'h14: data_read_mux = reg_prbs_error_48_33_status_q;
      8'h15: data_read_mux = reg_prbs_error_32_17_status_q;
      8'h16: data_read_mux = reg_prbs_error_16_1_status_q;
      8'h17: data_read_mux = reg_prbs_valid_144_129_status_q;
      8'h18: data_read_mux = reg_prbs_valid_128_113_status_q;
      8'h19: data_read_mux = reg_prbs_valid_112_97_status_q;
      8'h1a: data_read_mux = reg_prbs_valid_96_81_status_q;
      8'h1b: data_read_mux = reg_prbs_valid_80_65_status_q;
      8'h1c: data_read_mux = reg_prbs_valid_64_49_status_q;
      8'h1d: data_read_mux = reg_prbs_valid_48_33_status_q;
      8'h1e: data_read_mux = reg_prbs_valid_32_17_status_q;
      8'h1f: data_read_mux = reg_prbs_valid_16_1_status_q;
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
