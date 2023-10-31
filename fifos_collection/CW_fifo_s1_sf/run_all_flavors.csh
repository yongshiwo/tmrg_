#!/bin/tcsh -e

rm -rf implementation config

# running one at a time

tmake CW_fifo_s1_sf_8T-impl
tmake CW_fifo_s1_sf_LVT_12T-impl
tmake CW_fifo_s1_sf_DFM_13T-impl
