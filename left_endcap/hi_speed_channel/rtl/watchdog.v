module watchdog (
    input clk_i,
    input rst_i,
    input enable_i,
    input lock_dll_gwt_psi_i,
    input [23:0] lock_dll_data_agg_i,
    output [4:0] wdg_count_o,
    output rst_dll_gwt_psi_o,
    output rst_dll_data_agg_o
);

  reg rst_dll_gwt_psi, rst_dll_data_agg;
  reg [4:0] wdg_count;
  reg cnt;


  always @(posedge clk_i) begin
    if (rst_i) begin
      rst_dll_gwt_psi <= #1 0;
      rst_dll_data_agg <= #1 0;
      wdg_count <= #1 0;
      cnt <= #1 0;
    end else if (!enable_i) begin
      rst_dll_gwt_psi <= #1 0;
      rst_dll_data_agg <= #1 0;
      cnt <= #1 0;
    end else if (!lock_dll_gwt_psi_i) begin
      if (cnt) begin
        rst_dll_gwt_psi <= #1 1;
        rst_dll_data_agg <= #1 1;
        wdg_count <= #1 wdg_count + 1;
      end else begin
        cnt <= #1 cnt + 1;
      end
    end else if (lock_dll_data_agg_i != 24'hFF_FFFF) begin
      if (cnt) begin
        rst_dll_gwt_psi <= #1 0;
        rst_dll_data_agg <= #1 1;
        wdg_count <= #1 wdg_count + 1;
      end else begin
        cnt <= #1 cnt + 1;
      end
    end else begin
      rst_dll_gwt_psi <= #1 0;
      rst_dll_data_agg <= #1 0;
      cnt <= #1 0;
    end
  end

  assign rst_dll_gwt_psi_o = rst_dll_gwt_psi;
  assign rst_dll_data_agg_o = rst_dll_data_agg;
  assign wdg_count_o = wdg_count;

endmodule
