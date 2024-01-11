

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
  <tr><td rowspan="1">readout_config</td><td rowspan="1">rw</td><td rowspan="1">0x0</td><td>rru_mode</td><td>0</td><td>0x0</td><td>Sets the mode that the matrix hits are readout. 1'b0: frame crop; 1'b1: frame drop.</td></tr>
  <tr><td rowspan="2">integration_window_config</td><td rowspan="2">rw</td><td rowspan="2">0x1</td><td>intg_window_mode</td><td>0</td><td>0x0</td><td>Sets the integration window mode. 0'b0: Generates a frame pulse on SYNC's rising edge; 1'b1: Generates a self-timed frame pulse when `frame_pulse_threshold` value is reached.</td></tr>
  <tr><td>intg_window_gen_counter_threshold</td><td>[15:1]</td><td>0x7f00</td><td>Sets the `frame_pulse_threshold` value.</td></tr>
  <tr><td rowspan="1">integration_window_readout</td><td rowspan="1">r</td><td rowspan="1">0x2</td><td>intg_window_counter</td><td>[15:0]</td><td></td><td>Integration window counter (16 bits); resettable via slow control command XX</td></tr>
  <tr><td rowspan="1">bgr_set</td><td rowspan="1">rw</td><td rowspan="1">0x3</td><td>bgr_set</td><td>[9:0]</td><td>0x0</td><td>Bandgap set. *TODO* to explain.</td></tr>
  <tr><td rowspan="2">bgr_dac</td><td rowspan="2">rw</td><td rowspan="2">0x4</td><td>tune_curr</td><td>[3:0]</td><td>0x0</td><td>Bandgap set. *TODO* to explain.</td></tr>
  <tr><td>tune_volt</td><td>[7:4]</td><td>0x0</td><td>Bandgap set. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">ndac_ibias</td><td rowspan="1">rw</td><td rowspan="1">0x5</td><td>ndac_ibias</td><td>[6:0]</td><td>0x0</td><td>ndac_ibias. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">ndac_ireset</td><td rowspan="1">rw</td><td rowspan="1">0x6</td><td>ndac_ireset</td><td>[6:0]</td><td>0x0</td><td>ndac_ireset. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">en_hr_ireset</td><td rowspan="1">rw</td><td rowspan="1">0x7</td><td>en_hr_ireset</td><td>0</td><td>0x0</td><td>en_hr_ireset. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">ndac_idb</td><td rowspan="1">rw</td><td rowspan="1">0x8</td><td>ndac_idb</td><td>[6:0]</td><td>0x0</td><td>ndac_idb. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">ndac_vs</td><td rowspan="1">rw</td><td rowspan="1">0x9</td><td>ndac_vs</td><td>[6:0]</td><td>0x0</td><td>ndac_vs. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">ndac_vcasb</td><td rowspan="1">rw</td><td rowspan="1">0xa</td><td>ndac_vcasb</td><td>[8:0]</td><td>0x0</td><td>ndac_vcasb. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">ndac_vpulseh</td><td rowspan="1">rw</td><td rowspan="1">0xb</td><td>ndac_vpulseh</td><td>[8:0]</td><td>0x0</td><td>ndac_vpulseh. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">en_amp_pwr_boost</td><td rowspan="1">rw</td><td rowspan="1">0xc</td><td>en_amp_pwr_boost</td><td>0</td><td>0x0</td><td>en_amp_pwr_boost. *TODO* to explain.</td></tr>
  <tr><td rowspan="1">mon_tile_sel</td><td rowspan="1">rw</td><td rowspan="1">0xd</td><td>mon_tile_sel</td><td>0</td><td>0x0</td><td>mon_tile_sel. *TODO* to explain. Move to PM_SC.</td></tr>
  <tr><td rowspan="1">mon_curr_sel</td><td rowspan="1">rw</td><td rowspan="1">0xe</td><td>mon_curr_sel</td><td>[4:0]</td><td>0x0</td><td>mon_curr_sel. *TODO* to explain. Move to PM_SC.</td></tr>
  <tr><td rowspan="1">mon_volt_sel</td><td rowspan="1">rw</td><td rowspan="1">0xf</td><td>mon_volt_sel</td><td>[8:0]</td><td>0x0</td><td>mon_volt_sel. *TODO* to explain. Move to PM_SC.</td></tr>

</tbody>
</table>
