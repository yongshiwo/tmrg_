<%
    module_name = name+"_regs"
    pins = []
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


%>
//This is a generated file
module ${module_name} (

%for p in pins:
  ${p},
%endfor

  input  logic clk_i,
  input  logic rst_i,
  input  logic wen_i,
  input  logic [${addr_w-1}:0] adr_i,
  input  logic [${data_w-1}:0] dat_i,
  output logic [${data_w-1}:0] dat_o
);

%for r in registers:
 %if r["type"] == "rw":
  ////////////////////////////////////////////////////////////////////////////
  // Register: ${r["name"]} address:${addr_w}'h${"{:x}".format(r["addr"])}
  logic reg_${r["name"]}_wen;
  logic [${r["width"]-1}:0] reg_${r["name"]}_q;
  logic [${r["width"]-1}:0] reg_${r["name"]}_rst;

  assign reg_${r["name"]}_wen = wen_i & (adr_i == ${addr_w}'h${"{:x}".format(r["addr"])});

 %for f in r["fields"]:
  assign reg_${r["name"]}_rst[${f["msb"]}:${f["lsb"]}] = ${f["msb"]-f["lsb"]+1}'h${"{:x}".format(f["reset"])};
 %endfor

 %for f in r["fields"]:
  assign cfg_rw_${r["name"]}__${f["name"]} = reg_${r["name"]}_q[${f["msb"]}:${f["lsb"]}];
 %endfor

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_${r["name"]}_q <= reg_${r["name"]}_rst;
    end else begin
      reg_${r["name"]}_q <= reg_${r["name"]}_wen ? dat_i[${r["width"]-1}:0] : reg_${r["name"]}_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

 %endif
%endfor

%for r in registers:
 %if r["type"] == "r":
  ////////////////////////////////////////////////////////////////////////////
  // Register: ${r["name"]} address:${addr_w}'h${"{:x}".format(r["addr"])}
  logic [${r["width"]-1}:0] reg_${r["name"]}_q;
 %for f in r["fields"]:
  assign reg_${r["name"]}_q[${f["msb"]}:${f["lsb"]}] = cfg_ro_${r["name"]}__${f["name"]};
 %endfor
  ////////////////////////////////////////////////////////////////////////////

 %endif
%endfor

  // Readout multiplexer
  logic [${data_w-1}:0] data_read_mux;
  always @(*)
    case (adr_i)
    %for r in registers:
     %if data_w == r["width"]:
      ${addr_w}'h${"{:x}".format(r["addr"])}: data_read_mux = reg_${r["name"]}_q;
     %else:
      ${addr_w}'h${"{:x}".format(r["addr"])}: data_read_mux = {${data_w-r["width"]}'h0, reg_${r["name"]}_q};
     %endif
    %endfor
      default: data_read_mux = ${data_w}'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
