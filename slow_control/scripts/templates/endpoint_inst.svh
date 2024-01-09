<%
    pins = []
    pin_names = []
    for r in registers:
        for f in r["fields"]:
            if r["type"] == "rw":
                p_name = "cfg_rw_"+r["name"]+"__"+f["name"]
            elif r["type"] == "r":
                p_name = "cfg_ro_"+r["name"]+"__"+f["name"]
            elif r["type"] == "w":
                p_name = "cfg_wo_"+r["name"]+"__"+f["name"]

            if f["msb"] == f["lsb"]:
                p_type = "logic "
            else:
                p_type = "logic ["+str(f["msb"]-f["lsb"])+":0] "

            pins.append(p_type+p_name)
            pin_names.append(p_name)


%>
//This is a generated file

  logic [7:0] ${name}_endpoint_address;
  logic [7:0] ${name}_endpoint_bcast_address;
  logic       ${name}_endpoint_bcast_enable;
  logic       ${name}_endpoint_bcast_address_mask;
  logic       ${name}_clk;
  logic       ${name}_rst;
  logic       ${name}_wr;
  logic       ${name}_rd;
%for p in pins:
  ${p};
%endfor

  ${name}_endpoint ${name}_endpoint (
%for p in pin_names:
    .${p} (${p}),
%endfor
    .slow_control_endpoint_address_i            (${name}_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (${name}_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (${name}_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (${name}_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (${name}_clk),
    .slow_control_rst_i                         (${name}_rst),
    .slow_control_wr_i                          (${name}_wr),
    .slow_control_rd_o                          (${name}_rd)
  );
