#!/bin/bash

# tools
export SNPSLMD_LICENSE_FILE=1700@lnxmics1
export CLIOLMD_LICENSE_FILE=5283@lnxmics1
export LM_LICENSE_FILE=5284@lnxmics1
export FLEXLM_NO_CKOUT_INSTALL_LIC=1
export MGLS_LICENSE_FILE=1717@lnxmics1
export CDS_LIC_FILE=5280@lnxmics1:5280@lnxmics2

export CDSHOME=/cerneda/cadence/2017/RHELx86/IC_06.17.711
export VCS_HOME=/eda/synopsys/2018-19/RHELx86/VCSMX_2018.09-SP1-1/

PATH=/opt/iverilog/bin/:/cerneda/cadence/2019/RHELx86/XCELIUM_18.09.017/bin:/cerneda/cadence/2019/RHELx86/XCELIUM_18.09.017/tools/bin:/cerneda/cadence/2019/RHELx86/XCELIUM_18.09.017/tools/systemc/gcc/bin:/eda/cadence/2017-18/RHELx86/VIPCAT_11.30.051/tools/bin:/eda/synopsys/2018-19/RHELx86/VCSMX_2018.09-SP1-1/bin:/cerneda/mentor/2019/RHELx86/QUESTA-CORE-PRIME_2019.2_2/questasim/bin:/usr/local/bin:$PATH

# PDK
export TSMC_DIG_LIBS=/vlsicad/micsoft/TSMC65OA_vcad/pre.7.0/digital
export TSMC_PDK=/vlsicad/micsoft/TSMC65OA_vcad/pre.7.0/V1.7A_1/1p6m3x1z1u/
export OPTION=1p6m3x1z1u
