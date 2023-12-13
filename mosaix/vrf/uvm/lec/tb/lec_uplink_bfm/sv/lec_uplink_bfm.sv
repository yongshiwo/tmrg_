module lec_uplink_bfm #(
    parameter int NUM_HS_LINKS      = 8,
    parameter int NUM_TILE_INPUTS   = 144
)(
    input  bit                      clk_10240,              //All other clocks are derived locally
    input  bit[NUM_HS_LINKS-1:0]    cfg_datarate,           //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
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

    assign clk_hs = cfg_datarate ? clk_10240 : clk_5120;
    //////////////////////////////////////////////////////////////////////////


    bit [NUM_HS_LINKS-1:0] [5:0] [7:0] channel; //Each lpgbt link has 6 groups and each group has 4 channels @5G and 8 channel @10G
    for(genvar i=0 ; i<NUM_HS_LINKS ; ++i) begin:g_lpgbt
        bit [5:0] [31:0] group; //6 eRX groups in lpgbt with FEC12 @10G or @5G
        bit clk_hs;
        bit clk_recov;
        assign clk_hs = cfg_datarate[i] ? clk_10240 : clk_5120;
        lpgbt_data_path data_path (
            .clkIn              (clk_hs),
            .dataIn             (dat_i[i]),
            .enable             (enable[i]),
            .dataRate           (cfg_datarate[i]),
            .bypass_scrambler   (cfg_bypass_scrambling[i]),
            .bypass_fec         (cfg_bypass_fec[i]),
            .bypass_interleaver (cfg_bypass_interleaving[i]),
            .G0                 (group[i][0]),
            .G1                 (group[i][1]),
            .G2                 (group[i][2]),
            .G3                 (group[i][3]),
            .G4                 (group[i][4]),
            .G5                 (group[i][5]),
            .G6                 (),
            .EC                 (),
            .IC                 (),
            .clkOut             (clk_recov),
            .ready              (ready[i])
        );

        for(genvar g=0 ; g<6 ; ++g) begin:g_channel_demux
            bit [31:0] buffer;
            int idx;

            always@(posedge clk_recov) begin
                buffer  <= group[g];
                idx     <= 3;
            end

            //////////////////////////////////////////////////////////
            // At 10G, lpgbt_rx deserializes 32 bits per egroup.
            // These 32 bits organized as follows:
            //      {c[7][3:0], c[6][3:0], ..., c[0][3:0]}
            //
            // At 5G, lpgbt_rx deserializes 16 bits per egroup.
            // These 32 bits in a egroup are organized as follows:
            //      {16'h0, c[3][3:0], c[2][3:0], c[1][3:0], c[0][3:0]}
            always@(posedge clk_160) begin
                for(int c=0 ; c<(cfg_datarate[i] ? 8 : 4) ; ++c) begin
                    channel[i][g][c] <= buffer[c*4 + idx];
                end
                idx <= idx-1;
            end
        end
    end

endmodule
