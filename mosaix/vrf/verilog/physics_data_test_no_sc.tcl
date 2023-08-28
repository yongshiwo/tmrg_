proc pixel2WF { row col } {
    set dcol [expr {$col/2}]
    set group_name [subst -nocommands [format "Pixel_%0d_%0d" $row $col]]
    group new -name $group_name -overlay 0 -contents "
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.i_hit[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.disc_out_b[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.frame_b[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.i_reg_d[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.i_reg_q[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.i_reg_ck[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.i_reg_ck_last[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.r_reg_d[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.r_reg_q[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.r_reg_ck[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.r_reg_ck_last[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.state[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.pix_rst_b[%0d][%0d]} $row $col]]
        [subst -nocommands [format {physics_data_test_no_sc.pixel_matrix.row_addr[%0d]} $dcol]]
    "
    waveform add -groups $group_name

}
