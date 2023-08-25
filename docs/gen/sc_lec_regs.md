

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
  <tr><td rowspan="4">hsch1_start_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x0</td><td>watchdog_en</td><td>0</td><td>0x1</td><td>Enables watchdog in high speed channel</td></tr>
  <tr><td>timeout_en</td><td>1</td><td>0x1</td><td>Enables timeout in high speed channel</td></tr>
  <tr><td>timeout_cnt_lock_gwt</td><td>[6:2]</td><td>0x1e</td><td>Sets timeout counter value used while waiting for GWT-PSI lock</td></tr>
  <tr><td>timeout_cnt_lock_dagg</td><td>[14:7]</td><td>0xfe</td><td>Sets timeout counter value used while waiting for data aggregator lock</td></tr>
  <tr><td rowspan="1">hsch1_en_16_1</td><td rowspan="1">rw</td><td rowspan="1">0x1</td><td>enable_channel</td><td>[15:0]</td><td>0xffff</td><td>Each bit enables one channel from 16-1 range in data aggregator.</td></tr>
  <tr><td rowspan="6">hsch1_lr_mode</td><td rowspan="6">rw</td><td rowspan="6">0x2</td><td>track_mode_lr1</td><td>[1:0]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr2</td><td>[3:2]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr3</td><td>[5:4]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr4</td><td>[7:6]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr5</td><td>[9:8]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr6</td><td>[11:10]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td rowspan="4">hsch1_train_lr_4_1</td><td rowspan="4">rw</td><td rowspan="4">0x3</td><td>train_channel_lr1</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr2</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr3</td><td>[11:8]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr4</td><td>[15:12]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td rowspan="3">hsch1_train_lr_6_5_en_24_17</td><td rowspan="3">rw</td><td rowspan="3">0x4</td><td>train_channel_lr5</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr6</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>enable_channel</td><td>[15:8]</td><td>0xff</td><td>Each bit enables one channel from 24-17 range in data aggregator.</td></tr>
  <tr><td rowspan="1">hsch1_phase_lr1</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>phase_set_lr1</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch1_phase_lr2</td><td rowspan="1">rw</td><td rowspan="1">0x6</td><td>phase_set_lr2</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch1_phase_lr3</td><td rowspan="1">rw</td><td rowspan="1">0x7</td><td>phase_set_lr3</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch1_phase_lr4</td><td rowspan="1">rw</td><td rowspan="1">0x8</td><td>phase_set_lr4</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch1_phase_lr5</td><td rowspan="1">rw</td><td rowspan="1">0x9</td><td>phase_set_lr5</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch1_phase_lr6</td><td rowspan="1">rw</td><td rowspan="1">0xa</td><td>phase_set_lr6</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="7">hsch1_cfg</td><td rowspan="7">rw</td><td rowspan="7">0xb</td><td>data_gating_en</td><td>0</td><td>0x1</td><td>Enables data gating in data aggregator</td></tr>
  <tr><td>re_init_en</td><td>1</td><td>0x1</td><td>When asserted it prevents data aggregator from unlock in the continuous tracking mode</td></tr>
  <tr><td>uplink_scrambler_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>3</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>4</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>5</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[9:6]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch1_uplink_pattern_hi</td><td rowspan="1">rw</td><td rowspan="1">0xc</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch1_uplink_pattern_lo</td><td rowspan="1">rw</td><td rowspan="1">0xd</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch1_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0xe</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="3">hsch1_prbs_cfg</td><td rowspan="3">rw</td><td rowspan="3">0xf</td><td>prbs_cnt</td><td>[3:0]</td><td>0xf</td><td>Sets the counter for prbs checker</td></tr>
  <tr><td>prbs_mode</td><td>[9:4]</td><td>0x0</td><td>Each bit sets the prbs mode for one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td>prbs_on</td><td>[15:10]</td><td>0x0</td><td>Each bit enables prbs checker in one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td rowspan="2">hsch1_start_status</td><td rowspan="2">r</td><td rowspan="2">0x10</td><td>timeout_count_gwt_psi</td><td>[4:0]</td><td></td><td>GWT-PSI timeout counter</td></tr>
  <tr><td>timeout_count_data_agg</td><td>[12:5]</td><td></td><td>Data aggregator timeout counter</td></tr>
  <tr><td rowspan="1">hsch1_lr1</td><td rowspan="1">r</td><td rowspan="1">0x11</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch1_lr2</td><td rowspan="1">r</td><td rowspan="1">0x12</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch1_lr3</td><td rowspan="1">r</td><td rowspan="1">0x13</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch1_lr4</td><td rowspan="1">r</td><td rowspan="1">0x14</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch1_lr5</td><td rowspan="1">r</td><td rowspan="1">0x15</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch1_lr6</td><td rowspan="1">r</td><td rowspan="1">0x16</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch1_lock_16_1</td><td rowspan="1">r</td><td rowspan="1">0x17</td><td>lock</td><td>[15:0]</td><td></td><td>Lock status of channels 16-1 in data aggregator: {ch16, ..., ch1}</td></tr>
  <tr><td rowspan="2">hsch1_lock_gwt_24_17</td><td rowspan="2">r</td><td rowspan="2">0x18</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td>lock</td><td>[8:1]</td><td></td><td>Lock status of channels 24-17 in data aggregator: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="4">hsch1_prbs_lr_4_1</td><td rowspan="4">r</td><td rowspan="4">0x19</td><td>prbs_error_lr1</td><td>[3:0]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr2</td><td>[7:4]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr3</td><td>[11:8]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr4</td><td>[15:12]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td rowspan="3">hsch1_prbs_lr_6_5_valid_24_17</td><td rowspan="3">r</td><td rowspan="3">0x1a</td><td>prbs_error_lr5</td><td>[3:0]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr6</td><td>[7:4]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_valid_ch24_ch17</td><td>[15:8]</td><td></td><td>PRBS checker valid signal stating that the test was succesful: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="1">hsch1_prbs_valid_16_1</td><td rowspan="1">r</td><td rowspan="1">0x1b</td><td>prbs_valid_ch16_ch1</td><td>[15:0]</td><td></td><td>PRBS checker valid signal stating that the test was succesful: {ch16, ..., ch1}</td></tr>
  <tr><td rowspan="4">hsch2_start_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x1c</td><td>watchdog_en</td><td>0</td><td>0x1</td><td>Enables watchdog in high speed channel</td></tr>
  <tr><td>timeout_en</td><td>1</td><td>0x1</td><td>Enables timeout in high speed channel</td></tr>
  <tr><td>timeout_cnt_lock_gwt</td><td>[6:2]</td><td>0x1e</td><td>Sets timeout counter value used while waiting for GWT-PSI lock</td></tr>
  <tr><td>timeout_cnt_lock_dagg</td><td>[14:7]</td><td>0xfe</td><td>Sets timeout counter value used while waiting for data aggregator lock</td></tr>
  <tr><td rowspan="1">hsch2_en_16_1</td><td rowspan="1">rw</td><td rowspan="1">0x1d</td><td>enable_channel</td><td>[15:0]</td><td>0xffff</td><td>Each bit enables one channel from 16-1 range in data aggregator.</td></tr>
  <tr><td rowspan="6">hsch2_lr_mode</td><td rowspan="6">rw</td><td rowspan="6">0x1e</td><td>track_mode_lr1</td><td>[1:0]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr2</td><td>[3:2]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr3</td><td>[5:4]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr4</td><td>[7:6]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr5</td><td>[9:8]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr6</td><td>[11:10]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td rowspan="4">hsch2_train_lr_4_1</td><td rowspan="4">rw</td><td rowspan="4">0x1f</td><td>train_channel_lr1</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr2</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr3</td><td>[11:8]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr4</td><td>[15:12]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td rowspan="3">hsch2_train_lr_6_5_en_24_17</td><td rowspan="3">rw</td><td rowspan="3">0x20</td><td>train_channel_lr5</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr6</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>enable_channel</td><td>[15:8]</td><td>0xff</td><td>Each bit enables one channel from 24-17 range in data aggregator.</td></tr>
  <tr><td rowspan="1">hsch2_phase_lr1</td><td rowspan="1">rw</td><td rowspan="1">0x21</td><td>phase_set_lr1</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch2_phase_lr2</td><td rowspan="1">rw</td><td rowspan="1">0x22</td><td>phase_set_lr2</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch2_phase_lr3</td><td rowspan="1">rw</td><td rowspan="1">0x23</td><td>phase_set_lr3</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch2_phase_lr4</td><td rowspan="1">rw</td><td rowspan="1">0x24</td><td>phase_set_lr4</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch2_phase_lr5</td><td rowspan="1">rw</td><td rowspan="1">0x25</td><td>phase_set_lr5</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch2_phase_lr6</td><td rowspan="1">rw</td><td rowspan="1">0x26</td><td>phase_set_lr6</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="7">hsch2_cfg</td><td rowspan="7">rw</td><td rowspan="7">0x27</td><td>data_gating_en</td><td>0</td><td>0x1</td><td>Enables data gating in data aggregator</td></tr>
  <tr><td>re_init_en</td><td>1</td><td>0x1</td><td>When asserted it prevents data aggregator from unlock in the continuous tracking mode</td></tr>
  <tr><td>uplink_scrambler_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>3</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>4</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>5</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[9:6]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch2_uplink_pattern_hi</td><td rowspan="1">rw</td><td rowspan="1">0x28</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch2_uplink_pattern_lo</td><td rowspan="1">rw</td><td rowspan="1">0x29</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch2_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x2a</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="3">hsch2_prbs_cfg</td><td rowspan="3">rw</td><td rowspan="3">0x2b</td><td>prbs_cnt</td><td>[3:0]</td><td>0xf</td><td>Sets the counter for prbs checker</td></tr>
  <tr><td>prbs_mode</td><td>[9:4]</td><td>0x0</td><td>Each bit sets the prbs mode for one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td>prbs_on</td><td>[15:10]</td><td>0x0</td><td>Each bit enables prbs checker in one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td rowspan="2">hsch2_start_status</td><td rowspan="2">r</td><td rowspan="2">0x2c</td><td>timeout_count_gwt_psi</td><td>[4:0]</td><td></td><td>GWT-PSI timeout counter</td></tr>
  <tr><td>timeout_count_data_agg</td><td>[12:5]</td><td></td><td>Data aggregator timeout counter</td></tr>
  <tr><td rowspan="1">hsch2_lr1</td><td rowspan="1">r</td><td rowspan="1">0x2d</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch2_lr2</td><td rowspan="1">r</td><td rowspan="1">0x2e</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch2_lr3</td><td rowspan="1">r</td><td rowspan="1">0x2f</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch2_lr4</td><td rowspan="1">r</td><td rowspan="1">0x30</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch2_lr5</td><td rowspan="1">r</td><td rowspan="1">0x31</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch2_lr6</td><td rowspan="1">r</td><td rowspan="1">0x32</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch2_lock_16_1</td><td rowspan="1">r</td><td rowspan="1">0x33</td><td>lock</td><td>[15:0]</td><td></td><td>Lock status of channels 16-1 in data aggregator: {ch16, ..., ch1}</td></tr>
  <tr><td rowspan="2">hsch2_lock_gwt_24_17</td><td rowspan="2">r</td><td rowspan="2">0x34</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td>lock</td><td>[8:1]</td><td></td><td>Lock status of channels 24-17 in data aggregator: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="4">hsch2_prbs_lr_4_1</td><td rowspan="4">r</td><td rowspan="4">0x35</td><td>prbs_error_lr1</td><td>[3:0]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr2</td><td>[7:4]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr3</td><td>[11:8]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr4</td><td>[15:12]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td rowspan="3">hsch2_prbs_lr_6_5_valid_24_17</td><td rowspan="3">r</td><td rowspan="3">0x36</td><td>prbs_error_lr5</td><td>[3:0]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr6</td><td>[7:4]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_valid_ch24_ch17</td><td>[15:8]</td><td></td><td>PRBS checker valid signal stating that the test was succesful: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="1">hsch2_prbs_valid_16_1</td><td rowspan="1">r</td><td rowspan="1">0x37</td><td>prbs_valid_ch16_ch1</td><td>[15:0]</td><td></td><td>PRBS checker valid signal stating that the test was succesful: {ch16, ..., ch1}</td></tr>
  <tr><td rowspan="4">hsch3_start_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x38</td><td>watchdog_en</td><td>0</td><td>0x1</td><td>Enables watchdog in high speed channel</td></tr>
  <tr><td>timeout_en</td><td>1</td><td>0x1</td><td>Enables timeout in high speed channel</td></tr>
  <tr><td>timeout_cnt_lock_gwt</td><td>[6:2]</td><td>0x1e</td><td>Sets timeout counter value used while waiting for GWT-PSI lock</td></tr>
  <tr><td>timeout_cnt_lock_dagg</td><td>[14:7]</td><td>0xfe</td><td>Sets timeout counter value used while waiting for data aggregator lock</td></tr>
  <tr><td rowspan="1">hsch3_en_16_1</td><td rowspan="1">rw</td><td rowspan="1">0x39</td><td>enable_channel</td><td>[15:0]</td><td>0xffff</td><td>Each bit enables one channel from 16-1 range in data aggregator.</td></tr>
  <tr><td rowspan="6">hsch3_lr_mode</td><td rowspan="6">rw</td><td rowspan="6">0x3a</td><td>track_mode_lr1</td><td>[1:0]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr2</td><td>[3:2]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr3</td><td>[5:4]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr4</td><td>[7:6]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr5</td><td>[9:8]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td>track_mode_lr6</td><td>[11:10]</td><td>0x1</td><td>Sets tracking mode for line receiver: 2'd0 - FixedPhase; 2'd1 - AutoStartup; 2'd2 - Continuous; 2'd3 - ContinousInitialPhase.</td></tr>
  <tr><td rowspan="4">hsch3_train_lr_4_1</td><td rowspan="4">rw</td><td rowspan="4">0x3b</td><td>train_channel_lr1</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr2</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr3</td><td>[11:8]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr4</td><td>[15:12]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td rowspan="3">hsch3_train_lr_6_5_en_24_17</td><td rowspan="3">rw</td><td rowspan="3">0x3c</td><td>train_channel_lr5</td><td>[3:0]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>train_channel_lr6</td><td>[7:4]</td><td>0x0</td><td>Each bit corresponds to single channel in line receiver. When asserted it forces the channel to re-start phase locking process.</td></tr>
  <tr><td>enable_channel</td><td>[15:8]</td><td>0xff</td><td>Each bit enables one channel from 24-17 range in data aggregator.</td></tr>
  <tr><td rowspan="1">hsch3_phase_lr1</td><td rowspan="1">rw</td><td rowspan="1">0x3d</td><td>phase_set_lr1</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch3_phase_lr2</td><td rowspan="1">rw</td><td rowspan="1">0x3e</td><td>phase_set_lr2</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch3_phase_lr3</td><td rowspan="1">rw</td><td rowspan="1">0x3f</td><td>phase_set_lr3</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch3_phase_lr4</td><td rowspan="1">rw</td><td rowspan="1">0x40</td><td>phase_set_lr4</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch3_phase_lr5</td><td rowspan="1">rw</td><td rowspan="1">0x41</td><td>phase_set_lr5</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="1">hsch3_phase_lr6</td><td rowspan="1">rw</td><td rowspan="1">0x42</td><td>phase_set_lr6</td><td>[15:0]</td><td>0x2222</td><td>Set initial phase for channels in line receiver. Each 4 bit nibble corresponds to a single channel.</td></tr>
  <tr><td rowspan="7">hsch3_cfg</td><td rowspan="7">rw</td><td rowspan="7">0x43</td><td>data_gating_en</td><td>0</td><td>0x1</td><td>Enables data gating in data aggregator</td></tr>
  <tr><td>re_init_en</td><td>1</td><td>0x1</td><td>When asserted it prevents data aggregator from unlock in the continuous tracking mode</td></tr>
  <tr><td>uplink_scrambler_bypass</td><td>2</td><td>0x1</td><td>Enables bypassing of data scrambling in uplink</td></tr>
  <tr><td>uplink_scrambler_rst</td><td>3</td><td>0x0</td><td>When asserted resets scrambler in uplink</td></tr>
  <tr><td>uplink_fec_bypass</td><td>4</td><td>0x1</td><td>Enables bypassing of forward error correction in uplink</td></tr>
  <tr><td>uplink_interleaver_bypass</td><td>5</td><td>0x1</td><td>Enables bypassing of interleaver in uplink</td></tr>
  <tr><td>uplink_test_pattern</td><td>[9:6]</td><td>0x0</td><td>Sets one of the patterns that is send further instead of data</td></tr>
  <tr><td rowspan="1">hsch3_uplink_pattern_hi</td><td rowspan="1">rw</td><td rowspan="1">0x44</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x0</td><td>Sets the high byte of constant test pattern word</td></tr>
  <tr><td rowspan="1">hsch3_uplink_pattern_lo</td><td rowspan="1">rw</td><td rowspan="1">0x45</td><td>constant_test_pattern</td><td>[15:0]</td><td>0x1</td><td>Sets the low byte of constant test pattern word</td></tr>
  <tr><td rowspan="4">hsch3_gwt_cfg</td><td rowspan="4">rw</td><td rowspan="4">0x46</td><td>gwt_psi_en</td><td>0</td><td>0x1</td><td>Enables the GWT-PSI serializer</td></tr>
  <tr><td>dll_lock_threshold</td><td>[6:1]</td><td>0xa</td><td>Threshold for the DLL lock</td></tr>
  <tr><td>dll_confirm_count_select</td><td>[8:7]</td><td>0x1</td><td>Sets the count value for startup procedure</td></tr>
  <tr><td>gwt_startup_enable</td><td>9</td><td>0x1</td><td>Enables the startup procedure</td></tr>
  <tr><td rowspan="3">hsch3_prbs_cfg</td><td rowspan="3">rw</td><td rowspan="3">0x47</td><td>prbs_cnt</td><td>[3:0]</td><td>0xf</td><td>Sets the counter for prbs checker</td></tr>
  <tr><td>prbs_mode</td><td>[9:4]</td><td>0x0</td><td>Each bit sets the prbs mode for one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td>prbs_on</td><td>[15:10]</td><td>0x0</td><td>Each bit enables prbs checker in one line receiver: {lr6, lr5, lr4, lr3, lr2, lr1}</td></tr>
  <tr><td rowspan="2">hsch3_start_status</td><td rowspan="2">r</td><td rowspan="2">0x48</td><td>timeout_count_gwt_psi</td><td>[4:0]</td><td></td><td>GWT-PSI timeout counter</td></tr>
  <tr><td>timeout_count_data_agg</td><td>[12:5]</td><td></td><td>Data aggregator timeout counter</td></tr>
  <tr><td rowspan="1">hsch3_lr1</td><td rowspan="1">r</td><td rowspan="1">0x49</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch3_lr2</td><td rowspan="1">r</td><td rowspan="1">0x4a</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch3_lr3</td><td rowspan="1">r</td><td rowspan="1">0x4b</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch3_lr4</td><td rowspan="1">r</td><td rowspan="1">0x4c</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch3_lr5</td><td rowspan="1">r</td><td rowspan="1">0x4d</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch3_lr6</td><td rowspan="1">r</td><td rowspan="1">0x4e</td><td>phase_get_lr</td><td>[15:0]</td><td></td><td>Phase chosen in line receiver. Each 4 bit nibble corresponds to a single channel</td></tr>
  <tr><td rowspan="1">hsch3_lock_16_1</td><td rowspan="1">r</td><td rowspan="1">0x4f</td><td>lock</td><td>[15:0]</td><td></td><td>Lock status of channels 16-1 in data aggregator: {ch16, ..., ch1}</td></tr>
  <tr><td rowspan="2">hsch3_lock_gwt_24_17</td><td rowspan="2">r</td><td rowspan="2">0x50</td><td>lock_gwt</td><td>0</td><td></td><td>Lock status of GWT-PSI serializer</td></tr>
  <tr><td>lock</td><td>[8:1]</td><td></td><td>Lock status of channels 24-17 in data aggregator: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="4">hsch3_prbs_lr_4_1</td><td rowspan="4">r</td><td rowspan="4">0x51</td><td>prbs_error_lr1</td><td>[3:0]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr2</td><td>[7:4]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr3</td><td>[11:8]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr4</td><td>[15:12]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td rowspan="3">hsch3_prbs_lr_6_5_valid_24_17</td><td rowspan="3">r</td><td rowspan="3">0x52</td><td>prbs_error_lr5</td><td>[3:0]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_error_lr6</td><td>[7:4]</td><td></td><td>PRBS checker error status in line receiver. Each bit corresponds to a single channel in line receiver: {ch4, ch3, ch2, ch1}</td></tr>
  <tr><td>prbs_valid_ch24_ch17</td><td>[15:8]</td><td></td><td>PRBS checker valid signal stating that the test was succesful: {ch24, ..., ch17}</td></tr>
  <tr><td rowspan="1">hsch3_prbs_valid_16_1</td><td rowspan="1">r</td><td rowspan="1">0x53</td><td>prbs_valid_ch16_ch1</td><td>[15:0]</td><td></td><td>PRBS checker valid signal stating that the test was succesful: {ch16, ..., ch1}</td></tr>

</tbody>
</table>
