module lec_uplink_bfm #(
    parameter int NUM_HS_LINKS      = 8,
    parameter int NUM_TILE_INPUTS   = 144,
    localparam bit[1:0] TILE_DATARATE_160M = 2'b00,
    localparam bit[1:0] TILE_DATARATE_80M  = 2'b01,
    localparam bit[1:0] TILE_DATARATE_40M  = 2'b10
)(
    input  bit                      clk_10240,              //All other clocks are derived locally
    input  bit                      cfg_uplink_datarate,    //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
    input  bit[1:0]                 cfg_tile_datarate,
    input  bit[NUM_HS_LINKS-1:0]    cfg_bypass_scrambling,
    input  bit[NUM_HS_LINKS-1:0]    cfg_bypass_interleaving,
    input  bit[NUM_HS_LINKS-1:0]    cfg_bypass_fec,
    input  bit[NUM_HS_LINKS-1:0]    enable,                 //Must be asserted after PLL is locked and data is valid
    output bit[NUM_HS_LINKS-1:0]    ready,                  //Will be asserted by the module when the data is locked and correctly deserialized
    input  logic[NUM_HS_LINKS-1:0]  dat_i,
    output bit[NUM_TILE_INPUTS-1:0] dat_o
);

    //////////////////////////////////////////////////////////////////////////
    // Clock generation
    bit clk_hs;
    bit clk_5120, clk_2560, clk_1280, clk_640, clk_320, clk_160, clk_80, clk_40;

    bit [7:0] clk_div;
    always @(posedge clk_10240) begin:CLK_GEN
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
        assign clk_hs = cfg_uplink_datarate ? clk_10240 : clk_5120;
        lpgbt_data_path data_path (
            .clkIn              (clk_hs),
            .dataIn             (dat_i[l]),
            .enable             (enable[l]),
            .dataRate           (cfg_uplink_datarate),
            .bypass_scrambler   (cfg_bypass_scrambling[l]),
            .bypass_fec         (cfg_bypass_fec[l]),
            .bypass_interleaver (cfg_bypass_interleaving[l]),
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
            .ready              (ready[l])
        );

        for(genvar g=0 ; g<6 ; ++g) begin:g_channel_demux

            bit [31:0] buffer;
            int idx;
            bit clk_tile;
            int bits_per_tile;
            int tiles_per_group;

            always_comb begin
                case(cfg_tile_datarate)
                    TILE_DATARATE_160M: begin
                        clk_tile        = clk_160;
                        tiles_per_group = cfg_uplink_datarate ? 8 : 4;
                        bits_per_tile   = 4;
                    end
                    TILE_DATARATE_80M: begin
                        clk_tile        = clk_80;
                        tiles_per_group = cfg_uplink_datarate ? 16 : 8;
                        bits_per_tile   = 2;
                    end
                    TILE_DATARATE_40M: begin
                        clk_tile        = clk_40;
                        tiles_per_group = cfg_uplink_datarate ? 32 : 16;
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
