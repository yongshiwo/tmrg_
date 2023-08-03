`timescale 1ps / 1ps

// at the moment this is just a verification block

module sensor_unit ();

  reg clk;
  localparam ClkPeriod = 1_562;  // ideally: 1_562.5 to be 1/640M
  always #(ClkPeriod / 2) clk = !clk;
  initial clk = 0;


  wire [3:0] clear_pixel;
  wire [15:0] pixel_addr[4];
  wire [3:0] valid_hit;
  wire strobe;

  assign clk_i = clk;
  wire rst_b;
  assign rst_b = 0;


  tro tro_inst (
      .clk_i        (clk_i),        // input fast clock
      .rst_b        (rst_b),        // reset bar
      .strobe_o     (strobe),       // strobe per submatrix
      .clear_pixel_o(clear_pixel),  // clear pixel per submatrix
      .pixel_addr_i (pixel_addr),   // strobe per submatrix
      .valid_hit_i  (valid_hit),    // high if there is data
      .tx_data_o    (tx_data_o)     // output serialized data
  );

  generate
    for (genvar i = 0; i < 4; i = i + 1) begin : gen_submatrix_inst
      submatrix submatrix_inst (
          .strobe_i(strobe),
          .clear_pixel_i(clear_pixel[i]),
          .pixel_addr_o(pixel_addr[i]),
          .valid_hit_o(valid_hit[i])
      );
    end
  endgenerate


endmodule

module submatrix (
    input wire strobe_i,
    input wire clear_pixel_i,
    output wire [15:0] pixel_addr_o,
    output wire valid_hit_o
);
  reg [15:0] pixel_addr;
  reg valid_hit;

  initial pixel_addr = 0;
  initial valid_hit = 0;

  reg reading = 0;

  wire strobe_del, strobe_del2, strobe_pulse;
  assign #(10) strobe_del = strobe_i;
  assign strobe_pulse = strobe_del ^ strobe_i;
  assign #(10) strobe_del2 = strobe_del;

  always @(strobe_del2) begin
    repeat (98) begin

      reading = 1;
      pixel_addr = $urandom;  //16'hBEEF;
      valid_hit = 1'b1;
      @(posedge clear_pixel_i);
    end
    reading = 0;
    pixel_addr = 0;
    valid_hit = 1'b0;
  end

  assign pixel_addr_o = pixel_addr;
  assign valid_hit_o  = valid_hit;

  wire error;
  assign error = reading & strobe_pulse;

endmodule
