
//This is a generated file
module pm_lec_regs (

  output logic [15:0] cfg_rw_dummy_rw_1__f,
  output logic [15:0] cfg_rw_dummy_rw_2__f,
  output logic [15:0] cfg_rw_dummy_rw_3__f,
  output logic [15:0] cfg_rw_dummy_rw_4__f,
  output logic [15:0] cfg_rw_dummy_rw_5__f,
  output logic [15:0] cfg_rw_dummy_rw_6__f,
  output logic [15:0] cfg_rw_dummy_rw_7__f,
  output logic [15:0] cfg_rw_dummy_rw_8__f,
  input  logic [15:0] cfg_ro_ro_1__f,
  input  logic [15:0] cfg_ro_ro_2__f,
  input  logic [15:0] cfg_ro_ro_3__f,
  input  logic [15:0] cfg_ro_ro_4__f,
  input  logic [15:0] cfg_ro_ro_5__f,
  input  logic [15:0] cfg_ro_ro_6__f,
  input  logic [15:0] cfg_ro_ro_7__f,
  input  logic [15:0] cfg_ro_ro_8__f,

  input  logic clk_i,
  input  logic rst_i,
  input  logic wen_i,
  input  logic [7:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_1 address:8'h0
  logic reg_dummy_rw_1_wen;
  logic [15:0] reg_dummy_rw_1_q;
  logic [15:0] reg_dummy_rw_1_rst;

  assign reg_dummy_rw_1_wen = wen_i & (adr_i == 8'h0);

  assign reg_dummy_rw_1_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_1__f = reg_dummy_rw_1_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_1_q <= reg_dummy_rw_1_rst;
    end else begin
      reg_dummy_rw_1_q <= reg_dummy_rw_1_wen ? dat_i[15:0] : reg_dummy_rw_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_2 address:8'h1
  logic reg_dummy_rw_2_wen;
  logic [15:0] reg_dummy_rw_2_q;
  logic [15:0] reg_dummy_rw_2_rst;

  assign reg_dummy_rw_2_wen = wen_i & (adr_i == 8'h1);

  assign reg_dummy_rw_2_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_2__f = reg_dummy_rw_2_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_2_q <= reg_dummy_rw_2_rst;
    end else begin
      reg_dummy_rw_2_q <= reg_dummy_rw_2_wen ? dat_i[15:0] : reg_dummy_rw_2_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_3 address:8'h2
  logic reg_dummy_rw_3_wen;
  logic [15:0] reg_dummy_rw_3_q;
  logic [15:0] reg_dummy_rw_3_rst;

  assign reg_dummy_rw_3_wen = wen_i & (adr_i == 8'h2);

  assign reg_dummy_rw_3_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_3__f = reg_dummy_rw_3_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_3_q <= reg_dummy_rw_3_rst;
    end else begin
      reg_dummy_rw_3_q <= reg_dummy_rw_3_wen ? dat_i[15:0] : reg_dummy_rw_3_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_4 address:8'h3
  logic reg_dummy_rw_4_wen;
  logic [15:0] reg_dummy_rw_4_q;
  logic [15:0] reg_dummy_rw_4_rst;

  assign reg_dummy_rw_4_wen = wen_i & (adr_i == 8'h3);

  assign reg_dummy_rw_4_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_4__f = reg_dummy_rw_4_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_4_q <= reg_dummy_rw_4_rst;
    end else begin
      reg_dummy_rw_4_q <= reg_dummy_rw_4_wen ? dat_i[15:0] : reg_dummy_rw_4_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_5 address:8'h4
  logic reg_dummy_rw_5_wen;
  logic [15:0] reg_dummy_rw_5_q;
  logic [15:0] reg_dummy_rw_5_rst;

  assign reg_dummy_rw_5_wen = wen_i & (adr_i == 8'h4);

  assign reg_dummy_rw_5_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_5__f = reg_dummy_rw_5_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_5_q <= reg_dummy_rw_5_rst;
    end else begin
      reg_dummy_rw_5_q <= reg_dummy_rw_5_wen ? dat_i[15:0] : reg_dummy_rw_5_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_6 address:8'h5
  logic reg_dummy_rw_6_wen;
  logic [15:0] reg_dummy_rw_6_q;
  logic [15:0] reg_dummy_rw_6_rst;

  assign reg_dummy_rw_6_wen = wen_i & (adr_i == 8'h5);

  assign reg_dummy_rw_6_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_6__f = reg_dummy_rw_6_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_6_q <= reg_dummy_rw_6_rst;
    end else begin
      reg_dummy_rw_6_q <= reg_dummy_rw_6_wen ? dat_i[15:0] : reg_dummy_rw_6_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_7 address:8'h6
  logic reg_dummy_rw_7_wen;
  logic [15:0] reg_dummy_rw_7_q;
  logic [15:0] reg_dummy_rw_7_rst;

  assign reg_dummy_rw_7_wen = wen_i & (adr_i == 8'h6);

  assign reg_dummy_rw_7_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_7__f = reg_dummy_rw_7_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_7_q <= reg_dummy_rw_7_rst;
    end else begin
      reg_dummy_rw_7_q <= reg_dummy_rw_7_wen ? dat_i[15:0] : reg_dummy_rw_7_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: dummy_rw_8 address:8'h7
  logic reg_dummy_rw_8_wen;
  logic [15:0] reg_dummy_rw_8_q;
  logic [15:0] reg_dummy_rw_8_rst;

  assign reg_dummy_rw_8_wen = wen_i & (adr_i == 8'h7);

  assign reg_dummy_rw_8_rst[15:0] = 16'h0;

  assign cfg_rw_dummy_rw_8__f = reg_dummy_rw_8_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_dummy_rw_8_q <= reg_dummy_rw_8_rst;
    end else begin
      reg_dummy_rw_8_q <= reg_dummy_rw_8_wen ? dat_i[15:0] : reg_dummy_rw_8_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_1 address:8'h8
  logic [15:0] reg_ro_1_q;
  assign reg_ro_1_q[15:0] = cfg_ro_ro_1__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_2 address:8'h9
  logic [15:0] reg_ro_2_q;
  assign reg_ro_2_q[15:0] = cfg_ro_ro_2__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_3 address:8'ha
  logic [15:0] reg_ro_3_q;
  assign reg_ro_3_q[15:0] = cfg_ro_ro_3__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_4 address:8'hb
  logic [15:0] reg_ro_4_q;
  assign reg_ro_4_q[15:0] = cfg_ro_ro_4__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_5 address:8'hc
  logic [15:0] reg_ro_5_q;
  assign reg_ro_5_q[15:0] = cfg_ro_ro_5__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_6 address:8'hd
  logic [15:0] reg_ro_6_q;
  assign reg_ro_6_q[15:0] = cfg_ro_ro_6__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_7 address:8'he
  logic [15:0] reg_ro_7_q;
  assign reg_ro_7_q[15:0] = cfg_ro_ro_7__f;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: ro_8 address:8'hf
  logic [15:0] reg_ro_8_q;
  assign reg_ro_8_q[15:0] = cfg_ro_ro_8__f;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      8'h0: data_read_mux = reg_dummy_rw_1_q;
      8'h1: data_read_mux = reg_dummy_rw_2_q;
      8'h2: data_read_mux = reg_dummy_rw_3_q;
      8'h3: data_read_mux = reg_dummy_rw_4_q;
      8'h4: data_read_mux = reg_dummy_rw_5_q;
      8'h5: data_read_mux = reg_dummy_rw_6_q;
      8'h6: data_read_mux = reg_dummy_rw_7_q;
      8'h7: data_read_mux = reg_dummy_rw_8_q;
      8'h8: data_read_mux = reg_ro_1_q;
      8'h9: data_read_mux = reg_ro_2_q;
      8'ha: data_read_mux = reg_ro_3_q;
      8'hb: data_read_mux = reg_ro_4_q;
      8'hc: data_read_mux = reg_ro_5_q;
      8'hd: data_read_mux = reg_ro_6_q;
      8'he: data_read_mux = reg_ro_7_q;
      8'hf: data_read_mux = reg_ro_8_q;
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
