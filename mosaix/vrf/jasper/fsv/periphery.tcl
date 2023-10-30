clear -all
check_fsv -init

analyze -sv09 \
    +define+TMR \
    -v $env(CERN_MIC_TJ65_COMMON)/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/verilog_see/sc_12T_LVT_udp.v \
    -v $env(CERN_MIC_TJ65_COMMON)/cdslibs/TPS65ISC_STD_12T_1P2V_LVT/real_TPS65ISC_STD_12T_1P2V_LVT/verilog_see/sc_12T_LVT.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/stitched_backboneTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/sc_tile_periphery_regsTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/sc_tile_periphery_endpointTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/slow_control_serdesTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/counterTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/ffbased_ramTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/registerTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/scfifoTMR.sv \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/peripheryTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/sbb_periphery_interfaces_wrapperTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/clk_divTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/reset_syncTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/async_syncTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/async_counterTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/frame_pulse_generatorTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/truTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/rruTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/rru_smTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/checksum_genTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/frame_smTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/tru_smTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/rru_pixel_addr_encodingTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/fifo_wrapperTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/serializerTMR.v \
    $env(MOSAIX_GIT_ROOT)/mosaix/implementation/periphery/tmr/output/matrix_controllerTMR.v

# elaborate the design
elaborate

# clock  reset specification
assume ~tile_addr_i
assume {sbb_clk_p_i&(~sbb_clk_n_i)}
assume {sbb_scclk_p_i&(~sbb_scclk_n_i)}
assume {sbb_rst_bar_p_i&(~sbb_rst_bar_n_i)}
clock sbb_clk_p_i -factor 1
clock sbb_scclk_p_i -factor 64
reset -sequence periphery_rst.seq
assume sbb_rst_bar_p_i


check_fsv -fault -add * -type seu -regex -time_window 0:$
check_fsv -strobe -add sbb_scrd_p_o
check_fsv -structural
check_fsv -generate
check_fsv -prove
