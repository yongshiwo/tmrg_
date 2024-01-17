/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/05/15 Pedro Leitao    : Created                                       *
**  2023/11/30 Manuel Viqueira Rodriguez    : Increase counter to 32 bits      *
**                                                                             *
********************************************************************************/



module frame_pulse_generator (
    input wire clk_i,
    input wire rst_i,
    input wire sync_i,
    input wire frame_pulse_mode_i,
    input wire [30:0] frame_pulse_threshold_i,
    output wire [31:0] frame_pulse_counter_o,
    output wire frame_pulse_o
);
  // tmrg default triplicate

  // Mode:
  // 1'b0 - Generates frame pulse on `sync_i`'s rising edge
  // 1'b1 - Generates self frame pulse, when `frame_pulse_threshold_i` is reached

  // /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // clock gating scheme
  reg [1:0] counter_en_n;
  always @(negedge clk_i)
    counter_en_n <= {
      frame_pulse_mode_i, ~frame_pulse_mode_i
    };  // this should ensure good timing

  wire [1:0] clk_gated;
  assign clk_gated[0] = clk_i & counter_en_n[0];
  assign clk_gated[1] = clk_i & counter_en_n[1];

  wire [1:0] frame_pulse;

  frame_pulse_generator_sync_based frame_pulse_generator_sync_based_inst (
      .clk_i(clk_gated[0]),
      .rst_i(rst_i),
      .sync_i(sync_i),
      .frame_pulse_o(frame_pulse[0])
  );

  frame_pulse_generator_self_gen frame_pulse_generator_self_gen_inst (
      .clk_i(clk_gated[1]),
      .rst_i(rst_i),
      .sync_i(sync_i),
      .frame_pulse_threshold_i(frame_pulse_threshold_i),
      .frame_pulse_o(frame_pulse[1])
  );

  assign frame_pulse_o = frame_pulse[frame_pulse_mode_i];

  // frame pulse counter
  async_counter #(
      .CounterBitWidth  (32),
      .CountRisingEdges (1),
      .InsertClockGating(1)
  ) frame_pulser_counter (
      .clock_i (clk_i),
      .reset_i (rst_i),
      .signal_i(frame_pulse_o),
      .count_o (frame_pulse_counter_o)
  );
endmodule


module frame_pulse_generator_sync_based (
    input  wire clk_i,
    input  wire rst_i,
    input  wire sync_i,
    output wire frame_pulse_o
);

  // tmrg default triplicate

  reg [1:0] sync_rs, next_sync_rs;
  wire [1:0] next_sync_rsVoted = next_sync_rs;
  reg frame_pulse, next_frame_pulse;
  wire [1:0] next_frame_pulseVoted = next_frame_pulse;
  always @* begin
    next_sync_rs = {next_sync_rs[0], sync_i};
    next_frame_pulse = sync_rs == 2'b01;
  end

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      sync_rs <= 2'b00;
      frame_pulse <= 1'b0;
    end else begin
      sync_rs <= next_sync_rsVoted;
      frame_pulse <= next_frame_pulseVoted;
    end
  end

  assign frame_pulse_o = frame_pulse;

endmodule

module frame_pulse_generator_self_gen (
    input wire clk_i,
    input wire rst_i,
    input wire sync_i,
    input wire [30:0] frame_pulse_threshold_i,
    output wire frame_pulse_o
);

  // tmrg default triplicate

  reg [30:0] counter, next_counter;
  wire [30:0] next_counterVoted = next_counter;
  reg frame_pulse, next_frame_pulse;
  wire next_frame_pulseVoted = next_frame_pulse;

  always @* begin
    if (counter >= frame_pulse_threshold_i) begin
      next_counter = {31{1'b0}};
      next_frame_pulse = 1'b1;
    end else if (sync_i) begin
      next_counter = {31{1'b0}};
      next_frame_pulse = 1'b0;
    end else begin
      next_counter = counter + 1;
      next_frame_pulse = 1'b0;
    end
  end

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      counter <= {31{1'b0}};
      frame_pulse <= 1'b0;
    end else begin
      counter <= next_counterVoted;
      frame_pulse <= next_frame_pulseVoted;
    end
  end

  assign frame_pulse_o = frame_pulse;

endmodule
