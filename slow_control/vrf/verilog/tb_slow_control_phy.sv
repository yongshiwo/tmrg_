`timescale 1ns/1ps

module tb_slow_control_phy;

timeunit 1ns;
timeprecision 1ps;

//=============================================================================
//                         Test Bench Internal Signals
//=============================================================================
logic clk_i,clk_i_ideal, clk_i_jitter,clk_tb,clk_tb_jitter,clk_tb_ideal;
logic rst_n;
logic wr_nrz_i;
logic wr_i;
logic rd_o;
logic clk_o;
logic wr_o;
logic rd_i;

//=============================================================================
//                              Local Parameters
//=============================================================================
localparam clock_period = 6.25;
localparam data_period  = 400;
localparam jitter       = 1;
localparam idle_size    = 8;
localparam transmission_size = 16;

slow_control_phy #(.IDLE_SIZE (idle_size)) dut(
//pm_phy_overs dut(
.rst_n  (rst_n),
.clk_i  (clk_i),
.wr_i   (wr_i),
.rd_o   (rd_o),
.clk_o  (clk_o),
.wr_o   (wr_o),
.rd_i    (rd_i)
);

//clk_i generation
clk_gen #(
       .CLK_PERIOS_PS(clock_period*1000)
   ) i_clk_gen (
       .clk_ideal  (clk_i_ideal ),
       .clk_jitter (clk_i_jitter)
   );
assign clk_i = clk_i_jitter;

clk_gen #(
        .CLK_PERIOS_PS(data_period*1000),
        .MAX_JITTER_PS(100)
    ) tb_clk_gen (
        .clk_ideal  (clk_tb_ideal ),
        .clk_jitter (clk_tb_jitter)
    );
assign clk_tb = clk_tb_jitter;

logic [29:0] data_test;
logic [999:0] data [0:0];
int delay,i,k;

initial begin
    //$readmemb("/projects/TOWER65/devel65/V1.0Tests/workAreas/itsiokan/tpsco65isc_digital_examples/matrix_periphery_collection/slow_control/pm_phy/random_bin.txt",data);
   data_test = 30'b10100_00000_00000_00000_10101_11100;

i=0;
k=0;
wr_nrz_i = 0;
rst_n = 1;
//#1009 rst_n = 0;
#(data_period*20.5) rst_n = 0;
#400000 rst_n = 1;
#9000 rst_n = 0;
#950000 $finish;
end

///wr_i driver
always @(posedge clk_tb) begin
    if (rst_n) begin
        i = 0;
        wr_nrz_i = 0;
    end
    else begin
        if (i==0) begin
            wr_nrz_i = 0;
        end
        else begin
            wr_nrz_i = data_test[i];
        end
    end
end
assign wr_i = wr_nrz_i^clk_tb;

//rd_i driver
always @(posedge clk_o) begin
        rd_i = $urandom();
end

logic rd_o_nrz;
assign rd_o_nrz = rd_o ^ clk_o;

endmodule
