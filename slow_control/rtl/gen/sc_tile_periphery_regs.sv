
//This is a generated file
module sc_tile_periphery_regs (

  output logic cfg_rw_readout_config__rru_mode,
  output logic cfg_rw_integration_window_config__intg_window_mode,
  output logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold,
  input  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter,
  output logic [9:0] cfg_rw_bgr_set__bgr_set,
  output logic [3:0] cfg_rw_bgr_dac__tune_curr,
  output logic [3:0] cfg_rw_bgr_dac__tune_volt,
  output logic [6:0] cfg_rw_ndac_ibias__ndac_ibias,
  output logic [6:0] cfg_rw_ndac_ireset__ndac_ireset,
  output logic cfg_rw_en_hr_ireset__en_hr_ireset,
  output logic [6:0] cfg_rw_ndac_idb__ndac_idb,
  output logic [6:0] cfg_rw_ndac_vs__ndac_vs,
  output logic [8:0] cfg_rw_ndac_vcasb__ndac_vcasb,
  output logic [8:0] cfg_rw_ndac_vpulseh__ndac_vpulseh,
  output logic cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost,
  output logic cfg_rw_mon_tile_sel__mon_tile_sel,
  output logic [4:0] cfg_rw_mon_curr_sel__mon_curr_sel,
  output logic [8:0] cfg_rw_mon_volt_sel__mon_volt_sel,

  input  logic clk_i,
  input  logic rst_i,
  input  logic wen_i,
  input  logic [7:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: readout_config address:8'h0
  logic reg_readout_config_wen;
  logic [0:0] reg_readout_config_q;
  logic [0:0] reg_readout_config_rst;

  assign reg_readout_config_wen = wen_i & (adr_i == 8'h0);

  assign reg_readout_config_rst[0:0] = 1'h0;

  assign cfg_rw_readout_config__rru_mode = reg_readout_config_q[0:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_readout_config_q <= reg_readout_config_rst;
    end else begin
      reg_readout_config_q <= reg_readout_config_wen ? dat_i[0:0] : reg_readout_config_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: integration_window_config address:8'h1
  logic reg_integration_window_config_wen;
  logic [15:0] reg_integration_window_config_q;
  logic [15:0] reg_integration_window_config_rst;

  assign reg_integration_window_config_wen = wen_i & (adr_i == 8'h1);

  assign reg_integration_window_config_rst[0:0] = 1'h0;
  assign reg_integration_window_config_rst[15:1] = 15'h7f00;

  assign cfg_rw_integration_window_config__intg_window_mode = reg_integration_window_config_q[0:0];
  assign cfg_rw_integration_window_config__intg_window_gen_counter_threshold = reg_integration_window_config_q[15:1];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_integration_window_config_q <= reg_integration_window_config_rst;
    end else begin
      reg_integration_window_config_q <= reg_integration_window_config_wen ? dat_i[15:0] : reg_integration_window_config_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: bgr_set address:8'h3
  logic reg_bgr_set_wen;
  logic [9:0] reg_bgr_set_q;
  logic [9:0] reg_bgr_set_rst;

  assign reg_bgr_set_wen = wen_i & (adr_i == 8'h3);

  assign reg_bgr_set_rst[9:0] = 10'h0;

  assign cfg_rw_bgr_set__bgr_set = reg_bgr_set_q[9:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_bgr_set_q <= reg_bgr_set_rst;
    end else begin
      reg_bgr_set_q <= reg_bgr_set_wen ? dat_i[9:0] : reg_bgr_set_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: bgr_dac address:8'h4
  logic reg_bgr_dac_wen;
  logic [7:0] reg_bgr_dac_q;
  logic [7:0] reg_bgr_dac_rst;

  assign reg_bgr_dac_wen = wen_i & (adr_i == 8'h4);

  assign reg_bgr_dac_rst[3:0] = 4'h0;
  assign reg_bgr_dac_rst[7:4] = 4'h0;

  assign cfg_rw_bgr_dac__tune_curr = reg_bgr_dac_q[3:0];
  assign cfg_rw_bgr_dac__tune_volt = reg_bgr_dac_q[7:4];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_bgr_dac_q <= reg_bgr_dac_rst;
    end else begin
      reg_bgr_dac_q <= reg_bgr_dac_wen ? dat_i[7:0] : reg_bgr_dac_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_ibias address:8'h5
  logic reg_ndac_ibias_wen;
  logic [6:0] reg_ndac_ibias_q;
  logic [6:0] reg_ndac_ibias_rst;

  assign reg_ndac_ibias_wen = wen_i & (adr_i == 8'h5);

  assign reg_ndac_ibias_rst[6:0] = 7'h0;

  assign cfg_rw_ndac_ibias__ndac_ibias = reg_ndac_ibias_q[6:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_ndac_ibias_q <= reg_ndac_ibias_rst;
    end else begin
      reg_ndac_ibias_q <= reg_ndac_ibias_wen ? dat_i[6:0] : reg_ndac_ibias_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_ireset address:8'h6
  logic reg_ndac_ireset_wen;
  logic [6:0] reg_ndac_ireset_q;
  logic [6:0] reg_ndac_ireset_rst;

  assign reg_ndac_ireset_wen = wen_i & (adr_i == 8'h6);

  assign reg_ndac_ireset_rst[6:0] = 7'h0;

  assign cfg_rw_ndac_ireset__ndac_ireset = reg_ndac_ireset_q[6:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_ndac_ireset_q <= reg_ndac_ireset_rst;
    end else begin
      reg_ndac_ireset_q <= reg_ndac_ireset_wen ? dat_i[6:0] : reg_ndac_ireset_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: en_hr_ireset address:8'h7
  logic reg_en_hr_ireset_wen;
  logic [0:0] reg_en_hr_ireset_q;
  logic [0:0] reg_en_hr_ireset_rst;

  assign reg_en_hr_ireset_wen = wen_i & (adr_i == 8'h7);

  assign reg_en_hr_ireset_rst[0:0] = 1'h0;

  assign cfg_rw_en_hr_ireset__en_hr_ireset = reg_en_hr_ireset_q[0:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_en_hr_ireset_q <= reg_en_hr_ireset_rst;
    end else begin
      reg_en_hr_ireset_q <= reg_en_hr_ireset_wen ? dat_i[0:0] : reg_en_hr_ireset_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_idb address:8'h8
  logic reg_ndac_idb_wen;
  logic [6:0] reg_ndac_idb_q;
  logic [6:0] reg_ndac_idb_rst;

  assign reg_ndac_idb_wen = wen_i & (adr_i == 8'h8);

  assign reg_ndac_idb_rst[6:0] = 7'h0;

  assign cfg_rw_ndac_idb__ndac_idb = reg_ndac_idb_q[6:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_ndac_idb_q <= reg_ndac_idb_rst;
    end else begin
      reg_ndac_idb_q <= reg_ndac_idb_wen ? dat_i[6:0] : reg_ndac_idb_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_vs address:8'h9
  logic reg_ndac_vs_wen;
  logic [6:0] reg_ndac_vs_q;
  logic [6:0] reg_ndac_vs_rst;

  assign reg_ndac_vs_wen = wen_i & (adr_i == 8'h9);

  assign reg_ndac_vs_rst[6:0] = 7'h0;

  assign cfg_rw_ndac_vs__ndac_vs = reg_ndac_vs_q[6:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_ndac_vs_q <= reg_ndac_vs_rst;
    end else begin
      reg_ndac_vs_q <= reg_ndac_vs_wen ? dat_i[6:0] : reg_ndac_vs_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_vcasb address:8'ha
  logic reg_ndac_vcasb_wen;
  logic [8:0] reg_ndac_vcasb_q;
  logic [8:0] reg_ndac_vcasb_rst;

  assign reg_ndac_vcasb_wen = wen_i & (adr_i == 8'ha);

  assign reg_ndac_vcasb_rst[8:0] = 9'h0;

  assign cfg_rw_ndac_vcasb__ndac_vcasb = reg_ndac_vcasb_q[8:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_ndac_vcasb_q <= reg_ndac_vcasb_rst;
    end else begin
      reg_ndac_vcasb_q <= reg_ndac_vcasb_wen ? dat_i[8:0] : reg_ndac_vcasb_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_vpulseh address:8'hb
  logic reg_ndac_vpulseh_wen;
  logic [8:0] reg_ndac_vpulseh_q;
  logic [8:0] reg_ndac_vpulseh_rst;

  assign reg_ndac_vpulseh_wen = wen_i & (adr_i == 8'hb);

  assign reg_ndac_vpulseh_rst[8:0] = 9'h0;

  assign cfg_rw_ndac_vpulseh__ndac_vpulseh = reg_ndac_vpulseh_q[8:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_ndac_vpulseh_q <= reg_ndac_vpulseh_rst;
    end else begin
      reg_ndac_vpulseh_q <= reg_ndac_vpulseh_wen ? dat_i[8:0] : reg_ndac_vpulseh_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: en_amp_pwr_boost address:8'hc
  logic reg_en_amp_pwr_boost_wen;
  logic [0:0] reg_en_amp_pwr_boost_q;
  logic [0:0] reg_en_amp_pwr_boost_rst;

  assign reg_en_amp_pwr_boost_wen = wen_i & (adr_i == 8'hc);

  assign reg_en_amp_pwr_boost_rst[0:0] = 1'h0;

  assign cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost = reg_en_amp_pwr_boost_q[0:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_en_amp_pwr_boost_q <= reg_en_amp_pwr_boost_rst;
    end else begin
      reg_en_amp_pwr_boost_q <= reg_en_amp_pwr_boost_wen ? dat_i[0:0] : reg_en_amp_pwr_boost_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: mon_tile_sel address:8'hd
  logic reg_mon_tile_sel_wen;
  logic [0:0] reg_mon_tile_sel_q;
  logic [0:0] reg_mon_tile_sel_rst;

  assign reg_mon_tile_sel_wen = wen_i & (adr_i == 8'hd);

  assign reg_mon_tile_sel_rst[0:0] = 1'h0;

  assign cfg_rw_mon_tile_sel__mon_tile_sel = reg_mon_tile_sel_q[0:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_mon_tile_sel_q <= reg_mon_tile_sel_rst;
    end else begin
      reg_mon_tile_sel_q <= reg_mon_tile_sel_wen ? dat_i[0:0] : reg_mon_tile_sel_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: mon_curr_sel address:8'he
  logic reg_mon_curr_sel_wen;
  logic [4:0] reg_mon_curr_sel_q;
  logic [4:0] reg_mon_curr_sel_rst;

  assign reg_mon_curr_sel_wen = wen_i & (adr_i == 8'he);

  assign reg_mon_curr_sel_rst[4:0] = 5'h0;

  assign cfg_rw_mon_curr_sel__mon_curr_sel = reg_mon_curr_sel_q[4:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_mon_curr_sel_q <= reg_mon_curr_sel_rst;
    end else begin
      reg_mon_curr_sel_q <= reg_mon_curr_sel_wen ? dat_i[4:0] : reg_mon_curr_sel_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: mon_volt_sel address:8'hf
  logic reg_mon_volt_sel_wen;
  logic [8:0] reg_mon_volt_sel_q;
  logic [8:0] reg_mon_volt_sel_rst;

  assign reg_mon_volt_sel_wen = wen_i & (adr_i == 8'hf);

  assign reg_mon_volt_sel_rst[8:0] = 9'h0;

  assign cfg_rw_mon_volt_sel__mon_volt_sel = reg_mon_volt_sel_q[8:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_mon_volt_sel_q <= reg_mon_volt_sel_rst;
    end else begin
      reg_mon_volt_sel_q <= reg_mon_volt_sel_wen ? dat_i[8:0] : reg_mon_volt_sel_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: integration_window_readout address:8'h2
  logic [15:0] reg_integration_window_readout_q;
  assign reg_integration_window_readout_q[15:0] = cfg_ro_integration_window_readout__intg_window_counter;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      8'h0: data_read_mux = {15'h0, reg_readout_config_q};
      8'h1: data_read_mux = reg_integration_window_config_q;
      8'h2: data_read_mux = reg_integration_window_readout_q;
      8'h3: data_read_mux = {6'h0, reg_bgr_set_q};
      8'h4: data_read_mux = {8'h0, reg_bgr_dac_q};
      8'h5: data_read_mux = {9'h0, reg_ndac_ibias_q};
      8'h6: data_read_mux = {9'h0, reg_ndac_ireset_q};
      8'h7: data_read_mux = {15'h0, reg_en_hr_ireset_q};
      8'h8: data_read_mux = {9'h0, reg_ndac_idb_q};
      8'h9: data_read_mux = {9'h0, reg_ndac_vs_q};
      8'ha: data_read_mux = {7'h0, reg_ndac_vcasb_q};
      8'hb: data_read_mux = {7'h0, reg_ndac_vpulseh_q};
      8'hc: data_read_mux = {15'h0, reg_en_amp_pwr_boost_q};
      8'hd: data_read_mux = {15'h0, reg_mon_tile_sel_q};
      8'he: data_read_mux = {11'h0, reg_mon_curr_sel_q};
      8'hf: data_read_mux = {7'h0, reg_mon_volt_sel_q};
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
