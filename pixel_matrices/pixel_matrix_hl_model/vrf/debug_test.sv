module debug_test;

    parameter int NumbersOfDoubleColumns = 32;
    parameter int NumbersOfRows = 512;
    parameter int AddrBitWidth = $clog2(NumbersOfRows) + 1;

    logic [NumbersOfDoubleColumns-1:0]              pe_frame_pulse_i;       // frame pulse
    logic [NumbersOfDoubleColumns-1:0]              pe_pixel_reset_bar_i;   // clear pixel per submatrix
    logic [NumbersOfDoubleColumns-1:0]              pe_clear_intg_i;        // global integration FF clear, level sensitive
    logic [NumbersOfDoubleColumns-1:0]              pe_clear_ro_i;          // global readout FF clear, level sensitive
    logic [NumbersOfDoubleColumns*AddrBitWidth-1:0] pe_pixel_addr_o;        // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
    logic [NumbersOfDoubleColumns-1:0]              pe_valid_hit_o;         // high if there is data
    logic [NumbersOfDoubleColumns-1:0]              cfg_cdata_i;            // configuration data
    logic                                           cfg_sel_pulse_en_i;     // select pulse_en latch
    logic                                           cfg_sel_mask_i;         // select mask latch
    logic [$clog2(NumbersOfRows)-1:0]               cfg_row_addr_i;         // row address where cfg_sel has to be applied
    logic [2*NumbersOfDoubleColumns-1:0]            cfg_col_sel_i;          // col select for configuration
    logic [NumbersOfDoubleColumns-1:0]              cmd_pulse_i;            // pulse command

    pixel_matrix_hl_model #(
        .NumbersOfDoubleColumns (NumbersOfDoubleColumns),
        .NumbersOfRows          (NumbersOfRows)
    ) dut (
        .pe_frame_pulse_i       (pe_frame_pulse_i),
        .pe_pixel_reset_bar_i   (pe_pixel_reset_bar_i),
        .pe_clear_intg_i        (pe_clear_intg_i),
        .pe_clear_ro_i          (pe_clear_ro_i),
        .pe_pixel_addr_o        (pe_pixel_addr_o),
        .pe_valid_hit_o         (pe_valid_hit_o),
        .cfg_cdata_i            (cfg_cdata_i),
        .cfg_sel_pulse_en_i     (cfg_sel_pulse_en_i),
        .cfg_sel_mask_i         (cfg_sel_mask_i),
        .cfg_row_addr_i         (cfg_row_addr_i),
        .cfg_col_sel_i          (cfg_col_sel_i),
        .cmd_pulse_i            (cmd_pulse_i)
    );
endmodule
