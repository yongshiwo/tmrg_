
//This is a generated file
module sc_lec_data_aggregator_regs (

  output logic [15:0] cfg_rw_enable_channel_16_1_cfg__ch_16_1,
  output logic [7:0] cfg_rw_enable_channel_24_17_cfg__ch_24_17,
  output logic [11:0] cfg_rw_track_mode_cfg__lr_all,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr1,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr2,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr3,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr4,
  output logic [3:0] cfg_rw_train_channel_6_5_cfg__lr5,
  output logic [3:0] cfg_rw_train_channel_6_5_cfg__lr6,
  output logic [15:0] cfg_rw_phase_set_lr1_cfg__lr1,
  output logic [15:0] cfg_rw_phase_set_lr2_cfg__lr2,
  output logic [15:0] cfg_rw_phase_set_lr3_cfg__lr3,
  output logic [15:0] cfg_rw_phase_set_lr4_cfg__lr4,
  output logic [15:0] cfg_rw_phase_set_lr5_cfg__lr5,
  output logic [15:0] cfg_rw_phase_set_lr6_cfg__lr6,
  output logic cfg_rw_control_cfg__data_gating_en,
  output logic cfg_rw_control_cfg__re_init_en,
  output logic [3:0] cfg_rw_prbs_cfg__prbs_cnt,
  output logic [5:0] cfg_rw_prbs_cfg__prbs_mode,
  output logic [5:0] cfg_rw_prbs_cfg__prbs_on,
  input  logic [15:0] cfg_ro_phase_get_lr1_status__lr1,
  input  logic [15:0] cfg_ro_phase_get_lr2_status__lr2,
  input  logic [15:0] cfg_ro_phase_get_lr3_status__lr3,
  input  logic [15:0] cfg_ro_phase_get_lr4_status__lr4,
  input  logic [15:0] cfg_ro_phase_get_lr5_status__lr5,
  input  logic [15:0] cfg_ro_phase_get_lr6_status__lr6,
  input  logic [15:0] cfg_ro_lock_16_1_status__ch_16_1,
  input  logic [7:0] cfg_ro_lock_24_17_status_status__lock,
  input  logic [15:0] cfg_ro_prbs_error_4_1_status__lr_4_1,
  input  logic [7:0] cfg_ro_prbs_error_6_5_status__lr_6_5,
  input  logic [7:0] cfg_ro_prbs_valid_24_17_status__ch_24_17,
  input  logic [15:0] cfg_ro_prbs_valid_16_1_status__ch_16_1,

  input  logic clk_i,
  input  logic rst_i,
  input  logic wen_i,
  input  logic [7:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: enable_channel_16_1_cfg address:8'h0
  logic reg_enable_channel_16_1_cfg_wen;
  logic [15:0] reg_enable_channel_16_1_cfg_q;
  logic [15:0] reg_enable_channel_16_1_cfg_rst;

  assign reg_enable_channel_16_1_cfg_wen = wen_i & (adr_i == 8'h0);

  assign reg_enable_channel_16_1_cfg_rst[15:0] = 16'hffff;

  assign cfg_rw_enable_channel_16_1_cfg__ch_16_1 = reg_enable_channel_16_1_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_enable_channel_16_1_cfg_q <= reg_enable_channel_16_1_cfg_rst;
    end else begin
      reg_enable_channel_16_1_cfg_q <= reg_enable_channel_16_1_cfg_wen ? dat_i[15:0] : reg_enable_channel_16_1_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: enable_channel_24_17_cfg address:8'h1
  logic reg_enable_channel_24_17_cfg_wen;
  logic [7:0] reg_enable_channel_24_17_cfg_q;
  logic [7:0] reg_enable_channel_24_17_cfg_rst;

  assign reg_enable_channel_24_17_cfg_wen = wen_i & (adr_i == 8'h1);

  assign reg_enable_channel_24_17_cfg_rst[7:0] = 8'hff;

  assign cfg_rw_enable_channel_24_17_cfg__ch_24_17 = reg_enable_channel_24_17_cfg_q[7:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_enable_channel_24_17_cfg_q <= reg_enable_channel_24_17_cfg_rst;
    end else begin
      reg_enable_channel_24_17_cfg_q <= reg_enable_channel_24_17_cfg_wen ? dat_i[7:0] : reg_enable_channel_24_17_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: track_mode_cfg address:8'h2
  logic reg_track_mode_cfg_wen;
  logic [11:0] reg_track_mode_cfg_q;
  logic [11:0] reg_track_mode_cfg_rst;

  assign reg_track_mode_cfg_wen = wen_i & (adr_i == 8'h2);

  assign reg_track_mode_cfg_rst[11:0] = 12'h555;

  assign cfg_rw_track_mode_cfg__lr_all = reg_track_mode_cfg_q[11:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_track_mode_cfg_q <= reg_track_mode_cfg_rst;
    end else begin
      reg_track_mode_cfg_q <= reg_track_mode_cfg_wen ? dat_i[11:0] : reg_track_mode_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: train_channel_4_1_cfg address:8'h3
  logic reg_train_channel_4_1_cfg_wen;
  logic [15:0] reg_train_channel_4_1_cfg_q;
  logic [15:0] reg_train_channel_4_1_cfg_rst;

  assign reg_train_channel_4_1_cfg_wen = wen_i & (adr_i == 8'h3);

  assign reg_train_channel_4_1_cfg_rst[3:0] = 4'h0;
  assign reg_train_channel_4_1_cfg_rst[7:4] = 4'h0;
  assign reg_train_channel_4_1_cfg_rst[11:8] = 4'h0;
  assign reg_train_channel_4_1_cfg_rst[15:12] = 4'h0;

  assign cfg_rw_train_channel_4_1_cfg__lr1 = reg_train_channel_4_1_cfg_q[3:0];
  assign cfg_rw_train_channel_4_1_cfg__lr2 = reg_train_channel_4_1_cfg_q[7:4];
  assign cfg_rw_train_channel_4_1_cfg__lr3 = reg_train_channel_4_1_cfg_q[11:8];
  assign cfg_rw_train_channel_4_1_cfg__lr4 = reg_train_channel_4_1_cfg_q[15:12];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_train_channel_4_1_cfg_q <= reg_train_channel_4_1_cfg_rst;
    end else begin
      reg_train_channel_4_1_cfg_q <= reg_train_channel_4_1_cfg_wen ? dat_i[15:0] : reg_train_channel_4_1_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: train_channel_6_5_cfg address:8'h4
  logic reg_train_channel_6_5_cfg_wen;
  logic [7:0] reg_train_channel_6_5_cfg_q;
  logic [7:0] reg_train_channel_6_5_cfg_rst;

  assign reg_train_channel_6_5_cfg_wen = wen_i & (adr_i == 8'h4);

  assign reg_train_channel_6_5_cfg_rst[3:0] = 4'h0;
  assign reg_train_channel_6_5_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_train_channel_6_5_cfg__lr5 = reg_train_channel_6_5_cfg_q[3:0];
  assign cfg_rw_train_channel_6_5_cfg__lr6 = reg_train_channel_6_5_cfg_q[7:4];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_train_channel_6_5_cfg_q <= reg_train_channel_6_5_cfg_rst;
    end else begin
      reg_train_channel_6_5_cfg_q <= reg_train_channel_6_5_cfg_wen ? dat_i[7:0] : reg_train_channel_6_5_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_set_lr1_cfg address:8'h5
  logic reg_phase_set_lr1_cfg_wen;
  logic [15:0] reg_phase_set_lr1_cfg_q;
  logic [15:0] reg_phase_set_lr1_cfg_rst;

  assign reg_phase_set_lr1_cfg_wen = wen_i & (adr_i == 8'h5);

  assign reg_phase_set_lr1_cfg_rst[15:0] = 16'h2222;

  assign cfg_rw_phase_set_lr1_cfg__lr1 = reg_phase_set_lr1_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_phase_set_lr1_cfg_q <= reg_phase_set_lr1_cfg_rst;
    end else begin
      reg_phase_set_lr1_cfg_q <= reg_phase_set_lr1_cfg_wen ? dat_i[15:0] : reg_phase_set_lr1_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_set_lr2_cfg address:8'h6
  logic reg_phase_set_lr2_cfg_wen;
  logic [15:0] reg_phase_set_lr2_cfg_q;
  logic [15:0] reg_phase_set_lr2_cfg_rst;

  assign reg_phase_set_lr2_cfg_wen = wen_i & (adr_i == 8'h6);

  assign reg_phase_set_lr2_cfg_rst[15:0] = 16'h2222;

  assign cfg_rw_phase_set_lr2_cfg__lr2 = reg_phase_set_lr2_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_phase_set_lr2_cfg_q <= reg_phase_set_lr2_cfg_rst;
    end else begin
      reg_phase_set_lr2_cfg_q <= reg_phase_set_lr2_cfg_wen ? dat_i[15:0] : reg_phase_set_lr2_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_set_lr3_cfg address:8'h7
  logic reg_phase_set_lr3_cfg_wen;
  logic [15:0] reg_phase_set_lr3_cfg_q;
  logic [15:0] reg_phase_set_lr3_cfg_rst;

  assign reg_phase_set_lr3_cfg_wen = wen_i & (adr_i == 8'h7);

  assign reg_phase_set_lr3_cfg_rst[15:0] = 16'h2222;

  assign cfg_rw_phase_set_lr3_cfg__lr3 = reg_phase_set_lr3_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_phase_set_lr3_cfg_q <= reg_phase_set_lr3_cfg_rst;
    end else begin
      reg_phase_set_lr3_cfg_q <= reg_phase_set_lr3_cfg_wen ? dat_i[15:0] : reg_phase_set_lr3_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_set_lr4_cfg address:8'h8
  logic reg_phase_set_lr4_cfg_wen;
  logic [15:0] reg_phase_set_lr4_cfg_q;
  logic [15:0] reg_phase_set_lr4_cfg_rst;

  assign reg_phase_set_lr4_cfg_wen = wen_i & (adr_i == 8'h8);

  assign reg_phase_set_lr4_cfg_rst[15:0] = 16'h2222;

  assign cfg_rw_phase_set_lr4_cfg__lr4 = reg_phase_set_lr4_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_phase_set_lr4_cfg_q <= reg_phase_set_lr4_cfg_rst;
    end else begin
      reg_phase_set_lr4_cfg_q <= reg_phase_set_lr4_cfg_wen ? dat_i[15:0] : reg_phase_set_lr4_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_set_lr5_cfg address:8'h9
  logic reg_phase_set_lr5_cfg_wen;
  logic [15:0] reg_phase_set_lr5_cfg_q;
  logic [15:0] reg_phase_set_lr5_cfg_rst;

  assign reg_phase_set_lr5_cfg_wen = wen_i & (adr_i == 8'h9);

  assign reg_phase_set_lr5_cfg_rst[15:0] = 16'h2222;

  assign cfg_rw_phase_set_lr5_cfg__lr5 = reg_phase_set_lr5_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_phase_set_lr5_cfg_q <= reg_phase_set_lr5_cfg_rst;
    end else begin
      reg_phase_set_lr5_cfg_q <= reg_phase_set_lr5_cfg_wen ? dat_i[15:0] : reg_phase_set_lr5_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_set_lr6_cfg address:8'ha
  logic reg_phase_set_lr6_cfg_wen;
  logic [15:0] reg_phase_set_lr6_cfg_q;
  logic [15:0] reg_phase_set_lr6_cfg_rst;

  assign reg_phase_set_lr6_cfg_wen = wen_i & (adr_i == 8'ha);

  assign reg_phase_set_lr6_cfg_rst[15:0] = 16'h2222;

  assign cfg_rw_phase_set_lr6_cfg__lr6 = reg_phase_set_lr6_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_phase_set_lr6_cfg_q <= reg_phase_set_lr6_cfg_rst;
    end else begin
      reg_phase_set_lr6_cfg_q <= reg_phase_set_lr6_cfg_wen ? dat_i[15:0] : reg_phase_set_lr6_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: control_cfg address:8'hb
  logic reg_control_cfg_wen;
  logic [1:0] reg_control_cfg_q;
  logic [1:0] reg_control_cfg_rst;

  assign reg_control_cfg_wen = wen_i & (adr_i == 8'hb);

  assign reg_control_cfg_rst[0:0] = 1'h1;
  assign reg_control_cfg_rst[1:1] = 1'h1;

  assign cfg_rw_control_cfg__data_gating_en = reg_control_cfg_q[0:0];
  assign cfg_rw_control_cfg__re_init_en = reg_control_cfg_q[1:1];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_control_cfg_q <= reg_control_cfg_rst;
    end else begin
      reg_control_cfg_q <= reg_control_cfg_wen ? dat_i[1:0] : reg_control_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_cfg address:8'hc
  logic reg_prbs_cfg_wen;
  logic [15:0] reg_prbs_cfg_q;
  logic [15:0] reg_prbs_cfg_rst;

  assign reg_prbs_cfg_wen = wen_i & (adr_i == 8'hc);

  assign reg_prbs_cfg_rst[3:0] = 4'hf;
  assign reg_prbs_cfg_rst[9:4] = 6'h0;
  assign reg_prbs_cfg_rst[15:10] = 6'h0;

  assign cfg_rw_prbs_cfg__prbs_cnt = reg_prbs_cfg_q[3:0];
  assign cfg_rw_prbs_cfg__prbs_mode = reg_prbs_cfg_q[9:4];
  assign cfg_rw_prbs_cfg__prbs_on = reg_prbs_cfg_q[15:10];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_cfg_q <= reg_prbs_cfg_rst;
    end else begin
      reg_prbs_cfg_q <= reg_prbs_cfg_wen ? dat_i[15:0] : reg_prbs_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_get_lr1_status address:8'hd
  logic [15:0] reg_phase_get_lr1_status_q;
  assign reg_phase_get_lr1_status_q[15:0] = cfg_ro_phase_get_lr1_status__lr1;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_get_lr2_status address:8'he
  logic [15:0] reg_phase_get_lr2_status_q;
  assign reg_phase_get_lr2_status_q[15:0] = cfg_ro_phase_get_lr2_status__lr2;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_get_lr3_status address:8'hf
  logic [15:0] reg_phase_get_lr3_status_q;
  assign reg_phase_get_lr3_status_q[15:0] = cfg_ro_phase_get_lr3_status__lr3;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_get_lr4_status address:8'h10
  logic [15:0] reg_phase_get_lr4_status_q;
  assign reg_phase_get_lr4_status_q[15:0] = cfg_ro_phase_get_lr4_status__lr4;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_get_lr5_status address:8'h11
  logic [15:0] reg_phase_get_lr5_status_q;
  assign reg_phase_get_lr5_status_q[15:0] = cfg_ro_phase_get_lr5_status__lr5;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: phase_get_lr6_status address:8'h12
  logic [15:0] reg_phase_get_lr6_status_q;
  assign reg_phase_get_lr6_status_q[15:0] = cfg_ro_phase_get_lr6_status__lr6;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: lock_16_1_status address:8'h13
  logic [15:0] reg_lock_16_1_status_q;
  assign reg_lock_16_1_status_q[15:0] = cfg_ro_lock_16_1_status__ch_16_1;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: lock_24_17_status_status address:8'h14
  logic [7:0] reg_lock_24_17_status_status_q;
  assign reg_lock_24_17_status_status_q[7:0] = cfg_ro_lock_24_17_status_status__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_4_1_status address:8'h15
  logic [15:0] reg_prbs_error_4_1_status_q;
  assign reg_prbs_error_4_1_status_q[15:0] = cfg_ro_prbs_error_4_1_status__lr_4_1;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_6_5_status address:8'h16
  logic [7:0] reg_prbs_error_6_5_status_q;
  assign reg_prbs_error_6_5_status_q[7:0] = cfg_ro_prbs_error_6_5_status__lr_6_5;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_24_17_status address:8'h17
  logic [7:0] reg_prbs_valid_24_17_status_q;
  assign reg_prbs_valid_24_17_status_q[7:0] = cfg_ro_prbs_valid_24_17_status__ch_24_17;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_valid_16_1_status address:8'h18
  logic [15:0] reg_prbs_valid_16_1_status_q;
  assign reg_prbs_valid_16_1_status_q[15:0] = cfg_ro_prbs_valid_16_1_status__ch_16_1;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      8'h0: data_read_mux = reg_enable_channel_16_1_cfg_q;
      8'h1: data_read_mux = {8'h0, reg_enable_channel_24_17_cfg_q};
      8'h2: data_read_mux = {4'h0, reg_track_mode_cfg_q};
      8'h3: data_read_mux = reg_train_channel_4_1_cfg_q;
      8'h4: data_read_mux = {8'h0, reg_train_channel_6_5_cfg_q};
      8'h5: data_read_mux = reg_phase_set_lr1_cfg_q;
      8'h6: data_read_mux = reg_phase_set_lr2_cfg_q;
      8'h7: data_read_mux = reg_phase_set_lr3_cfg_q;
      8'h8: data_read_mux = reg_phase_set_lr4_cfg_q;
      8'h9: data_read_mux = reg_phase_set_lr5_cfg_q;
      8'ha: data_read_mux = reg_phase_set_lr6_cfg_q;
      8'hb: data_read_mux = {14'h0, reg_control_cfg_q};
      8'hc: data_read_mux = reg_prbs_cfg_q;
      8'hd: data_read_mux = reg_phase_get_lr1_status_q;
      8'he: data_read_mux = reg_phase_get_lr2_status_q;
      8'hf: data_read_mux = reg_phase_get_lr3_status_q;
      8'h10: data_read_mux = reg_phase_get_lr4_status_q;
      8'h11: data_read_mux = reg_phase_get_lr5_status_q;
      8'h12: data_read_mux = reg_phase_get_lr6_status_q;
      8'h13: data_read_mux = reg_lock_16_1_status_q;
      8'h14: data_read_mux = {8'h0, reg_lock_24_17_status_status_q};
      8'h15: data_read_mux = reg_prbs_error_4_1_status_q;
      8'h16: data_read_mux = {8'h0, reg_prbs_error_6_5_status_q};
      8'h17: data_read_mux = {8'h0, reg_prbs_valid_24_17_status_q};
      8'h18: data_read_mux = reg_prbs_valid_16_1_status_q;
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
