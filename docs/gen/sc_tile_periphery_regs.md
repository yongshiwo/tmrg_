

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
  <tr><td rowspan="1">clock_config</td><td rowspan="1">rw</td><td rowspan="1">0x0</td><td>base_clk_rate</td><td>0</td><td>0x0</td><td>Sets the base clock frequency in the periphery, of which the hits are written and read from the matrix. 1'b0: 20 MHz; 1'b1: 40 MHz.</td></tr>
  <tr><td rowspan="1">readout_config</td><td rowspan="1">rw</td><td rowspan="1">0x1</td><td>rru_mode</td><td>0</td><td>0x0</td><td>Sets the mode that the matrix hits are readout. 1'b0: frame crop; 1'b1: frame drop.</td></tr>
  <tr><td rowspan="2">integration_window_config</td><td rowspan="2">rw</td><td rowspan="2">0x2</td><td>intg_window_mode</td><td>0</td><td>0x0</td><td>Sets the integration window mode. 0'b0: Generates a frame pulse on SYNC's rising edge; 1'b1: Generates a self-timed frame pulse when `frame_pulse_threshold` value is reached.</td></tr>
  <tr><td>intg_window_gen_counter_threshold</td><td>[15:1]</td><td>0x7f00</td><td>Sets the `frame_pulse_threshold` value.</td></tr>
  <tr><td rowspan="1">integration_window_readout</td><td rowspan="1">r</td><td rowspan="1">0x3</td><td>intg_window_counter</td><td>[15:0]</td><td></td><td>Integration window counter (16 bits); resetable via slow control command XX</td></tr>

</tbody>
</table>
