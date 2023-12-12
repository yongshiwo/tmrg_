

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
  <tr><td rowspan="8">data_router_10G_mode_mux_cfg</td><td rowspan="8">rw</td><td rowspan="8">0x0</td><td>uplink0</td><td>[1:0]</td><td>0x0</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink1</td><td>[3:2]</td><td>0x1</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink2</td><td>[5:4]</td><td>0x2</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink3</td><td>[7:6]</td><td>0x3</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink4</td><td>[9:8]</td><td>0x0</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink5</td><td>[11:10]</td><td>0x1</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink6</td><td>[13:12]</td><td>0x2</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td>uplink7</td><td>[15:14]</td><td>0x3</td><td>Selects a bundle of two data groups (24 input links per group) that is sent to a high speed channel: 0 - groups 1,0; 1 - groups 3,2; 2 - groups 5,4; 3 - no data</td></tr>
  <tr><td rowspan="5">data_router_5G_mode_mux_4_0_cfg</td><td rowspan="5">rw</td><td rowspan="5">0x1</td><td>uplink0</td><td>[2:0]</td><td>0x0</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td>uplink1</td><td>[5:3]</td><td>0x1</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td>uplink2</td><td>[8:6]</td><td>0x2</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td>uplink3</td><td>[11:9]</td><td>0x3</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td>uplink4</td><td>[14:12]</td><td>0x4</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td rowspan="3">data_router_5G_mode_mux_7_5_cfg</td><td rowspan="3">rw</td><td rowspan="3">0x2</td><td>uplink5</td><td>[2:0]</td><td>0x5</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td>uplink6</td><td>[5:3]</td><td>0x7</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td>uplink7</td><td>[8:6]</td><td>0x7</td><td>Selects a data group (24 input links per group) that is forwarded to a high speed channel: 5-0 - data groups from 5 to 0 respectively, 6-7 - no data</td></tr>
  <tr><td rowspan="4">data_router_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x3</td><td>mux_80Mbs_2bit</td><td>0</td><td>0x0</td><td>When data arrives at the rate of 80Mb/s it selects 2 bits from the nibble that is produced by the data aggregator @ 40MHz: 0 - 2 LSBs; 1 - MSBs</td></tr>
  <tr><td>mux_40Mbs_1bit</td><td>[2:1]</td><td>0x0</td><td>When data arrives at the rate of 40Mb/s it selects 1 bit from the nibble that is produced by the data aggregator @ 40MHz: 0 - LSB; 1-2 - middle bits; 3 - MSB</td></tr>
  <tr><td>sbb_data_rate</td><td>[4:3]</td><td>0x2</td><td>Adapts the data router to a predefined data rate of on-chip links: 0 - 40Mb/s; 1 - 80 Mb/s; 2 - 160Mb/s; 3 - no data</td></tr>
  <tr><td>uplink_mode_10G</td><td>5</td><td>0x0</td><td>Adapts the data router to a predefined data rate of GWT-PSI serailizer: 0 - 5.12 Gb/s mode; 1 - 10.24 Gb/s mode</td></tr>
  <tr><td rowspan="4">timeout_wdg_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x4</td><td>watchdog_en</td><td>0</td><td>0x1</td><td>Enables watchdog in left endcap</td></tr>
  <tr><td>timeout_en</td><td>1</td><td>0x1</td><td>Enables timeout in left endcap</td></tr>
  <tr><td>timeout_cnt_lock_gwt</td><td>[6:2]</td><td>0x1e</td><td>Sets timeout counter value used while waiting for GWT-PSI lock</td></tr>
  <tr><td>timeout_cnt_lock_dagg</td><td>[15:7]</td><td>0x1fe</td><td>Sets timeout counter value used while waiting for data aggregator lock</td></tr>
  <tr><td rowspan="1">pum_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>cnt_rst_serializer_cfg</td><td>[7:0]</td><td>0xa</td><td>Sets the duration of FSM_RESET_SERIALIZER state in power-up manager fsm</td></tr>

</tbody>
</table>
