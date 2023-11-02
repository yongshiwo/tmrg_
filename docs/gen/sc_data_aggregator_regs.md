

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
  <tr><td rowspan="1">enable_channel_16_1_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x0</td><td>ch_16_1</td><td>[15:0]</td><td>0xffff</td><td>Each bit enables one channel from 16-1 range in data aggregator.</td></tr>
  <tr><td rowspan="1">enable_channel_24_17_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x1</td><td>ch_24_17</td><td>[7:0]</td><td>0xff</td><td>Each bit enables one channel from 16-1 range in data aggregator.</td></tr>
  <tr><td rowspan="1">track_mode_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x2</td><td>lr_all</td><td>[11:0]</td><td>0x555</td><td>Sets tracking mode for 6 line receivers (2 bits per 1 line receiver): 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td rowspan="4">train_channel_4_1_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x3</td><td>lr1</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>lr2</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>lr3</td><td>[11:8]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>lr4</td><td>[15:12]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td rowspan="2">train_channel_6_5_cfg</td><td rowspan="2">rw</td><td rowspan="2">0x4</td><td>lr5</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>lr6</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td rowspan="1">phase_set_lr1_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>lr1</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">phase_set_lr2_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x6</td><td>lr2</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">phase_set_lr3_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x7</td><td>lr3</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">phase_set_lr4_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x8</td><td>lr4</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">phase_set_lr5_cfg</td><td rowspan="1">rw</td><td rowspan="1">0x9</td><td>lr5</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">phase_set_lr6_cfg</td><td rowspan="1">rw</td><td rowspan="1">0xa</td><td>lr6</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="2">control_cfg</td><td rowspan="2">rw</td><td rowspan="2">0xb</td><td>data_gating_en</td><td>0</td><td>0x1</td><td>Enables data gating in data aggregator</td></tr>
  <tr><td>re_init_en</td><td>1</td><td>0x1</td><td>When asserted it prevents data aggregator from unlock in the continuous tracking mode</td></tr>
  <tr><td rowspan="3">prbs_cfg</td><td rowspan="3">rw</td><td rowspan="3">0xc</td><td>prbs_cnt</td><td>[3:0]</td><td>0xf</td><td>Sets the counter for prbs checker</td></tr>
  <tr><td>prbs_mode</td><td>[9:4]</td><td>0x0</td><td>Each bit sets the prbs mode for one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td>prbs_on</td><td>[15:10]</td><td>0x0</td><td>Each bit enables prbs checker in one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td rowspan="1">phase_get_lr1_status</td><td rowspan="1">r</td><td rowspan="1">0xd</td><td>lr1</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">phase_get_lr2_status</td><td rowspan="1">r</td><td rowspan="1">0xe</td><td>lr2</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">phase_get_lr3_status</td><td rowspan="1">r</td><td rowspan="1">0xf</td><td>lr3</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">phase_get_lr4_status</td><td rowspan="1">r</td><td rowspan="1">0x10</td><td>lr4</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">phase_get_lr5_status</td><td rowspan="1">r</td><td rowspan="1">0x11</td><td>lr5</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">phase_get_lr6_status</td><td rowspan="1">r</td><td rowspan="1">0x12</td><td>lr6</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">lock_16_1_status</td><td rowspan="1">r</td><td rowspan="1">0x13</td><td>ch_16_1</td><td>[15:0]</td><td></td><td>Lock status of channels 16-1 in data aggregator: {ch16, ..., ch1}</td></tr>
  <tr><td rowspan="1">lock_24_17_status_status</td><td rowspan="1">r</td><td rowspan="1">0x14</td><td>lock</td><td>[7:0]</td><td></td><td>Lock status of channels 24-17 in data aggregator: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="1">prbs_error_4_1_status</td><td rowspan="1">r</td><td rowspan="1">0x15</td><td>lr_4_1</td><td>[15:0]</td><td></td><td>PRBS checker error status in 4 line receivers. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td rowspan="1">prbs_error_6_5_status</td><td rowspan="1">r</td><td rowspan="1">0x16</td><td>lr_6_5</td><td>[7:0]</td><td></td><td>PRBS checker error status in 2 line receivers. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td rowspan="1">prbs_valid_24_17_status</td><td rowspan="1">r</td><td rowspan="1">0x17</td><td>ch_24_17</td><td>[7:0]</td><td></td><td>PRBS checker valid signal stating that the test was successful: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="1">prbs_valid_16_1_status</td><td rowspan="1">r</td><td rowspan="1">0x18</td><td>ch_16_1</td><td>[15:0]</td><td></td><td>PRBS checker valid signal stating that the test was successful: {ch16, ..., ch1}</td></tr>

</tbody>
</table>
