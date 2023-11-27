<%
    module_name = name+"_endpoint"
    pins = []
    pin_names = []
    for r in registers:
        for f in r["fields"]:
            if r["type"] == "rw":
                p_dir  = "output "
                p_name = "cfg_rw_"+r["name"]+"__"+f["name"]
            elif r["type"] == "r":
                p_dir  = "input  "
                p_name = "cfg_ro_"+r["name"]+"__"+f["name"]
            elif r["type"] == "w":
                p_dir  = "output "
                p_name = "cfg_wo_"+r["name"]+"__"+f["name"]

            if f["msb"] == f["lsb"]:
                p_type = "logic "
            else:
                p_type = "logic ["+str(f["msb"]-f["lsb"])+":0] "

            pins.append(p_dir+p_type+p_name)
            pin_names.append(p_name)


%>
//This is a generated file
module ${module_name} (

%for p in pins:
  ${p},
%endfor

  input  logic [8:0] slow_control_address_i, //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
  input  logic [8:0] slow_control_bcast_address_i,
  input  logic slow_control_bcast_enable_i,  //If 0 then endpoint doesn't participate in broadcast
  input  logic slow_control_clk_i,
  input  logic slow_control_rst_i,
  input  logic slow_control_wr_i,
  output logic slow_control_rd_o
);


  ////////////////////////////////////////////////////////////////////////////
  // slow_control_serdes
  logic rf_wen_i;
  logic [${addr_w-1}:0] rf_adr_i;
  logic [${data_w-1}:0] rf_dat_i;
  logic [${data_w-1}:0] rf_dat_o;

  slow_control_serdes #(
    .ADDR_W (${addr_w}),
    .DATA_W (${data_w})
  ) serdes (
    .clk_i            (slow_control_clk_i),
    .rst_i            (slow_control_rst_i),
    .address_i        (slow_control_address_i),
    .bcast_address_i  (slow_control_bcast_address_i),
    .bcast_enable_i   (slow_control_bcast_enable_i),
    .wr_i             (slow_control_wr_i),
    .rd_o             (slow_control_rd_o),
    .rf_wen_o         (rf_wen_i),
    .rf_addr_o        (rf_adr_i),
    .rf_wdata_o       (rf_dat_i),
    .rf_rdata_i       (rf_dat_o)
  );

  ////////////////////////////////////////////////////////////////////////////
  // register file
  ${name}_regs register_file (
%for p in pin_names:
    .${p} (${p}),
%endfor
    .clk_i    (slow_control_clk_i),
    .rst_i    (slow_control_rst_i),
    .wen_i  (rf_wen_i),
    .adr_i  (rf_adr_i),
    .dat_i  (rf_dat_i),
    .dat_o  (rf_dat_o)
  );


endmodule
