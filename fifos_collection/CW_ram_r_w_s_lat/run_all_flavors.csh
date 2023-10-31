#!/bin/tcsh -e

rm -rf implementation config

# running one at a time

tmake CW_ram_r_w_s_lat_8T-impl
tmake CW_ram_r_w_s_lat_LVT_12T-impl
tmake CW_ram_r_w_s_lat_DFM_13T-impl
