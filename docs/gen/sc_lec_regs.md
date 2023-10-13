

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
  <tr><td rowspan="5">data_router_4_0_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x0</td><td>mux0</td><td>[2:0]</td><td>0x0</td><td>Selects a number of data group from data aggregator to be directed to a hi speed channel</td></tr>
  <tr><td>mux1</td><td>[5:3]</td><td>0x1</td><td>Selects a number of data group from data aggregator to be directed to a hi speed channel</td></tr>
  <tr><td>mux2</td><td>[8:6]</td><td>0x2</td><td>Selects a number of data group from data aggregator to be directed to a hi speed channel</td></tr>
  <tr><td>mux3</td><td>[11:9]</td><td>0x3</td><td>Selects a number of data group from data aggregator to be directed to a hi speed channel</td></tr>
  <tr><td>mux4</td><td>[14:12]</td><td>0x4</td><td>Selects a number of data group from data aggregator to be directed to a hi speed channel</td></tr>
  <tr><td rowspan="1">data_router_5_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x1</td><td>mux5</td><td>[2:0]</td><td>0x5</td><td>Selects a number of data group from data aggregator to be directed to a hi speed channel</td></tr>
  <tr><td rowspan="4">timeout_wdg_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x2</td><td>watchdog_en</td><td>0</td><td>0x1</td><td>Enables watchdog in left endcap</td></tr>
  <tr><td>timeout_en</td><td>1</td><td>0x1</td><td>Enables timeout in left endcap</td></tr>
  <tr><td>timeout_cnt_lock_gwt</td><td>[6:2]</td><td>0x1e</td><td>Sets timeout counter value used while waiting for GWT-PSI lock</td></tr>
  <tr><td>timeout_cnt_lock_dagg</td><td>[14:7]</td><td>0xfe</td><td>Sets timeout counter value used while waiting for data aggregator lock</td></tr>
  <tr><td rowspan="5">hsch1_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x3</td><td>uplink_scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch1_uplink_pattern_hi_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x4</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch1_uplink_pattern_lo_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch1_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x6</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">hsch1_gwt_lock_status</td><td rowspan="1">r</td><td rowspan="1">0x7</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td rowspan="5">hsch2_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x8</td><td>uplink_scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch2_uplink_pattern_hi_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x9</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch2_uplink_pattern_lo_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xa</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch2_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0xb</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">hsch2_gwt_lock_status</td><td rowspan="1">r</td><td rowspan="1">0xc</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td rowspan="5">hsch3_cfg</td><td rowspan="5">rw</td><td rowspan="5">0xd</td><td>uplink_scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch3_uplink_pattern_hi_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xe</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch3_uplink_pattern_lo_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xf</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch3_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x10</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">hsch3_gwt_lock_status</td><td rowspan="1">r</td><td rowspan="1">0x11</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td rowspan="5">hsch4_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x12</td><td>uplink_scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch4_uplink_pattern_hi_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x13</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch4_uplink_pattern_lo_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x14</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch4_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x15</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">hsch4_gwt_lock_status</td><td rowspan="1">r</td><td rowspan="1">0x16</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td rowspan="5">hsch5_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x17</td><td>uplink_scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch5_uplink_pattern_hi_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x18</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch5_uplink_pattern_lo_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x19</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch5_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x1a</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">hsch5_gwt_lock_status</td><td rowspan="1">r</td><td rowspan="1">0x1b</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td rowspan="5">hsch6_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x1c</td><td>uplink_scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch6_uplink_pattern_hi_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x1d</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch6_uplink_pattern_lo_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x1e</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch6_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x1f</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">hsch6_gwt_lock_status</td><td rowspan="1">r</td><td rowspan="1">0x20</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>

</tbody>
</table>
