module mockupDataRouter (input      [233:0]  dataFec5,
                         input      [205:0]  dataFec12,
                   input               fecMode,
                   input               dataRate,
                   output reg  [31:0]  G0,
                   output reg  [31:0]  G1,
                   output reg  [31:0]  G2,
                   output reg  [31:0]  G3,
                   output reg  [31:0]  G4,
                   output reg  [31:0]  G5,
                   output reg  [31:0]  G6,
                   output reg   [1:0]  EC,
                   output reg   [1:0]  IC);

    localparam FEC5     = 1'b0;
    localparam FEC12    = 1'b1;
    localparam TX_5G12  = 1'b0;
    localparam TX_10G24 = 1'b1;

    always @(dataRate or dataFec5 or dataFec12)
        begin
            case(fecMode)
                FEC5:
                    begin
                        G0 = (dataRate == TX_5G12) ? {16'd0, dataFec5[15:0]}   : dataFec5[31:0];
                        G1 = (dataRate == TX_5G12) ? {16'd0, dataFec5[31:16]}  : dataFec5[63:32];
                        G2 = (dataRate == TX_5G12) ? {16'd0, dataFec5[47:32]}  : dataFec5[95:64];
                        G3 = (dataRate == TX_5G12) ? {16'd0, dataFec5[63:48]}  : dataFec5[127:96];
                        G4 = (dataRate == TX_5G12) ? {16'd0, dataFec5[79:64]}  : dataFec5[159:128];
                        G5 = (dataRate == TX_5G12) ? {16'd0, dataFec5[95:80]}  : dataFec5[191:160];
                        G6 = (dataRate == TX_5G12) ? {16'd0, dataFec5[111:96]} : dataFec5[223:192];
                        EC = (dataRate == TX_5G12) ? dataFec5[113:112] : dataFec5[231:230];
                        IC = (dataRate == TX_5G12) ? dataFec5[115:114] : dataFec5[233:232];
                    end
                FEC12:
                    begin
                        G0 = (dataRate == TX_5G12) ? {16'd0, dataFec12[15:0]}   : dataFec12[31:0];
                        G1 = (dataRate == TX_5G12) ? {16'd0, dataFec12[31:16]}  : dataFec12[63:32];
                        G2 = (dataRate == TX_5G12) ? {16'd0, dataFec12[47:32]}  : dataFec12[95:64];
                        G3 = (dataRate == TX_5G12) ? {16'd0, dataFec12[63:48]}  : dataFec12[127:96];
                        G4 = (dataRate == TX_5G12) ? {16'd0, dataFec12[79:64]}  : dataFec12[159:128];
                        G5 = (dataRate == TX_5G12) ? {16'd0, dataFec12[95:80]}  : dataFec12[191:160];
                        G6 = 32'd0;
                        EC = (dataRate == TX_5G12) ? dataFec12[99:98]   : dataFec12[203:202];
                        IC = (dataRate == TX_5G12) ? dataFec12[101:100] : dataFec12[205:204];
                    end
            endcase
        end

endmodule
