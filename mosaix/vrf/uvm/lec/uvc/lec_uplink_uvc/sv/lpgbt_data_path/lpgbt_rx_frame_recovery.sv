module lpgbt_rx_frame_recovery (
    input  logic        dataRate, //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
    input  logic        clkHs,
    input  logic        enable,
    input  logic        dataIn,
    output logic[255:0] frame,
    output logic        clkOut,
    output logic        locked
);

    `include "uvm_macros.svh"
    import uvm_pkg::*;

    bit cntrEn;
    int frameSz;
    int cntrPh;
    bit clkEn;

    parameter HDR_MATCH_CNT = 32; //Number of frames to check to confirm hdr in phase

    initial begin : HEADER_SEARCH
        bit [1:0] h;
        int hdr_confidence[256];
        int idx[$];
        locked = 1'b0;
        wait (enable == 1'b1); //wait for data to be stable
        frameSz = dataRate ? 256 : 128;
        cntrEn = 1'b1;
        for(int i=0 ; i<frameSz*HDR_MATCH_CNT ; ++i) begin
            @(posedge clkHs) h = {h[0], dataIn};
            if(h == 2'b10) begin
                hdr_confidence[(i-1)%frameSz]++;
            end
        end
        idx = hdr_confidence.find_index with (item == HDR_MATCH_CNT);
        if(idx.size() != 1) begin
            int max[$], max_locations[$];
            string err_msg;

            if(idx.size() == 0) begin
                err_msg = {err_msg, "Frame aligner could not lock. "};
            end else begin
                err_msg = {err_msg, "Multiple locations with potential headers. "};
            end
            err_msg = {err_msg, "Header confidence levels:\n"};
            for(int r=0 ; r<16 ; ++r) begin
                for(int c=0 ; c<16 ; ++c) begin
                    int i;
                    i = c*16 + r;
                    err_msg = $sformatf("%s%4d : %2d |", err_msg, i, hdr_confidence[i]);
                end
                err_msg = {err_msg, "\n"};
            end
            max =  hdr_confidence.max();
            max_locations = hdr_confidence.find_index with (item == max[0]);
            err_msg = $sformatf("%s max = %p : %0d", err_msg, max_locations, max[0]);

            `uvm_fatal($sformatf("%m"), err_msg)
        end
        clkEn = 1'b1;
        cntrPh = idx[0] - 1;
        repeat(4) @(posedge clkOut);
        locked = 1'b1;
    end

    bit [8:0] cntr, cntrNext;
    bit clk, clkNext;

    assign clkOut = clk;

    always @(posedge clkHs) begin : CLK_DIV_REG
        cntr <= cntrNext;
        clk  <= clkNext;
    end

    always_comb begin : CLK_DIV_COMB
        if(cntrEn) begin
            if(cntr == frameSz-1) begin
                cntrNext = 9'b0;
            end else begin
                cntrNext = cntr + 1'b1;
            end
        end

        if(clkEn) begin
            if(cntr == cntrPh) begin
                clkNext = 1'b1;
            end else if(cntr == (cntrPh+(frameSz/2))%frameSz) begin
                clkNext = 1'b0;
            end else begin
                clkNext = clk;
            end
        end
    end

    bit [127:0] frame128;
    bit [255:0] frame256;

    always @(posedge clkHs) begin : DSER
        frame128 <= {frame128[126:0], dataIn};
        frame256 <= {frame256[254:0], dataIn};
    end

    always @(posedge clk) begin : FRAME
        if(enable == 1'b0) begin
            frame <= 256'b0;
        end else if(frameSz == 128) begin
            frame <= {128'b0, frame128};
        end else begin
            frame <= frame256;
        end
    end

    always @(negedge clk) begin : HDR_CHECK
        bit [1:0] hdr;
        hdr = (frameSz == 128) ? frame[127:126] : frame[255:254];
        if(hdr != 2'b10) begin
            `uvm_info($sformatf("%m"), $psprintf("Illegal header 2'b%2b", hdr), UVM_MEDIUM)
            #10ns;
            `uvm_fatal($sformatf("%m"), $psprintf("Illegal header 2'b%2b", hdr))
        end
    end
endmodule
