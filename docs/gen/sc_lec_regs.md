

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
  <tr><td rowspan="1">prbs_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x4</td><td>prbs_cnt</td><td>[3:0]</td><td>0xf</td><td>The binary value of the prbs_cnt defines how many sequences are registered to specify if the prbs check was successful</td></tr>
  <tr><td rowspan="1">prbs_144_129_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_128_113_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x6</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_112_97_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x7</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_96_81_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x8</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_80_65_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x9</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_64_49_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xa</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_48_33_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xb</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_32_17_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xc</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_16_1_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xd</td><td>prbs_on</td><td>[15:0]</td><td>0x0</td><td>Turns on prbs check in corresponding channels</td></tr>
  <tr><td rowspan="1">prbs_error_144_129_status</td><td rowspan="1">r</td><td rowspan="1">0xe</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_128_113_status</td><td rowspan="1">r</td><td rowspan="1">0xf</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_112_97_status</td><td rowspan="1">r</td><td rowspan="1">0x10</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_96_81_status</td><td rowspan="1">r</td><td rowspan="1">0x11</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_80_65_status</td><td rowspan="1">r</td><td rowspan="1">0x12</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_64_49_status</td><td rowspan="1">r</td><td rowspan="1">0x13</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_48_33_status</td><td rowspan="1">r</td><td rowspan="1">0x14</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_32_17_status</td><td rowspan="1">r</td><td rowspan="1">0x15</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_error_16_1_status</td><td rowspan="1">r</td><td rowspan="1">0x16</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker error status</td></tr>
  <tr><td rowspan="1">prbs_valid_144_129_status</td><td rowspan="1">r</td><td rowspan="1">0x17</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_128_113_status</td><td rowspan="1">r</td><td rowspan="1">0x18</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_112_97_status</td><td rowspan="1">r</td><td rowspan="1">0x19</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_96_81_status</td><td rowspan="1">r</td><td rowspan="1">0x1a</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_80_65_status</td><td rowspan="1">r</td><td rowspan="1">0x1b</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_64_49_status</td><td rowspan="1">r</td><td rowspan="1">0x1c</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_48_33_status</td><td rowspan="1">r</td><td rowspan="1">0x1d</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_32_17_status</td><td rowspan="1">r</td><td rowspan="1">0x1e</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>
  <tr><td rowspan="1">prbs_valid_16_1_status</td><td rowspan="1">r</td><td rowspan="1">0x1f</td><td>ch16</td><td>[15:0]</td><td></td><td>PRBS checker valid status</td></tr>

</tbody>
</table>
