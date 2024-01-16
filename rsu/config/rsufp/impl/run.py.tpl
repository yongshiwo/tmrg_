#!/usr/bin/env python3
"""Flowtool run script template
Modified for TPSCo65ISC """

import logging
import os
import sys
import subprocess
import traceback
import coloredlogs

# pylint: disable=line-too-long
# pylint: disable=unspecified-encoding
# pylint: disable=consider-using-f-string
# pylint: disable=too-many-locals
# pylint: disable=too-many-branches
# pylint: disable=too-many-statements


def create_cds_lib():
    """Create cds_libs"""
    libs_physical = "$TMAKE_LIB_PHYSICAL".rstrip().split()
    libs_physical.append("MOSAIX_isolations")
    libs_physical.append("stitched_backbone")

    if os.path.exists("work/cds.lib"):
        return  # do not overwrite cds.lib because running flowtool might have added the implementation library
    with open("work/cds.lib", "w") as cdslib:
        cdslib.write("DEFINE basic $CDSHOME/tools/dfII/etc/cdslib/basic\n")
        cdslib.write("DEFINE US_8ths $CDSHOME/tools/dfII/etc/cdslib/sheets/US_8ths\n")
        cdslib.write(
            "DEFINE pcellLib65n_maico_nm65c ${TPS_PDK_ROOT}/${TPS_PDK_TECH}/pcell/ic61/${TPS_PDK_VARIANT}_default/pcellLib65n_maico_nm65c\n"
        )
        cdslib.write(
            "DEFINE tps65isc_digital_tech ${TPS_DDK_ROOT}/Virtuoso/tps65isc_digital_tech\n"
        )

        # MOSAIX libs for instance replacement
        cdslib.write(
            "DEFINE MOSAIX_isolations ${MOSAIX_GIT_ROOT}/../cdslibs/MOSAIX_isolations/oa/MOSAIX_isolations\n"
        )
        cdslib.write(
            "DEFINE MOSAIX_pixel_analog ${MOSAIX_GIT_ROOT}/../cdslibs/MOSAIX_pixel_analog/oa/MOSAIX_pixel_analog\n"
        )
        cdslib.write(
            "DEFINE MOSAIX_biasing ${MOSAIX_GIT_ROOT}/../cdslibs/MOSAIX_biasing/oa/MOSAIX_biasing\n"
        )
        cdslib.write(
            "DEFINE stitched_backbone ${MOSAIX_GIT_ROOT}/../cdslibs/stitched_backbone/oa/stitched_backbone\n"
        )
        cdslib.write(
            "DEFINE MOSAIX_pixel_matrix_test ${MOSAIX_GIT_ROOT}/../cdslibs/MOSAIX_pixel_matrix_test/oa/MOSAIX_pixel_matrix_test\n"
        )
        for lib_physical in libs_physical:
            if os.path.isdir(lib_physical):
                libdir = os.path.normpath(lib_physical)
                libname = os.path.basename(libdir)
                cdslib.write("DEFINE %s %s\n" % (libname, libdir))


def create_tmake_config():
    """Creates tmake_config.tcl

    This file does most of the heavy lifting in making the flow library-agnostic.
    It places the appropriate list of library and cell definition within tmake_config.tcl

    Libraries of any track height, gate length and pitch as well as Vt spacing are supported.
    The first provided library (matching the tcbn28* pattern) will be chosen as the cells
    to be used for CTS, fillers, decaps, etc.

    While mixing of some parameters is supported (gate length and Vt flavors), more advanced
    use cases such as mixed-pitch and mixed-track designs need custom setup for most of these
    aspects, such as the core site in mixed track designs, or the appropriate core site width.
    """
    libs_physical = "$TMAKE_LIB_PHYSICAL".rstrip().split()

    oa_libs = []
    lef_libs = []
    for lib_physical in libs_physical:
        if os.path.isdir(lib_physical):  # path to OA library passed
            libname = os.path.basename(os.path.normpath(lib_physical))
            oa_libs.append(libname)
        elif os.path.isfile(lib_physical) and lib_physical.lower().endswith(
            ".lef"
        ):  # LEF file passed
            lef_libs.append(lib_physical)
        else:  # name of OA library passed (predefined technology library)
            oa_libs.append(lib_physical)

    design_name = "$TMAKE_TOP"
    design_node = "65"
    oa_reftech_lib = "tps65isc_digital_tech"

    layer_map = "$env(TPS_PDK_ROOT)/$env(TPS_PDK_TECH)/pcell/ic61/$env(TPS_PDK_VARIANT)_default/pcellLib65n_maico_nm65c/pcellLib65n_maico_nm65c.layermap"
    qrc_map = "$env(TPS_DDK_ROOT)/QRC/qrcTechLayer.map"
    qrc_path = "$env(TPS_DDK_ROOT)/QRC"

    qrc_tech_file_tpl = {
        "cbest": qrc_path + "/CBEST/qrcTechFile",
        "cworst": qrc_path + "/CWORST/qrcTechFile",
        "rcbest": qrc_path + "/RCBEST/qrcTechFile",
        "rcworst": qrc_path + "/RCWORST/qrcTechFile",
        "typ": qrc_path + "/TYP/qrcTechFile",
    }

    cap_tables_path = ""
    cap_tables = {
        "cbest": cap_tables_path + "",
        "cworst": cap_tables_path + "",
        "rcbest": cap_tables_path + "",
        "rcworst": cap_tables_path + "",
        "typ": cap_tables_path + "",
    }

    op_cond = {
        "max": {
            "temperature": "125",
            "voltage": "1.08",
            "process": "1",
        },
        "typ": {
            "temperature": "27",
            "voltage": "1.20",
            "process": "1",
        },
        "min": {
            "temperature": "-40",
            "voltage": "1.32",
            "process": "1",
        },
        "skew1": {
            "temperature": "125",
            "voltage": "1.32",
            "process": "1",
        },
        "skew2": {
            "temperature": "-40",
            "voltage": "1.08",
            "process": "1",
        },
    }

    power_nets = ["VDD"]
    ground_nets = ["VSS"]

    rtl_defines = ["IMPLEMENTATION"]

    cells_tpl = {
        "8t_lvt": {
            "filler_cells": [
                "FILLER1_8T",
                "FILLER2_8T",
                "FILLER3_8T",
                "FILLER4_8T",
                "FILLER5_8T",
                "FILLER8_8T",
                "FILLER9C_8T",
                "FILLER10C_8T",
                "FILLER16_8T",
                "FILLER20C_8T",
                "FILLER30_8T",
            ],
            "decap_cells": [
                {
                    "name": "FILLER9C_8T",
                    "cap_fF": "5.7",
                },
                {
                    "name": "FILLER10C_8T",
                    "cap_fF": "8.4",
                },
                {
                    "name": "FILLER20C_8T",
                    "cap_fF": "25",
                },
            ],
            "tieoff_cells": ["TIEH_8T", "TIEL_8T"],
            "cts_bufs": [
                "CLKBUFD4_8T",
                "CLKBUFD8_8T",
                "CLKBUFD16_8T",
            ],
            "cts_invs": [
                "CLKINVD4_8T",
            ],
            "cts_logic": [],
            "antenna_cells": ["ANT3_8T"],
            "clkg_cells": [],
            "endcap_cells": ["ENDCAP_8T"],
            "delay_cells": ["DL01D1_8T"],
            "welltap_cells": {
                "cell": "PWELLTAP_8T",
                "gap": "20",
                "offset": "0",
            },
            "dont_use_cells": [],
            "floorplan_site": "unitTile8T",
            "oa_lib": "CERN_STD_8T_1P2V_LVT",
        },
        "12t_lvt": {
            "filler_cells": [
                "S2CFILLER1",
                "S2CFILLER2",
                "S2CFILLER3",
                "S2CFILLER4",
                "S2CFILLER5",
                "S2CFILLER8",
                "S2CFILLER16",
                "S2CFILLER30",
            ],
            "decap_cells": [
                {
                    "name": "S2CFILLER9C",
                    "cap_fF": "5.7",
                },
                {
                    "name": "S2CFILLER10C",
                    "cap_fF": "8.4",
                },
                {
                    "name": "S2CFILLER20C",
                    "cap_fF": "25",
                },
            ],
            "tieoff_cells": ["S2CTIEH", "S2CTIEL"],
            "cts_bufs": [
                "S2CCLKBUFD4",
                "S2CCLKBUFD8",
                "S2CCLKBUFD16A",
            ],
            "cts_invs": [
                "S2CCLKINVD4",
                "S2CCLKINVD8",
                "S2CCLKINVD16A",
            ],
            "cts_logic": [
                "S2CCLKNAND2D4",
            ],
            "antenna_cells": ["S2CANT3"],
            "clkg_cells": ["S2CGCLRD4"],
            "endcap_cells": ["S2CGDMY"],
            "delay_cells": ["S2CDL01D1", "S2CDL01D2", "S2CDL02D1", "S2CDL02D2"],
            "welltap_cells": {
                "cell": "",
                "gap": "",
                "offset": "",
            },
            "dont_use_cells": ["S2CSD*"],
            "floorplan_site": "unitTile12T",
            "oa_lib": "TPS65ISC_STD_12T_1P2V_LVT",
        },
        "12t_slvt": {
            "filler_cells": [],
            "decap_cells": [],
            "tieoff_cells": [],
            "cts_bufs": [],
            "cts_invs": [],
            "cts_logic": [],
            "antenna_cells": [],
            "clkg_cells": [],
            "endcap_cells": [],
            "welltap_cells": {
                "cell": "",
                "gap": "",
                "offset": "",
            },
            "dont_use_cells": [],
            "floorplan_site": "unitTile12T",
            "oa_lib": "TPS65ISC_STD_12T_1P2V_SLVT",
        },
        "13t_dfm_lvt": {
            "filler_cells": [
                "DFMFILLER1",
                "DFMFILLER2",
                "DFMFILLER3",
                "DFMFILLER4",
                "DFMFILLER5",
                "DFMFILLER8",
                "DFMFILLER16",
                "DFMFILLER30",
            ],
            "decap_cells": [
                {
                    "name": "DFMFILLER9C",
                    "cap_fF": "5.7",
                },
                {
                    "name": "DFMFILLER10C",
                    "cap_fF": "8.4",
                },
                {
                    "name": "DFMFILLER20C",
                    "cap_fF": "25",
                },
            ],
            "tieoff_cells": ["DFMTIEH", "DFMTIEL"],
            "cts_bufs": [
                "DFMCLKBUFD4",
                "DFMCLKBUFD8",
                "DFMCLKBUFD16A",
            ],
            "cts_invs": [
                "DFMCLKINVD4",
                "DFMCLKINVD8",
                "DFMCLKINVD16A",
            ],
            "cts_logic": [
                "DFMCLKNAND2D4",
            ],
            "antenna_cells": ["DFMANT3"],
            "clkg_cells": ["DFMGCLRD4"],
            "endcap_cells": ["DFMGDMY"],
            "delay_cells": ["DFMDL01D1", "DFMDL02D1"],
            "welltap_cells": {
                "cell": "",
                "gap": "",
                "offset": "",
            },
            "dont_use_cells": [],
            "floorplan_site": "unit",
            "oa_lib": "STD_13T_DFM_1P2V_LVT",
        },
        "22t_hv": {
            "filler_cells": [
                "FILLER_X1_33",
                "FILLER_X16_33",
                "FILLER_X2_33",
                "FILLER_X4_33",
                "FILLER_X8_33",
            ],
            "decap_cells": [
                {
                    "name": "FILLCAP_X4_33",
                    "cap_fF": "1",
                },
                {
                    "name": "FILLCAP_X8_33",
                    "cap_fF": "2",
                },
                {
                    "name": "FILLCAP_X16_33",
                    "cap_fF": "3",
                },
            ],
            "tieoff_cells": ["TIEH_33", "TIEL_33"],
            "cts_bufs": [
                "CLKBUF_X12_33",
                "CLKBUF_X16_33",
                "CLKBUF_X20_33",
                "CLKBUF_X2_33",
                "CLKBUF_X24_33",
                "CLKBUF_X32_33",
                "CLKBUF_X3_33",
                "CLKBUF_X40_33",
                "CLKBUF_X4_33",
                "CLKBUF_X6_33",
                "CLKBUF_X8_33",
            ],
            "cts_invs": [
                "CLKINV_X12_33",
                "CLKINV_X1_33",
                "CLKINV_X16_33",
                "CLKINV_X20_33",
                "CLKINV_X2_33",
                "CLKINV_X24_33",
                "CLKINV_X32_33",
                "CLKINV_X3_33",
                "CLKINV_X40_33",
                "CLKINV_X4_33",
                "CLKINV_X6_33",
                "CLKINV_X8_33",
            ],
            "cts_logic": [
                "CLKMUX2_X12_33",
                "CLKMUX2_X16_33",
                "CLKMUX2_X2_33",
                "CLKMUX2_X3_33",
                "CLKMUX2_X4_33",
                "CLKMUX2_X6_33",
                "CLKMUX2_X8_33",
                "CLKNAND2_X12_33",
                "CLKNAND2_X16_33",
                "CLKNAND2_X2_33",
                "CLKNAND2_X4_33",
                "CLKNAND2_X8_33",
                "CLKXOR2_X12_33",
                "CLKXOR2_X16_33",
                "CLKXOR2_X2_33",
                "CLKXOR2_X4_33",
                "CLKXOR2_X8_33",
            ],
            "antenna_cells": ["ANTENNA_33"],
            "clkg_cells": [
                "TLATNCA_X12_33",
                "TLATNCA_X16_33",
                "TLATNCA_X20_33",
                "TLATNCA_X2_33",
                "TLATNCA_X3_33",
                "TLATNCA_X4_33",
                "TLATNCA_X6_33",
                "TLATNCA_X8_33",
                "TLATNTSCA_X12_33",
                "TLATNTSCA_X16_33",
                "TLATNTSCA_X20_33",
                "TLATNTSCA_X2_33",
                "TLATNTSCA_X3_33",
                "TLATNTSCA_X4_33",
                "TLATNTSCA_X6_33",
                "TLATNTSCA_X8_33",
            ],
            "endcap_cells": ["FILLER_X2_33"],
            "delay_cells": [
                "DLY1_X1_33",
                "DLY1_X4_33",
                "DLY2_X1_33",
                "DLY2_X4_33",
                "DLY3_X1_33",
                "DLY3_X4_33",
                "DLY4_X1_33",
                "DLY4_X4_33",
            ],
            "welltap_cells": {
                "cell": "FILLTAP_XX_33",
                "gap": "20",
                "offset": "",
            },
            "dont_use_cells": [],
            "floorplan_site": "unitTile22T",
            "oa_lib": "tps65fs390isc",
        },
    }

    if not os.path.exists("scripts"):
        os.makedirs("scripts")

    with open("scripts/tmake_config.tcl", "w") as script:
        oa_libs.insert(0, oa_reftech_lib)  # Need to remove duplicates? not for TPSC
        if oa_libs:
            script.write('set oa_libs "%s"\n' % " ".join(oa_libs))
        else:
            script.write('set oa_libs ""\n')

        if lef_libs:
            script.write('set lef_libs "%s"\n' % " ".join(lef_libs))
        else:
            script.write('set lef_libs ""\n')

        filler_cells = []
        decap_cells = []
        tieoff_cells = []
        cts_bufs = []
        cts_invs = []
        cts_logic = []
        antenna_cells = []
        clkg_cells = []
        endcap_cells = []
        dont_use_cells = []
        floorplan_sites = []
        welltap_cell = []
        welltap_gap = []
        welltap_offset = []
        all_delay_cells = []

        for _, cellitem in cells_tpl.items():
            if cellitem["oa_lib"] in oa_libs:
                filler_cells.extend(cellitem["filler_cells"])
                decap_cells.extend(cellitem["decap_cells"])
                tieoff_cells.extend(cellitem["tieoff_cells"])
                cts_bufs.extend(cellitem["cts_bufs"])
                cts_invs.extend(cellitem["cts_invs"])
                cts_logic.extend(cellitem["cts_logic"])
                antenna_cells.extend(cellitem["antenna_cells"])
                clkg_cells.extend(cellitem["clkg_cells"])
                endcap_cells.extend(cellitem["endcap_cells"])
                dont_use_cells.extend(cellitem["dont_use_cells"])
                floorplan_sites.append([cellitem["oa_lib"], cellitem["floorplan_site"]])
                welltap_cell.append(cellitem["welltap_cells"]["cell"])
                welltap_gap.append(cellitem["welltap_cells"]["gap"])
                welltap_offset.append(cellitem["welltap_cells"]["offset"])
                all_delay_cells.extend(cellitem["delay_cells"])
        try:
            floorplan_site = floorplan_sites[0][1]
        except KeyError:
            floorplan_site = ""

        if len(floorplan_sites) > 1:
            warn_str = ""
            warn_str += "Multiple floorplan sites.\n"
            for oalib_, flp_site_ in floorplan_sites:
                warn_str += "lib:'%s' floorplan_site:'%s'\n" % (oalib_, flp_site_)
            logging.warning(warn_str)

        if len(floorplan_sites) == 0:
            raise AttributeError("No floorplan site defined. Missing std cell library?")

        script.write('set floorplan_site "%s"\n' % floorplan_site)
        script.write('set oa_reftech_lib "%s"\n' % oa_reftech_lib)
        script.write('set filler_cells "%s"\n' % " ".join(filler_cells))

        decap_cells_ = []
        for decap_cell in decap_cells:
            decap_cells_.append(decap_cell["name"])
            script.write(
                "set vars(decap_value_fF,%s) %s\n"
                % (decap_cell["name"], decap_cell["cap_fF"])
            )

        script.write('set decap_cells "%s"\n' % " ".join(decap_cells_))
        script.write('set tieoff_cells "%s"\n' % " ".join(tieoff_cells))
        script.write('set cts_bufs "%s"\n' % " ".join(cts_bufs))
        script.write('set cts_invs "%s"\n' % " ".join(cts_invs))
        script.write('set cts_logic "%s"\n' % " ".join(cts_logic))
        script.write('set antenna_cells "%s"\n' % " ".join(antenna_cells))
        script.write('set clkg_cells "%s"\n' % " ".join(clkg_cells))
        script.write('set endcap_cells "%s"\n' % " ".join(endcap_cells))
        script.write('set dont_use_cells "%s"\n' % " ".join(dont_use_cells))
        script.write('set welltap_cell "%s"\n' % welltap_cell[0])
        script.write('set welltap_gap "%s"\n' % welltap_gap[0])
        script.write('set welltap_offset "%s"\n' % welltap_offset[0])

        script.write('set delay_cells "%s"\n' % " ".join(all_delay_cells))

        for qrc_tech_file_key, qrc_tech_file in qrc_tech_file_tpl.items():
            script.write("set qrcTechFile_%s %s\n" % (qrc_tech_file_key, qrc_tech_file))

        for cap_table_key, cap_table in cap_tables.items():
            if cap_table != "":
                script.write("set cap_tables_%s %s\n" % (cap_table_key, cap_table))

        script.write(
            'set hdl_files "%s"\n'
            % " ".join("$TMAKE_DESIGN_VERILOG_FILES".rstrip().split())
        )
        script.write(
            'set hdl_include_dirs "%s"\n'
            % " ".join("$TMAKE_INCLUDE_DIRS".rstrip().split())
        )

        script.write('set lib_max "%s"\n' % ("$TMAKE_LIB_LIBERTY_FILES_MAX"))
        script.write('set lib_min "%s"\n' % ("$TMAKE_LIB_LIBERTY_FILES_MIN"))
        script.write('set lib_typ "%s"\n' % ("$TMAKE_LIB_LIBERTY_FILES_TYP"))
        script.write('set lib_skew1 "%s"\n' % ("$TMAKE_LIB_LIBERTY_FILES_SKEW1"))
        script.write('set lib_skew2 "%s"\n' % ("$TMAKE_LIB_LIBERTY_FILES_SKEW2"))

        # pylint: disable=unnecessary-dict-index-lookup
        for op_cond_key, _ in op_cond.items():
            for op_cond_parameter_key, op_cond_parameter_value in op_cond[
                op_cond_key
            ].items():
                script.write(
                    "set opcond_%s_%s %s\n"
                    % (op_cond_key, op_cond_parameter_key, op_cond_parameter_value)
                )  # verify
        # pylint: enable=unnecessary-dict-index-lookup

        script.write('set power_nets "%s"\n' % " ".join(power_nets))
        script.write('set ground_nets "%s"\n' % " ".join(ground_nets))

        script.write('set design_name "%s"\n' % design_name)
        script.write('set design_node "%s"\n' % design_node)
        script.write('set layer_map "%s"\n' % layer_map)
        script.write('set qrc_map "%s"\n' % qrc_map)
        script.write('set qrc_path "%s"\n' % qrc_path)

        script.write('set rtl_defines "%s"\n' % " ".join(rtl_defines))

        cpu_count = 8
        script.write('set num_cpu "%d"\n' % cpu_count)


def main():
    """Run main"""
    TMAKE_INTERACTIVE = int("$TMAKE_INTERACTIVE")  # pylint: disable=invalid-name
    TMAKE_RUN_OPTIONS = "$TMAKE_RUN_OPTIONS"  # pylint: disable=invalid-name

    for env_var in ["TPS_PDK_ROOT"]:
        if env_var not in os.environ:
            raise AttributeError("Environment variable %s not defined." % env_var)

    if not os.path.exists("work"):
        os.mkdir("work")

    if not os.path.exists("output"):
        os.mkdir("output")

    create_cds_lib()
    create_tmake_config()
    retval = 0

    # genus
    options = [TMAKE_RUN_OPTIONS]
    if TMAKE_INTERACTIVE:
        options.append(" -gui")
    retval = subprocess.call(
        ["genus -files ../hier_flow/run_genus.tcl " + " ".join(options)],
        shell=True,
        cwd="work",
    )
    if retval:
        sys.exit(retval)

    # innovus
    options = [TMAKE_RUN_OPTIONS]
    if TMAKE_INTERACTIVE:
        options.append("-win")  # start flowtool in interactive moe
    else:
        options.append("-batch")  # disable GUI startup
    retval = subprocess.call(
        ["innovus -stylus -files ../sai_flow/run_innovus.tcl " + " ".join(options)],
        shell=True,
        cwd="work",
    )
    if retval:
        sys.exit(retval)


def save_git_log():
    """Saves git log to file"""
    os.system(
        "git log --first-parent --decorate origin/master^..HEAD > "
        + os.getcwd()
        + "/gitlog.log"
    )


if __name__ == "__main__":
    coloredlogs.install(fmt="[impl ] %(levelname)s\t %(message)s")
    try:
        save_git_log()
        main()
        sys.exit(0)
    # pylint: disable=broad-except
    except Exception as e_str:
        # pylint: enable=broad-except
        for line in traceback.format_exc().split("\n"):
            logging.error(line)
        sys.exit(1)
