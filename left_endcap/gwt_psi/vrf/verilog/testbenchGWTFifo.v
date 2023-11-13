`timescale 1ns / 10fs
module testbenchGWTFifo;
  // verilog_lint: waive parameter-name-style
  parameter delay_clock640 = 3.14;
  // delay_clock640 = 3.14, 3.10, 2.32, 2.36
  reg reset, reset_data;  //> Active low asynchronous Reset
  reg clock320_in, clock320;  //> [clk320MHz];
  reg clock640_in, clock640;

  reg [7:0] data_In_8bit_a, data_In_8bit_b, data_In_8bit_c, data_In_8bit_d;

  reg q;

  wire [31:0] data_In;
  wire [7:0] data_out_pos, data_out_neg;
  wire [15:0] data_mux;

  always begin
    #0.78 clock640_in = ~clock640_in;
    //#1.04 clock640_in = ~clock640_in;
  end


  always @(clock640_in) begin
    clock640 <= #(delay_clock640) clock640_in;
  end


  always begin
    #1.56 clock320 = ~clock320;
  end



  always @(reset) reset_data <= #15 reset;


  always @(posedge clock320 or negedge reset_data) begin
    if (reset_data == 1'b0) begin
      data_In_8bit_a <= 8'b00000000;
      data_In_8bit_b <= 8'b00000000;
      data_In_8bit_c <= 8'b00000000;
      data_In_8bit_d <= 8'b00000000;
    end else begin
      data_In_8bit_b <= data_In_8bit_a + 1;
      data_In_8bit_c <= data_In_8bit_a + 2;
      data_In_8bit_d <= data_In_8bit_a + 3;
      data_In_8bit_a <= data_In_8bit_a + 4;
    end
  end


  assign data_In = {data_In_8bit_b, data_In_8bit_c, data_In_8bit_d, data_In_8bit_a};




  initial begin
    clock320_in = 1'b0;
    clock320 = 1'b0;
    clock640_in = 1'b1;
    clock640 = 1'b1;
    reset = 1'b0;
    reset_data = 1'b0;



    #4.6       reset = 1'b1;
    #88 reset = 1'b0;
    #12 reset = 1'b1;
    #88 reset = 1'b0;
    #13.26     reset = 1'b1;
    #88 reset = 1'b0;
    #11.93     reset = 1'b1;
    #88 reset = 1'b0;
    #13.35     reset = 1'b1;
    #88 reset = 1'b0;
    #11.9      reset = 1'b1;






    #100 $finish;
  end

  GWTFifo block_0 (
      .data_in(data_In),
      .GWTEnable(1'b1),
      .reset(reset),
      .clk_wrt(clock320),  /*.data_mux (data_mux),*/
      .clk_read(clock640),
      .data_out_pos(data_out_pos),
      .data_out_neg(data_out_neg)
  );



  GWTSerializer block_1 (
      .data_in_pos(data_out_pos),
      .data_in_neg(data_out_neg),
      .clk(clock640),
      .reset(reset),
      .data_out(data_out_ser)
  );

  // -----------------------------------------------------------------------------

  wire rst_w_sync, rst_r_sync;
  wire        full_w;
  wire        sdata;
  wire [15:0] rdata;
  wire [ 7:0] rdata_p;
  reg  [ 7:0] rdata_n;

  ni_sync_rst_m #(
      .TECH_LIB_VEND_P("BEHAVIORAL"),
      .SYNC_STAGES_P  (2)
      //  .RSTSYNC_ALEVEL_P (`GD_RST_ALEVEL_C)
  ) rst_w_sync_u (
      .clk_i    (clock320),
      .rst_in_i (reset),
      .rst_out_o(rst_w_sync)
  );

  ni_sync_rst_m #(
      .TECH_LIB_VEND_P("BEHAVIORAL"),
      .SYNC_STAGES_P  (2)
      //  .RSTSYNC_ALEVEL_P (`GD_RST_ALEVEL_C)
  ) rst_r_sync_u (
      .clk_i    (clock640),
      .rst_in_i (rst_w_sync),
      .rst_out_o(rst_r_sync)
  );

  // DUT
  ni_stream_afifo_m #(
      .WDATA_WIDTH_P(32)
  ) dut (
      // Write interface
      .clk_w_i(clock320),
      .rst_w_i(rst_w_sync),
      .en_i   (1'b1),
      .wdata_i(data_In),
      // Read interface
      .clk_r_i(clock640),
      .rst_r_i(rst_r_sync),
      .rdata_o(rdata)
  );

  assign rdata_p = rdata[7:0];
  always @(posedge ~clock640 or `GD_RST_FEDGE_C(
      rst_r_sync)
  )
  begin
    if (`GD_RST_ACTIVE_C(rst_r_sync)) begin
      rdata_n <= 8'h00;
    end else begin
      rdata_n <= rdata[15:8];
    end
  end

  GWTSerializer serializer_u (
      .clk        (clock640),
      .reset      (rst_r_sync),
      .data_in_pos(rdata_p),
      .data_in_neg(rdata_n),
      .data_out   (sdata)
  );

  always @clock640 begin
    if (sdata != data_out_ser)
      $display(
          "%t ATTENTION: sdata = %b is NOT equal to data_out_ser = %b!", $time, sdata, data_out_ser
      );
    //  else
    //    $display("%t sdata = %b is equal to data_out_ser = %b.", $time, sdata, data_out_ser);
    if (full_w) $display("%t ATTENTION: FIFO full flag is high!", $time);
  end

endmodule


