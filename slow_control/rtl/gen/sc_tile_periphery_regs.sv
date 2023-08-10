
//This is a generated file
module sc_tile_periphery_regs (

  output logic cfg_rw_clock_config__base_clk_rate,
  output logic cfg_rw_readout_config__rru_mode,
  output logic cfg_rw_integration_window_config__intg_window_mode,
  output logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold,
  input  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter,

  input  logic clk,
  input  logic rst,
  input  logic wen_i,
  input  logic [6:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: clock_config address:7'h0
  logic reg_clock_config_wen;
  logic [0:0] reg_clock_config_q;
  logic [0:0] reg_clock_config_rst;

  assign reg_clock_config_wen = wen_i & (adr_i == 7'h0);

  assign reg_clock_config_rst[0:0] = 1'h0;

  assign cfg_rw_clock_config__base_clk_rate = reg_clock_config_q[0:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_clock_config_q <= reg_clock_config_rst;
    end else begin
      reg_clock_config_q <= reg_clock_config_wen ? dat_i[0:0] : reg_clock_config_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: readout_config address:7'h1
  logic reg_readout_config_wen;
  logic [0:0] reg_readout_config_q;
  logic [0:0] reg_readout_config_rst;

  assign reg_readout_config_wen = wen_i & (adr_i == 7'h1);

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
  // Register: integration_window_config address:7'h2
  logic reg_integration_window_config_wen;
  logic [15:0] reg_integration_window_config_q;
  logic [15:0] reg_integration_window_config_rst;

  assign reg_integration_window_config_wen = wen_i & (adr_i == 7'h2);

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
  // Register: integration_window_readout address:7'h3
  logic [15:0] reg_integration_window_readout_q;
  assign reg_integration_window_readout_q[15:0] = cfg_ro_integration_window_readout__intg_window_counter;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      7'h0: data_read_mux = {15'h0, reg_clock_config_q};
      7'h1: data_read_mux = {15'h0, reg_readout_config_q};
      7'h2: data_read_mux = reg_integration_window_config_q;
      7'h3: data_read_mux = reg_integration_window_readout_q;
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
