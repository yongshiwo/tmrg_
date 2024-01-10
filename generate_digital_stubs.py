#!/usr/bin/env python3

"""Create stubs"""

import os
from string import Template
import shutil
import subprocess

# pylint: disable=line-too-long
# pylint: disable=unspecified-encoding

PREFIX = "tmake_tpsco65isc/tpsc65isc_stub/"

filenames = [
    # 12T_LVT
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/verilog_see/sc_12T_LVT.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/verilog_see/sc_12T_LVT_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/ccs/ccs_sc_12T_LVT_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/ccs/ccs_sc_12T_LVT_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/ccs/ccs_sc_12T_LVT_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/ccs/ccs_sc_12T_LVT_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/ccs/ccs_sc_12T_LVT_SKEW2.lib",
    # 12T_SLVT
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/verilog_see/sc_12T_SLVT.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/verilog_see/sc_12T_SLVT_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/ccs/ccs_sc_12T_SLVT_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/ccs/ccs_sc_12T_SLVT_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/ccs/ccs_sc_12T_SLVT_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/ccs/ccs_sc_12T_SLVT_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_SLVT/real_TPS65ISC_STD_12T_1P2V_SLVT/ccs/ccs_sc_12T_SLVT_SKEW2.lib",
    # 13T_LVT
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/verilog_see/sc_LVT.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/verilog_see/sc_LVT_primitives.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/nldm_libs/sc_LVT_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/nldm_libs/sc_LVT_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/nldm_libs/sc_LVT_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/nldm_libs/sc_LVT_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_lvt/nldm_libs/sc_LVT_SKEW2.lib",
    # 13T_SLVT
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/verilog_see/sc_SLVT.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/verilog_see/sc_SLVT_primitives.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/nldm_libs/sc_SLVT_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/nldm_libs/sc_SLVT_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/nldm_libs/sc_SLVT_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/nldm_libs/sc_SLVT_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65isc_std_13t_slvt/nldm_libs/sc_SLVT_SKEW2.lib",
    # DFM_13T_LVT
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog_see/ccs_13T_DFM_LVT_.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog_see/ccs_13T_DFM_LVT__udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/liberty/ccs_13T_DFM_LVT_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/liberty/ccs_13T_DFM_LVT_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/liberty/ccs_13T_DFM_LVT_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/liberty/ccs_13T_DFM_LVT_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/liberty/ccs_13T_DFM_LVT_SKEW2.lib",
    # 8T_LVT
    "CERN_MIC_TJ65_COMMON/cdslibs/CERN_STD_8T_1P2V_LVT/verilog/CERN_STD_8T_1P2V_LVT.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/CERN_STD_8T_1P2V_LVT/ccs/ccs_CERN_STD_8T_1P2V_LVT_MIN_PWELL_0.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/CERN_STD_8T_1P2V_LVT/ccs/ccs_CERN_STD_8T_1P2V_LVT_TYP_PWELL_0.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/CERN_STD_8T_1P2V_LVT/ccs/ccs_CERN_STD_8T_1P2V_LVT_MAX_PWELL_0.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/CERN_STD_8T_1P2V_LVT/ccs/ccs_CERN_STD_8T_1P2V_LVT_SKEW1_PWELL_0.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/CERN_STD_8T_1P2V_LVT/ccs/ccs_CERN_STD_8T_1P2V_LVT_SKEW2_PWELL_0.lib",
    # 22T_33V
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65fs390isc/real_tps65fs390isc/lib/verilog/tps65fs390isc_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65fs390isc/real_tps65fs390isc/lib/verilog/tps65fs390isc.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65fs390isc/real_tps65fs390isc/lib/liberty/tps65fs390isc_ff_3p6v_m40c.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65fs390isc/real_tps65fs390isc/lib/liberty/tps65fs390isc_tt_3p3v_25c.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/tps65fs390isc/real_tps65fs390isc/lib/liberty/tps65fs390isc_ss_3p0v_125c.lib",
    # W60_4M_18V
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/verilog/io_W60.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/verilog/io_W60_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/nldm/io_W60_1p8v_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/nldm/io_W60_1p8v_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/nldm/io_W60_1p8v_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/nldm/io_W60_1p8v_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/nldm/io_W60_1p8v_SKEW2.lib",
    # W60_4M_33V
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/verilog/io_W60.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/verilog/io_W60_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/nldm/io_W60_3p3v_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/nldm/io_W60_3p3v_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/nldm/io_W60_3p3v_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/nldm/io_W60_3p3v_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/nldm/io_W60_3p3v_SKEW2.lib",
    # W60_6M2Y_18V
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/verilog/io_W60_NP_6M2Y_33V.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/verilog/io_W60_NP_6M2Y_33V_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/verilog/io_W60_NP_6M2Y_33V_pg.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/nldm/io_W60_NP_1p8v_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/nldm/io_W60_NP_1p8v_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/nldm/io_W60_NP_1p8v_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/nldm/io_W60_NP_1p8v_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/nldm/io_W60_NP_1p8v_SKEW2.lib",
    # W60_6M2Y_33V
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/verilog/io_W60_NP_6M2Y_33V.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/verilog/io_W60_NP_6M2Y_33V_udp.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/verilog/io_W60_NP_6M2Y_33V_pg.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/nldm/io_W60_NP_3p3v_MIN.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/nldm/io_W60_NP_3p3v_TYP.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/nldm/io_W60_NP_3p3v_MAX.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/nldm/io_W60_NP_3p3v_SKEW1.lib",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/nldm/io_W60_NP_3p3v_SKEW2.lib",
]

shutil.rmtree(PREFIX)
for filename in filenames:
    os.makedirs(os.path.dirname(PREFIX + filename), exist_ok=True)
    os.mknod(PREFIX + filename)

cell_templates = []

for filename, cellname_prefix in [
    [
        "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/verilog_see/sc_12T_LVT.v",
        "S2C",
    ],
    [
        "CERN_MIC_TJ65_COMMON/cdslibs/STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog_see/ccs_13T_DFM_LVT_.v",
        "DFM",
    ],
]:
    cell_templates.append(
        {
            "filename": filename,
            "data": Template(
                """
// verilog_lint: waive-start module-filename
`timescale 1ps/1ps
module ${cellname_prefix}GCLRD1(GCK, CK, E);
  input CK, E;
  output GCK;
  // tmrg translate off
  reg E_LATCH;
  always @(negedge CK) E_LATCH <= #1 E;
  assign GCK = CK&E_LATCH;
  // tmrg translate on
endmodule
module ${cellname_prefix}GCLRD4(GCK, CK, E);
  input CK, E;
  output GCK;
  // tmrg translate off
  reg E_LATCH;
  always @(negedge CK) E_LATCH <= #1 E;
  assign GCK = CK&E_LATCH;
  // tmrg translate on
endmodule
module ${cellname_prefix}TIEL(ZN);
  output ZN;
  // tmrg translate off
  assign ZN = 1'b0;
  // tmrg translate on
endmodule
module ${cellname_prefix}BUFD16(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module ${cellname_prefix}BUFD16A(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module ${cellname_prefix}CLKBUFD16(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module ${cellname_prefix}CLKBUFD16A(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module ${cellname_prefix}CLKBUFD4(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module ${cellname_prefix}DFFRHQD4(CK, D, RN, Q);
  input CK, D, RN;
  output Q;
  // tmrg translate off
  reg D_LATCH;
  always @(posedge CK or negedge RN) begin
    if(!RN)
      D_LATCH <= 0;
    else
      D_LATCH <= D;
  end
    assign Q = D_LATCH;
  // tmrg translate on
endmodule
module ${cellname_prefix}DL01D1(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module ${cellname_prefix}DL02D1(A, Y);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule"""
            ).substitute({"cellname_prefix": cellname_prefix}),
        }
    )

for filename in [
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_18V_LIB/verilog/io_W60.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_4M_33V_LIB/verilog/io_W60.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/verilog/io_W60_NP_6M2Y_33V.v",
    "CERN_MIC_TJ65_COMMON/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_33V_LIB/verilog/io_W60_NP_6M2Y_33V.v",
]:

    cell_templates.append(
        {
            "filename": filename,
            "data": """
// verilog_lint: waive-start module-filename
`timescale 1ps/1ps
module IO_BANDS4B_W60_ISC( PAD, IN, OEN, IEN, OUT );
input IEN, IN, OEN;
inout PAD;
output OUT;
  // tmrg translate off
  assign PAD = OEN ? IN&OEN : 1'bz;
  assign OUT = PAD & IEN;
  // tmrg translate on
endmodule

module IO_BANDS8B_W60_ISC( PAD, IN, OEN, IEN, OUT );
input IEN, IN, OEN;
inout PAD;
output OUT;
  // tmrg translate off
  assign PAD = OEN ? IN&OEN : 1'bz;
  assign OUT = PAD & IEN;
  // tmrg translate on
endmodule

module IO_AIOAC_LOWC_W60_ISC(PAD_AIO, AIO);
inout PAD_AIO;
inout AIO;
assign AIO = PAD_AIO;
endmodule""",
        }
    )

for cell_template in cell_templates:
    with open(PREFIX + cell_template["filename"], "a") as f_write:
        f_write.write(cell_template["data"])
    f_write.close()

for filename in filenames:
    cmd_ = "pre-commit run verible-format --files " + PREFIX + filename
    subprocess.run(
        cmd_.split(),
        stdout=subprocess.PIPE,
        shell=False,
        check=False,
    )
