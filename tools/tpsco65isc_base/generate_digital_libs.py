#!/usr/bin/env python

"""
This script modifies the foundry's standard cell library to enable SEE injection
The modified files are stored in SOS
This is typically ran from CERN cluster
Might be necessary to unpack and repack the SOS pack

Python script to generate the TPSCO65ISC digital libraries.
    The following libraries have see injection support:
       - TPS65ISC_STD_12T_1P2V_LVT
       - TPS65ISC_STD_12T_1P2V_SLVT
       - 13t dfm
"""

import logging
import os
from string import Template
import subprocess
import traceback

# pylint: disable=line-too-long, too-many-locals, too-few-public-methods


class GenerateDigitalLibs:
    """Class GenerateDigitalLibs"""

    def __init__(self):
        """Class init"""

        self.templates = {
            "banner": Template(
                """/****************************************************************************************************
 *                                ! THIS FILE WAS AUTO-GENERATED !
 *                                   ! DO NOT EDIT IT MANUALLY !
 *
 *  This IP block is free for HEP experiments and other scientific research
 *  purposes. Commercial exploitation of a chip containing the IP is not
 *  permitted.  You can not redistribute the IP without written permission
 *  from the authors. Any modifications of the IP have to be communicated back
 *  to the authors. The use of the IP should be acknowledged in publications,
 *  public presentations, user manual, and other documents.
 *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
 *  FOR A PARTICULAR PURPOSE.
 *
 * user            : $user
 * host            : $host
 * date            : $date
 *
 * script git hash : $script_git_hash
 * script md5      : $script_md5
 *
 * src file        : $src_file
 * src md5         : $src_md5
 *
 ****************************************************************************************************/

"""
            ),
            "dff_macro_defines": """
`ifndef DFFINITTIME
  `define DFFINITTIME       10
`endif
`ifndef DFFMETATIME
  `define DFFMETATIME     0
`endif
`ifndef DFFMETAINITTIME
  `define DFFMETAINITTIME 0
`endif
// Metastability and initial condition macros
`define dff_random_bit ({$urandom}%2)
`define dff_random_init_macro(setwire,clrwire) \\
  reg bitinit;                  \\
  initial                       \\
    begin                       \\
      bitinit=`dff_random_bit;  \\
      `ifdef DFFINITDISPLAY\\
        $display("[%10.1f] Setting initial value for instance %m to %0d during %2.1f ns",$time,bitinit, `DFFINITTIME);\\
      `endif\\
      if (bitinit)              \\
        begin                   \\
                force setwire = 1;      \\
                force clrwire = 0; \\
          #(0.1);               \\
          #(`DFFINITTIME)    \\
                release setwire;      \\
                release clrwire; \\
            end                     \\
      else                      \\
        begin                   \\
                force clrwire = 0;      \\
                force setwire = 1; \\
          #(0.1);               \\
          #(`DFFINITTIME)    \\
                release clrwire;      \\
                release setwire; \\
            end                     \\
    end
`define dff_random_meta_macro(setwire,clrwire) \\
  reg bitmeta;                  \\
  always @(N)    \\
    begin                       \\
      bitmeta=`dff_random_bit;  \\
      `ifdef DFFMETADISPLAY\\
        $display("[%10.1f] Timing violation in %m. Setting output value to %0d",$time,bitinit);     \\
      `endif\\
      # `DFFMETATIME;           \\
      if (bitmeta)              \\
        begin                   \\
                force setwire=1;      \\
          #(0.1);               \\
          #(`DFFMETAINITTIME);               \\
                release setwire;      \\
            end                     \\
      else                      \\
        begin                   \\
                force clrwire=1;      \\
          #(0.1);               \\
          #(`DFFMETAINITTIME);               \\
                release clrwire;      \\
            end                     \\
    end
""",
            "modules_replace": {
                "UDP_tt_1p2v_27c_MGM_N_IQ_FF_UDP": """
`timescale 1ns/1ps
`celldefine
module UDP_tt_1p2v_27c_MGM_N_IQ_FF_UDP_wrapper( Q, C, P, CK, D, PWR, GND, N );
    output Q;
    input C, P, CK, D, N, PWR, GND;
    // ///////////////////////////////////////////////////////////////////////////
    reg R_see;  pulldown (R_see);
    reg S_see;  pulldown (S_see);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_init; pulldown (R_init);
    reg S_init; pulldown (S_init);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_meta; pulldown (R_meta);
    reg S_meta; pulldown (S_meta);
    // ///////////////////////////////////////////////////////////////////////////
    or  r_or ( R_i, R_see, R_init, R_meta, C);
    or  s_or ( S_i, S_see, S_init, S_meta, P);
    // ///////////////////////////////////////////////////////////////////////////
    `dff_random_init_macro(S_init, R_init)
    `dff_random_meta_macro(S_meta, R_meta)
    // ///////////////////////////////////////////////////////////////////////////
    UDP_tt_1p2v_27c_MGM_N_IQ_FF_UDP( Q, R_i, S_i, CK, D, PWR, GND, N );
    // ///////////////////////////////////////////////////////////////////////////
endmodule
`endcelldefine
""",
                "UDP_tt_1p2v_27c_MGM_HN_IQ_FF_UDP": """
`timescale 1ns/1ps
`celldefine
module UDP_tt_1p2v_27c_MGM_HN_IQ_FF_UDP_wrapper( Q, C, P, CK, D, PWR, GND, N );
    output Q;
    input C, P, CK, D, N, PWR, GND;
    // ///////////////////////////////////////////////////////////////////////////
    reg R_see;  pulldown (R_see);
    reg S_see;  pulldown (S_see);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_init; pulldown (R_init);
    reg S_init; pulldown (S_init);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_meta; pulldown (R_meta);
    reg S_meta; pulldown (S_meta);
    // ///////////////////////////////////////////////////////////////////////////
    or  r_or ( R_i, R_see, R_init, R_meta, C);
    or  s_or ( S_i, S_see, S_init, S_meta, P);
    // ///////////////////////////////////////////////////////////////////////////
    `dff_random_init_macro(S_init, R_init)
    `dff_random_meta_macro(S_meta, R_meta)
    // ///////////////////////////////////////////////////////////////////////////
    UDP_tt_1p2v_27c_MGM_HN_IQ_FF_UDP( Q, R_i, S_i, CK, D, PWR, GND, N );
    // ///////////////////////////////////////////////////////////////////////////
endmodule
`endcelldefine
""",
                "UDP_tt_1p2v_27c_MGM_N_IQ_LATCH_UDP": """
`timescale 1ns/1ps
`celldefine
module UDP_tt_1p2v_27c_MGM_N_IQ_LATCH_UDP_wrapper( Q, C, P, CK, D, PWR, GND, N );
    output Q;
    input C, P, CK, D, N, PWR, GND;
    // ///////////////////////////////////////////////////////////////////////////
    reg R_see;  pulldown (R_see);
    reg S_see;  pulldown (S_see);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_init; pulldown (R_init);
    reg S_init; pulldown (S_init);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_meta; pulldown (R_meta);
    reg S_meta; pulldown (S_meta);
    // ///////////////////////////////////////////////////////////////////////////
    or  r_or ( R_i, R_see, R_init, R_meta, C);
    or  s_or ( S_i, S_see, S_init, S_meta, P);
    // ///////////////////////////////////////////////////////////////////////////
    `dff_random_init_macro(S_init, R_init)
    `dff_random_meta_macro(S_meta, R_meta)
    // ///////////////////////////////////////////////////////////////////////////
    UDP_tt_1p2v_27c_MGM_N_IQ_LATCH_UDP( Q, R_i, S_i, CK, D, PWR, GND, N );
    // ///////////////////////////////////////////////////////////////////////////
endmodule
`endcelldefine
""",
                "UDP_tt_1p2v_27c_MGM_N_IQN_LATCH_UDP": """
`timescale 1ns/1ps
`celldefine
module UDP_tt_1p2v_27c_MGM_N_IQN_LATCH_UDP_wrapper( Q, C, P, CK, D, PWR, GND, N );
    output Q;
    input C, P, CK, D, N, PWR, GND;
    // ///////////////////////////////////////////////////////////////////////////
    reg R_see;  pulldown (R_see);
    reg S_see;  pulldown (S_see);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_init; pulldown (R_init);
    reg S_init; pulldown (S_init);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_meta; pulldown (R_meta);
    reg S_meta; pulldown (S_meta);
    // ///////////////////////////////////////////////////////////////////////////
    or  r_or ( R_i, R_see, R_init, R_meta, C);
    or  s_or ( S_i, S_see, S_init, S_meta, P);
    // ///////////////////////////////////////////////////////////////////////////
    `dff_random_init_macro(S_init, R_init)
    `dff_random_meta_macro(S_meta, R_meta)
    // ///////////////////////////////////////////////////////////////////////////
    UDP_tt_1p2v_27c_MGM_N_IQN_LATCH_UDP( Q, R_i, S_i, CK, D, PWR, GND, N );
    // ///////////////////////////////////////////////////////////////////////////
endmodule
`endcelldefine
""",
                "UDP_ccs_13T_DFM_LVT_TYP_verilog_lib_MGM_N_IQ_LATCH_UDP": """
`timescale 1ns/1ps
`celldefine
module UDP_ccs_13T_DFM_LVT_TYP_verilog_lib_MGM_N_IQ_LATCH_UDP_wrapper( Q, C, P, CK, D, N );
    output Q;
    input C, P, CK, D, N;
    // ///////////////////////////////////////////////////////////////////////////
    reg R_see;  pulldown (R_see);
    reg S_see;  pulldown (S_see);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_init; pulldown (R_init);
    reg S_init; pulldown (S_init);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_meta; pulldown (R_meta);
    reg S_meta; pulldown (S_meta);
    // ///////////////////////////////////////////////////////////////////////////
    or  r_or ( R_i, R_see, R_init, R_meta, C);
    or  s_or ( S_i, S_see, S_init, S_meta, P);
    // ///////////////////////////////////////////////////////////////////////////
    `dff_random_init_macro(S_init, R_init)
    `dff_random_meta_macro(S_meta, R_meta)
    // ///////////////////////////////////////////////////////////////////////////
    UDP_ccs_13T_DFM_LVT_TYP_verilog_lib_MGM_N_IQ_LATCH_UDP( Q, R_i, S_i, CK, D, N );
    // ///////////////////////////////////////////////////////////////////////////
endmodule
`endcelldefine
""",
                "UDP_ccs_13T_DFM_LVT_TYP_verilog_lib_MGM_N_IQN_LATCH_UDP": """
`timescale 1ns/1ps
`celldefine
module UDP_ccs_13T_DFM_LVT_TYP_verilog_lib_MGM_N_IQN_LATCH_UDP_wrapper( Q, C, P, CK, D, N );
    output Q;
    input C, P, CK, D, N;
    // ///////////////////////////////////////////////////////////////////////////
    reg R_see;  pulldown (R_see);
    reg S_see;  pulldown (S_see);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_init; pulldown (R_init);
    reg S_init; pulldown (S_init);
    // ///////////////////////////////////////////////////////////////////////////
    reg R_meta; pulldown (R_meta);
    reg S_meta; pulldown (S_meta);
    // ///////////////////////////////////////////////////////////////////////////
    or  r_or ( R_i, R_see, R_init, R_meta, C);
    or  s_or ( S_i, S_see, S_init, S_meta, P);
    // ///////////////////////////////////////////////////////////////////////////
    `dff_random_init_macro(S_init, R_init)
    `dff_random_meta_macro(S_meta, R_meta)
    // ///////////////////////////////////////////////////////////////////////////
    UDP_ccs_13T_DFM_LVT_TYP_verilog_lib_MGM_N_IQN_LATCH_UDP( Q, R_i, S_i, CK, D, N );
    // ///////////////////////////////////////////////////////////////////////////
endmodule
`endcelldefine
""",
            },
        }

    def insert_see_capabilities(self, fname_in, fname_out):
        """Function to insert see capabilities to stock TPSCO65ISC verilog libs"""
        modules_to_add = []
        idx = 0

        # create folder if it does not exit
        try:
            os.makedirs(os.path.dirname(fname_out))
        except FileExistsError:
            pass

        try:
            with open(fname_in, "r", encoding="utf-8") as in_fd, open(
                fname_out, "w", encoding="utf-8"
            ) as out_fd:
                current_date_time = (
                    subprocess.run(
                        ["date"], stdout=subprocess.PIPE, shell=False, check=False
                    )
                    .stdout.decode("utf-8")
                    .rstrip()
                )
                script_git_hash = (
                    subprocess.run(
                        "git hash-object generate_digital_libs.py".split(),
                        stdout=subprocess.PIPE,
                        shell=False,
                        check=False,
                    )
                    .stdout.decode("utf-8")
                    .rstrip()
                )
                script_md5 = (
                    subprocess.run(
                        "md5sum generate_digital_libs.py".split(),
                        stdout=subprocess.PIPE,
                        shell=False,
                        check=False,
                    )
                    .stdout.decode("utf-8")
                    .rstrip()
                    .split()[0]
                )
                src_md5 = (
                    subprocess.run(
                        ["md5sum", fname_in],
                        stdout=subprocess.PIPE,
                        shell=False,
                        check=False,
                    )
                    .stdout.decode("utf-8")
                    .rstrip()
                    .split()[0]
                )

                out_fd.write(
                    self.templates["banner"].substitute(
                        {
                            "user": os.getenv("USER"),
                            "host": os.getenv("HOST"),
                            "date": current_date_time,
                            "script_git_hash": script_git_hash,
                            "script_md5": script_md5,
                            "src_file": fname_in,
                            "src_md5": src_md5,
                        }
                    )
                )
                for line in in_fd:
                    line_str = line.strip()
                    for rpl_module in self.templates["modules_replace"]:
                        if line_str.startswith(rpl_module):
                            line = line.replace(
                                rpl_module, f"{rpl_module}_wrapper udp_wpr_inst_{idx}"
                            )
                            idx += 1
                            if rpl_module not in modules_to_add:
                                modules_to_add.append(rpl_module)
                            continue
                    out_fd.write(line)
                if modules_to_add:
                    out_fd.write(self.templates["dff_macro_defines"])
                    for module_to_add in modules_to_add:
                        out_fd.write(self.templates["modules_replace"][module_to_add])
        except PermissionError:
            logging.error("PermissionError")
            logging.error(traceback.format_exc())


def main():
    """Main function"""

    # set up logging to file
    logging.basicConfig(
        level=logging.DEBUG,
        format="%(asctime)s %(levelname)-8s %(message)s",
        datefmt="%m-%d %H:%M",
    )

    tpsco65isc_digital_libs_root = os.path.join(
        os.getenv("CERN_MIC_TJ65_COMMON"), "cdslibs"
    )
    generate_digital_libs = GenerateDigitalLibs()

    # Files to modify
    for stock_lib, mod_lib in [
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_LVT/12T_LVT_LIB/verilog/sc_12T_LVT_udp.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_LVT/12T_LVT_LIB/verilog_see",
                    "sc_12T_LVT_udp.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_LVT/12T_LVT_LIB/verilog/sc_12T_LVT.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_LVT/12T_LVT_LIB/verilog_see",
                    "sc_12T_LVT.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_SLVT/12T_SLVT_LIB/verilog/sc_12T_SLVT_udp.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_SLVT/12T_SLVT_LIB/verilog_see",
                    "sc_12T_SLVT_udp.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_SLVT/12T_SLVT_LIB/verilog/sc_12T_SLVT.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "TPS65ISC_STD_12T_1P2V_SLVT/12T_SLVT_LIB/verilog_see",
                    "sc_12T_SLVT.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_lvt/verilog/sc_LVT_primitives.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_lvt/verilog_see",
                    "sc_LVT_primitives.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[tpsco65isc_digital_libs_root, "tps65isc_std_13t_lvt/verilog/sc_LVT.v"]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_lvt/verilog_see",
                    "sc_LVT.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_slvt/verilog/sc_SLVT_primitives.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_slvt/verilog_see",
                    "sc_SLVT_primitives.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_slvt/verilog/sc_SLVT.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "tps65isc_std_13t_slvt/verilog_see",
                    "sc_SLVT.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog/ccs_13T_DFM_LVT__udp.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog_see",
                    "ccs_13T_DFM_LVT__udp.v",
                ]
            ),
        ],
        [
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog/ccs_13T_DFM_LVT_.v",
                ]
            ),
            os.path.join(
                *[
                    tpsco65isc_digital_libs_root,
                    "STD_13T_DFM_1P2V_LVT/real_std_13t_dfm_1p2v_lvt/verilog_see",
                    "ccs_13T_DFM_LVT_.v",
                ]
            ),
        ],
    ]:
        generate_digital_libs.insert_see_capabilities(stock_lib, mod_lib)


if __name__ == "__main__":
    main()
