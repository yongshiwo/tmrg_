
//This is a generated file
module sc_tile_periphery_regs (

  output logic cfg_rw_readout_config__rru_mode,
  output logic cfg_rw_integration_window_config__intg_window_mode,
  output logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold,
  input  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter,
  input  logic [9:0] cfg_ro_bgr_set__bgr_set,
  input  logic [3:0] cfg_ro_bgr_dac__tune_curr,
  input  logic [3:0] cfg_ro_bgr_dac__tune_volt,
  input  logic [6:0] cfg_ro_ndac_ibias__ndac_ibias,
  input  logic [6:0] cfg_ro_ndac_ireset__ndac_ireset,
  input  logic cfg_ro_en_hr_ireset__en_hr_ireset,
  input  logic [6:0] cfg_ro_ndac_idb__ndac_idb,
  input  logic [6:0] cfg_ro_ndac_vs__ndac_vs,
  input  logic [8:0] cfg_ro_ndac_vcasb__ndac_vcasb,
  input  logic [8:0] cfg_ro_ndac_vpulseh__ndac_vpulseh,
  input  logic cfg_ro_en_amp_pwr_boost__en_amp_pwr_boost,
  input  logic cfg_ro_mon_tile_sel__mon_tile_sel,
  input  logic [4:0] cfg_ro_mon_curr_sel__mon_curr_sel,
  input  logic [8:0] cfg_ro_mon_volt_sel__mon_volt_sel,

  input  logic clk,
  input  logic rst,
  input  logic wen_i,
  input  logic [6:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: readout_config address:7'h0
  logic reg_readout_config_wen;
  logic [0:0] reg_readout_config_q;
  logic [0:0] reg_readout_config_rst;

  assign reg_readout_config_wen = wen_i & (adr_i == 7'h0);

  assign reg_readout_config_rst[0:0] = 1'h0;

  assign cfg_rw_readout_config__rru_mode = reg_readout_config_q[0:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_readout_config_q <= reg_readout_config_rst;
    end else begin
      reg_readout_config_q <= reg_readout_config_wen ? dat_i[0:0] : reg_readout_config_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: integration_window_config address:7'h1
  logic reg_integration_window_config_wen;
  logic [15:0] reg_integration_window_config_q;
  logic [15:0] reg_integration_window_config_rst;

  assign reg_integration_window_config_wen = wen_i & (adr_i == 7'h1);

  assign reg_integration_window_config_rst[0:0] = 1'h0;
  assign reg_integration_window_config_rst[15:1] = 15'h7f00;

  assign cfg_rw_integration_window_config__intg_window_mode = reg_integration_window_config_q[0:0];
  assign cfg_rw_integration_window_config__intg_window_gen_counter_threshold = reg_integration_window_config_q[15:1];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_integration_window_config_q <= reg_integration_window_config_rst;
    end else begin
      reg_integration_window_config_q <= reg_integration_window_config_wen ? dat_i[15:0] : reg_integration_window_config_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: integration_window_readout address:7'h2
  logic [15:0] reg_integration_window_readout_q;
  assign reg_integration_window_readout_q[15:0] = cfg_ro_integration_window_readout__intg_window_counter;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: bgr_set address:7'h3
  logic [9:0] reg_bgr_set_q;
  assign reg_bgr_set_q[9:0] = cfg_ro_bgr_set__bgr_set;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: bgr_dac address:7'h4
  logic [7:0] reg_bgr_dac_q;
  assign reg_bgr_dac_q[3:0] = cfg_ro_bgr_dac__tune_curr;
  assign reg_bgr_dac_q[7:4] = cfg_ro_bgr_dac__tune_volt;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_ibias address:7'h5
  logic [6:0] reg_ndac_ibias_q;
  assign reg_ndac_ibias_q[6:0] = cfg_ro_ndac_ibias__ndac_ibias;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_ireset address:7'h6
  logic [6:0] reg_ndac_ireset_q;
  assign reg_ndac_ireset_q[6:0] = cfg_ro_ndac_ireset__ndac_ireset;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: en_hr_ireset address:7'h7
  logic [0:0] reg_en_hr_ireset_q;
  assign reg_en_hr_ireset_q[0:0] = cfg_ro_en_hr_ireset__en_hr_ireset;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_idb address:7'h8
  logic [6:0] reg_ndac_idb_q;
  assign reg_ndac_idb_q[6:0] = cfg_ro_ndac_idb__ndac_idb;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_vs address:7'h9
  logic [6:0] reg_ndac_vs_q;
  assign reg_ndac_vs_q[6:0] = cfg_ro_ndac_vs__ndac_vs;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_vcasb address:7'ha
  logic [8:0] reg_ndac_vcasb_q;
  assign reg_ndac_vcasb_q[8:0] = cfg_ro_ndac_vcasb__ndac_vcasb;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ndac_vpulseh address:7'hb
  logic [8:0] reg_ndac_vpulseh_q;
  assign reg_ndac_vpulseh_q[8:0] = cfg_ro_ndac_vpulseh__ndac_vpulseh;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: en_amp_pwr_boost address:7'hc
  logic [0:0] reg_en_amp_pwr_boost_q;
  assign reg_en_amp_pwr_boost_q[0:0] = cfg_ro_en_amp_pwr_boost__en_amp_pwr_boost;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: mon_tile_sel address:7'hd
  logic [0:0] reg_mon_tile_sel_q;
  assign reg_mon_tile_sel_q[0:0] = cfg_ro_mon_tile_sel__mon_tile_sel;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: mon_curr_sel address:7'he
  logic [4:0] reg_mon_curr_sel_q;
  assign reg_mon_curr_sel_q[4:0] = cfg_ro_mon_curr_sel__mon_curr_sel;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: mon_volt_sel address:7'hf
  logic [8:0] reg_mon_volt_sel_q;
  assign reg_mon_volt_sel_q[8:0] = cfg_ro_mon_volt_sel__mon_volt_sel;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      7'h0: data_read_mux = {15'h0, reg_readout_config_q};
      7'h1: data_read_mux = reg_integration_window_config_q;
      7'h2: data_read_mux = reg_integration_window_readout_q;
      7'h3: data_read_mux = {6'h0, reg_bgr_set_q};
      7'h4: data_read_mux = {8'h0, reg_bgr_dac_q};
      7'h5: data_read_mux = {9'h0, reg_ndac_ibias_q};
      7'h6: data_read_mux = {9'h0, reg_ndac_ireset_q};
      7'h7: data_read_mux = {15'h0, reg_en_hr_ireset_q};
      7'h8: data_read_mux = {9'h0, reg_ndac_idb_q};
      7'h9: data_read_mux = {9'h0, reg_ndac_vs_q};
      7'ha: data_read_mux = {7'h0, reg_ndac_vcasb_q};
      7'hb: data_read_mux = {7'h0, reg_ndac_vpulseh_q};
      7'hc: data_read_mux = {15'h0, reg_en_amp_pwr_boost_q};
      7'hd: data_read_mux = {15'h0, reg_mon_tile_sel_q};
      7'he: data_read_mux = {11'h0, reg_mon_curr_sel_q};
      7'hf: data_read_mux = {7'h0, reg_mon_volt_sel_q};
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
