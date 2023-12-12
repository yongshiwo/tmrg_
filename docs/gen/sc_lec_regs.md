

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
  <tr><td>timeout_cnt_lock_dagg</td><td>[15:7]</td><td>0x1fe</td><td>Sets timeout counter value used while waiting for data aggregator lock</td></tr>
  <tr><td rowspan="1">pum_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x3</td><td>cnt_rst_serializer_cfg</td><td>[7:0]</td><td>0xa</td><td>Sets the duration of FSM_RESET_SERIALIZER state in power-up manager fsm</td></tr>

</tbody>
</table>
