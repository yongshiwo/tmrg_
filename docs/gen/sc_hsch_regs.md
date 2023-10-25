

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
  <tr><td rowspan="5">uplink_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x0</td><td>scrambler_bypass</td><td>0</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>scrambler_rst</td><td>1</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>fec_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>interleaver_bypass</td><td>3</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>test_pattern</td><td>[7:4]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">uplink_ctp_high_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x1</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">uplink_ctp_low_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x2</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">gwt_psi_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x3</td><td>enable</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="1">gwt_psi_status</td><td rowspan="1">r</td><td rowspan="1">0x4</td><td>lock</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>

</tbody>
</table>
