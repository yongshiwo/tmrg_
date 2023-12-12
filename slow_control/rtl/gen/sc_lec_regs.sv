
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
  output logic [8:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg,
  output logic [7:0] cfg_rw_pum_cfg__cnt_rst_serializer_cfg,

  input  logic clk_i,
  input  logic rst_i,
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

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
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

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_data_router_5_cfg_q <= reg_data_router_5_cfg_rst;
    end else begin
      reg_data_router_5_cfg_q <= reg_data_router_5_cfg_wen ? dat_i[2:0] : reg_data_router_5_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: timeout_wdg_cfg address:7'h2
  logic reg_timeout_wdg_cfg_wen;
  logic [15:0] reg_timeout_wdg_cfg_q;
  logic [15:0] reg_timeout_wdg_cfg_rst;

  assign reg_timeout_wdg_cfg_wen = wen_i & (adr_i == 7'h2);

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
  // Register: pum_cfg address:7'h3
  logic reg_pum_cfg_wen;
  logic [7:0] reg_pum_cfg_q;
  logic [7:0] reg_pum_cfg_rst;

  assign reg_pum_cfg_wen = wen_i & (adr_i == 7'h3);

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
      7'h0: data_read_mux = {1'h0, reg_data_router_4_0_cfg_q};
      7'h1: data_read_mux = {13'h0, reg_data_router_5_cfg_q};
      7'h2: data_read_mux = reg_timeout_wdg_cfg_q;
      7'h3: data_read_mux = {8'h0, reg_pum_cfg_q};
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
