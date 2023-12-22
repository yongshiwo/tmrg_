module lpgbt_data_path (
    input  logic        clkIn,
    input  logic        dataIn,
    input  logic        enable,
    input  logic        dataRate, //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
    input  logic        bypass_scrambler,
    input  logic        bypass_fec,
    input  logic        bypass_interleaver,
    output logic        clkOut,
    output logic [31:0] G0,
    output logic [31:0] G1,
    output logic [31:0] G2,
    output logic [31:0] G3,
    output logic [31:0] G4,
    output logic [31:0] G5,
    output logic [31:0] G6,
    output logic  [1:0] EC,
    output logic  [1:0] IC,
    output logic        ready
);

    logic         fecMode;  //1'b0: FEC5, 1'b1: FEC12
    logic [233:0] dataFec5, dataFec5_dec;
    logic [205:0] dataFec12, dataFec12_dec;
    logic  [19:0] fec5;
    logic  [47:0] fec12;
    logic [233:0] dataFec5_descr;
    logic [205:0] dataFec12_descr;
    logic recovData, recovClk;
    logic [255:0] frame;
    logic enable_frame_recovery;

    assign fecMode = 1'b1; //only FEC12 supported in MOSAIX

    lpgbt_rx_cdr CDR (
        .enable(enable),
        .ready(enable_frame_recovery),
        .clkIn(clkIn),
        .dataIn(dataIn),
        .dataOut(recovData),
        .clkOut(recovClk)
    );

    lpgbt_rx_frame_recovery FRAME_RECOV (
        .dataRate(dataRate),
        .clkHs(recovClk),
        .enable(enable_frame_recovery),
        .dataIn(recovData),
        .clkOut(clkOut),
        .frame(frame),
        .locked(ready)
    );

    upLinkDeinterleaver_mockup UL_DEINT (
        .upLinkFrame(frame),
        .dataRateMode(dataRate),
        .fecMode(fecMode),
        .bypass(bypass_interleaver),
        .clk(clkOut),
        .dataFec5(dataFec5),
        .dataFec12(dataFec12),
        .fec5(fec5),
        .fec12(fec12)
    );

    upLinkFECDecoder_mockup UL_DECDR (
        .dataFec5(dataFec5),
        .dataFec12(dataFec12),
        .fec5(fec5),
        .fec12(fec12),
        .drMode(dataRate),
        .DECODED_dataFec5(dataFec5_dec),
        .DECODED_dataFec12(dataFec12_dec)
    );

    logic [233:0] dataFec5_scr;
    logic [205:0] dataFec12_scr;

    assign dataFec5_scr = bypass_fec ? dataFec5 : dataFec5_dec;
    assign dataFec12_scr = bypass_fec ? dataFec12 : dataFec12_dec;

    upLinkDescrambler_mockup UL_DESCR (
        .clk(clkOut),
        .scrambledDataFec5(dataFec5_scr),
        .scrambledDataFec12(dataFec12_scr),
        .fecMode(fecMode),
        .txDataRate(dataRate),
        .bypass(bypass_scrambler),
        .descrambledDataFec5(dataFec5_descr),
        .descrambledDataFec12(dataFec12_descr)
    );

    mockupDataRouter DR (
        .dataFec5(dataFec5_descr),
        .dataFec12(dataFec12_descr),
        .fecMode(fecMode),
        .dataRate(dataRate),
        .G0(G0),
        .G1(G1),
        .G2(G2),
        .G3(G3),
        .G4(G4),
        .G5(G5),
        .G6(G6),
        .IC(IC),
        .EC(EC)
    );

endmodule
