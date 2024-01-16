

<table>
<thead>
  <tr>
    <th>Register Name</th>
    <th>Register Type</th>
    <th>Register Address</th>
    <th>Field Name</th>
    <th>Field Offset</th>
    <th>Reset Value</th>
    <th>Description</th>
  </tr>
</thead>
<tbody>
  <tr><td rowspan="7">uplink_cfg</td><td rowspan="7">rw</td><td rowspan="7">0x0</td><td>scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td>data_rate</td><td>8</td><td>0x0</td><td>Sets data rate mode in the uplink: 1 - 10Gb/s mode, 0 - 5Gb/s</td></tr>
  <tr><td>enable</td><td>9</td><td>0x1</td><td>Enables the uplink</td></tr>
  <tr><td rowspan="1">uplink_ctp_high_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x1</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">uplink_ctp_low_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x2</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="10">gwt_psi_cfg_part1</td><td rowspan="10">rw</td><td rowspan="10">0x3</td><td>en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>rst</td><td>1</td><td>0x1</td><td>Resets digital logic of GWT-PSI</td></tr>
  <tr><td>cfg_dll_su</td><td>[3:2]</td><td>0x0</td><td>Configuration of start-up of the DLL in GWT-PSI</td></tr>
  <tr><td>en_dll_su</td><td>4</td><td>0x0</td><td>Enables start-up of DLL</td></tr>
  <tr><td>rst_pll_ref</td><td>5</td><td>0x1</td><td>Resets reference for PLL in GWT-PSI</td></tr>
  <tr><td>rst_dll</td><td>6</td><td>0x1</td><td>Resets DLL in GWT-PSI</td></tr>
  <tr><td>cfg_dll</td><td>[9:7]</td><td>0x0</td><td>Configuration of DLL in GWT-PSI</td></tr>
  <tr><td>rst_bgr</td><td>10</td><td>0x1</td><td>Resets bandgap in GWT-PSI</td></tr>
  <tr><td>cfg_ldo</td><td>[12:11]</td><td>0x0</td><td>Resets bandgap in GWT-PSI</td></tr>
  <tr><td>cfg_pll_hi</td><td>[15:13]</td><td>0x0</td><td>Configuration of PLL in GWT-PSI (3 MSBs)</td></tr>
  <tr><td rowspan="1">gwt_psi_cfg_part2</td><td rowspan="1">rw</td><td rowspan="1">0x4</td><td>cfg_pll_lo</td><td>[15:0]</td><td>0x0</td><td>Configuration of PLL in GWT-PSI (16 LSBs)</td></tr>
  <tr><td rowspan="1">gwt_psi_cfg_part3</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>cfg_bgr</td><td>[7:0]</td><td>0x0</td><td>Configuration of bandgap in GWT-PSI</td></tr>
  <tr><td rowspan="3">gwt_psi_status</td><td rowspan="3">r</td><td rowspan="3">0x6</td><td>lock_pll</td><td>0</td><td></td><td>PLL Lock status of GWT-PSI serializer</td></tr>
  <tr><td>lock_dll</td><td>1</td><td></td><td>DLL Lock status of GWT-PSI serializer</td></tr>
  <tr><td>monitor</td><td>[7:2]</td><td></td><td>DLL Lock status of GWT-PSI serializer</td></tr>
  <tr><td rowspan="2">gwt_psi_fsm_part1</td><td rowspan="2">rw</td><td rowspan="2">0x7</td><td>cnt_rst_bgr_cfg</td><td>[7:0]</td><td>0x4</td><td>Sets the duration of SEND_BGR_PULSE state in high-speed channel fsm</td></tr>
  <tr><td>cnt_rst_start_pll_cfg</td><td>[15:8]</td><td>0x4</td><td>Sets the duration of START_PLL state in high-speed channel fsm</td></tr>
  <tr><td rowspan="2">gwt_psi_fsm_part2</td><td rowspan="2">rw</td><td rowspan="2">0x8</td><td>cnt_rst_wait_pll_cfg</td><td>[7:0]</td><td>0x78</td><td>Sets the duration of WAIT_FOR_PLL state in high-speed channel fsm</td></tr>
  <tr><td>cnt_rst_wait_dll_cfg</td><td>[15:8]</td><td>0x78</td><td>Sets the duration of WAIT_FOR_DLL state in high-speed channel fsm</td></tr>
  <tr><td rowspan="3">prbs_cfg</td><td rowspan="3">rw</td><td rowspan="3">0x9</td><td>rst</td><td>0</td><td>0x0</td><td>Active high prbs reset</td></tr>
  <tr><td>prbs_on</td><td>1</td><td>0x0</td><td>When bit is set to 1 it turns on prbs check</td></tr>
  <tr><td>channel_mux</td><td>[7:2]</td><td>0x0</td><td>Connects one of 48 channels for prbs check. Valid channel addresses: 6'd0 - 6'd47</td></tr>
  <tr><td rowspan="1">prbs_error_counter</td><td rowspan="1">r</td><td rowspan="1">0xa</td><td>cnt_16bit</td><td>[15:0]</td><td></td><td>Error counter of the prbs check</td></tr>

</tbody>
</table>
