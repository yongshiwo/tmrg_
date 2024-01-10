module lec_uplink_bfm (
    lec_uplink_if uplink_if
);

    import lec_uplink_pkg::*;
    import mosaix_shared_pkg::*;

    //////////////////////////////////////////////////////////////////////////
    // Clock generation
    bit clk_hs;
    bit clk_5120, clk_2560, clk_1280, clk_640, clk_320, clk_160, clk_80, clk_40;

    bit [7:0] clk_div;
    always @(posedge uplink_if.clk_10240) begin:CLK_GEN
      clk_div <= clk_div - 8'd1;
    end
    assign clk_5120 = clk_div[0];
    assign clk_2560 = clk_div[1];
    assign clk_1280 = clk_div[2];
    assign clk_640  = clk_div[3];
    assign clk_320  = clk_div[4];
    assign clk_160  = clk_div[5];
    assign clk_80   = clk_div[6];
    assign clk_40   = clk_div[7];
    //////////////////////////////////////////////////////////////////////////





    //////////////////////////////////////////////////////////////////////////
    // lpGBT decoding and data recovery

    //Each lpgbt link has 6 groups and each group can contain data from 4 to 32
    //tiles depending on uplink bandwidth and tile datarate.
    //  ------------------------------------------------------------------------
    // | Up-link bandwidth (Gbps)  | 5.12 | 5.12 | 5.12 | 10.24 | 10.24 | 10.24 |
    // | ------------------------- | ---- | ---- | ---- | ----- | ----- | ----- |
    // | Tile bandwidth (Mbps)     | 40   | 80   | 160  | 40    | 80    | 160   |
    // | Maximum number of tiles   | 96   | 48   | 24   | 192   | 96    | 48    |
    // | Number of tiles per group | 16   | 8    | 4    | 32    | 16    | 8     |
    //  ------------------------------------------------------------------------
    bit [NUM_HS_LINKS-1:0] [5:0] [31:0] lpgbt_data;
    for(genvar l=0 ; l<NUM_HS_LINKS ; ++l) begin:g_lpgbt
        bit [5:0] [31:0] group; //6 eRX groups in lpgbt with FEC12 @10G or @5G
        bit clk_hs;
        bit clk_40_recov;
        assign clk_hs = uplink_if.cfg_uplink_datarate ? uplink_if.clk_10240 : clk_5120;
        lpgbt_data_path data_path (
            .clkIn              (clk_hs),
            .dataIn             (uplink_if.dat_i[l]),
            .enable             (uplink_if.enable[l]),
            .dataRate           (uplink_if.cfg_uplink_datarate),
            .bypass_scrambler   (uplink_if.cfg_bypass_scrambling[l]),
            .bypass_fec         (uplink_if.cfg_bypass_fec[l]),
            .bypass_interleaver (uplink_if.cfg_bypass_interleaving[l]),
            .G0                 (group[l][0]),
            .G1                 (group[l][1]),
            .G2                 (group[l][2]),
            .G3                 (group[l][3]),
            .G4                 (group[l][4]),
            .G5                 (group[l][5]),
            .G6                 (),
            .EC                 (),
            .IC                 (),
            .clkOut             (clk_40_recov),
            .ready              (uplink_if.ready[l])
        );

        for(genvar g=0 ; g<6 ; ++g) begin:g_channel_demux

            bit [31:0] buffer;
            int idx;
            bit clk_tile;
            int bits_per_tile;
            int tiles_per_group;

            always_comb begin
                case(uplink_if.cfg_tile_datarate)
                    TILE_UPLINK_DATARATE_160M: begin
                        clk_tile        = clk_160;
                        tiles_per_group = uplink_if.cfg_uplink_datarate ? 8 : 4;
                        bits_per_tile   = 4;
                    end
                    TILE_UPLINK_DATARATE_80M: begin
                        clk_tile        = clk_80;
                        tiles_per_group = uplink_if.cfg_uplink_datarate ? 16 : 8;
                        bits_per_tile   = 2;
                    end
                    TILE_UPLINK_DATARATE_40M: begin
                        clk_tile        = clk_40;
                        tiles_per_group = uplink_if.cfg_uplink_datarate ? 32 : 16;
                        bits_per_tile   = 1;
                    end
                    default: begin
                        clk_tile        = 1'b0;
                        tiles_per_group = 0;
                        bits_per_tile   = 0;
                    end
                endcase
            end

            always@(posedge clk_40_recov) begin
                buffer  <= group[g];
                idx     <= bits_per_tile ? bits_per_tile-1 : 0;
            end

            always@(posedge clk_tile) begin
                for(int t=0 ; t<tiles_per_group ; ++t) begin
                    lpgbt_data[l][g][t] <= buffer[t*bits_per_tile + idx];
                end
                idx <= idx-1;
            end
        end
    end
    //////////////////////////////////////////////////////////////////////////

endmodule
