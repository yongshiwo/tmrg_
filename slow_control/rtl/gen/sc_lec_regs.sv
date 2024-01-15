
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
  output logic cfg_rw_timeout_wdg_cfg__watchdog_en,
  output logic cfg_rw_timeout_wdg_cfg__timeout_en,
  output logic [4:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt,
  output logic [8:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg,
  output logic [7:0] cfg_rw_pum_cfg__cnt_rst_serializer_cfg,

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
  // Register: timeout_wdg_cfg address:8'h4
  logic reg_timeout_wdg_cfg_wen;
  logic [15:0] reg_timeout_wdg_cfg_q;
  logic [15:0] reg_timeout_wdg_cfg_rst;

  assign reg_timeout_wdg_cfg_wen = wen_i & (adr_i == 8'h4);

  assign reg_timeout_wdg_cfg_rst[0:0] = 1'h1;
  assign reg_timeout_wdg_cfg_rst[1:1] = 1'h1;
  assign reg_timeout_wdg_cfg_rst[6:2] = 5'h1e;
  assign reg_timeout_wdg_cfg_rst[15:7] = 9'h1fe;

  assign cfg_rw_timeout_wdg_cfg__watchdog_en = reg_timeout_wdg_cfg_q[0:0];
  assign cfg_rw_timeout_wdg_cfg__timeout_en = reg_timeout_wdg_cfg_q[1:1];
  assign cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt = reg_timeout_wdg_cfg_q[6:2];
  assign cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg = reg_timeout_wdg_cfg_q[15:7];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_timeout_wdg_cfg_q <= reg_timeout_wdg_cfg_rst;
    end else begin
      reg_timeout_wdg_cfg_q <= reg_timeout_wdg_cfg_wen ? dat_i[15:0] : reg_timeout_wdg_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: pum_cfg address:8'h5
  logic reg_pum_cfg_wen;
  logic [7:0] reg_pum_cfg_q;
  logic [7:0] reg_pum_cfg_rst;

  assign reg_pum_cfg_wen = wen_i & (adr_i == 8'h5);

  assign reg_pum_cfg_rst[7:0] = 8'ha;

  assign cfg_rw_pum_cfg__cnt_rst_serializer_cfg = reg_pum_cfg_q[7:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_pum_cfg_q <= reg_pum_cfg_rst;
    end else begin
      reg_pum_cfg_q <= reg_pum_cfg_wen ? dat_i[7:0] : reg_pum_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////



  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      8'h0: data_read_mux = reg_data_router_10G_mode_mux_cfg_q;
      8'h1: data_read_mux = {1'h0, reg_data_router_5G_mode_mux_4_0_cfg_q};
      8'h2: data_read_mux = {7'h0, reg_data_router_5G_mode_mux_7_5_cfg_q};
      8'h3: data_read_mux = {10'h0, reg_data_router_cfg_q};
      8'h4: data_read_mux = reg_timeout_wdg_cfg_q;
      8'h5: data_read_mux = {8'h0, reg_pum_cfg_q};
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
