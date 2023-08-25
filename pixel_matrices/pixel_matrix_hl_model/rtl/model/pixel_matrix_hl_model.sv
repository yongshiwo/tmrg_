/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/08/16 Adithya Pulli   : Created                                       *
**  2023/08/24 Adithya Pulli   : Updated based new IO requirements             *
**                                                                             *
********************************************************************************/
module pixel_matrix_hl_model #(
    parameter NumberOfCols = 64,
    parameter NumberOfRows = 512,
    parameter NumberOfDoubleCols = NumberOfCols/2,
    parameter DColRowAddrBitW = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW = $clog2(NumberOfRows)
) (
    // Connections to periphery (all signals are active high)
    // ---------- Matrix readout ----------
    input  logic [NumberOfDoubleCols-1:0]                   perip_frame_i,          // frame pulse
    input  logic [NumberOfDoubleCols-1:0]                   perip_pix_rst_i,        // clear pixel after readout
    input  logic [NumberOfDoubleCols-1:0]                   perip_clr_int_i,        // global integration FF clear, level sensitive
    input  logic [NumberOfDoubleCols-1:0]                   perip_clr_ro_i,         // global readout FF clear, level sensitive
    output logic [NumberOfDoubleCols*DColRowAddrBitW-1:0]   perip_hit_row_addr_o,   // row addr of pixel with a hti (1 per double col)
    output logic [NumberOfDoubleCols-1:0]                   perip_hit_valid_o,      // high if there is data
    // ---------- Matrix pulsing ----------
    input  logic [NumberOfDoubleCols-1:0]                   perip_pulse_cmd_i,      // Pulse command
    input  logic                                            perip_dpulse_sel_i,     // Pulse command drives dpulse instead of apulse
    // ---------- Matrix config  ----------
    input  logic                                            perip_cfg_data_i,       // configuration data
    input  logic [NumberOfCols-1:0]                         perip_cfg_col_sel_i,    // col address where configuration has to be applied
    input  logic                                            perip_cfg_pulse_en_i,   // select pulse_en latch
    input  logic                                            perip_cfg_mask_i,       // select mask latch
    input  logic [SColRowAddrBitW-1:0]                      perip_cfg_row_addr_i,   // row address where cfg_pulse_en and cfg_mask have to be applied

    // Connections from BIAS unit
    // ---------- BIAS to AFE  ----------
    input  logic [NumberOfDoubleCols-1:0]                   ubias_ibias_i,          // IBIAS
    input  logic [NumberOfDoubleCols-1:0]                   ubias_ireset_i,         // IRESET
    input  logic [NumberOfDoubleCols-1:0]                   ubias_idb_i,            // IDB
    input  logic [NumberOfDoubleCols-1:0]                   ubias_ibiasn_i,         // IBIASN
    input  logic [NumberOfDoubleCols-1:0]                   ubias_vs_i,             // VS
    input  logic [NumberOfDoubleCols-1:0]                   ubias_vrcas_i,          // VRCAS
    input  logic [NumberOfDoubleCols-1:0]                   ubias_vcasb_i,          // VCASB
    input  logic [NumberOfDoubleCols-1:0]                   ubias_vcasn_i,          // VCASN
    input  logic [NumberOfDoubleCols-1:0]                   ubias_vpulseh_i,        // VPULSEH
    input  logic [NumberOfDoubleCols-1:0]                   ubias_vpulsel_i         // VPULSEL
);

    //AFE internal signals
    bit   [NumberOfRows-1:0][NumberOfCols-1:0] i_hit;

    //Digital Pixel IOs
    logic [NumberOfRows-1:0][NumberOfCols-1:0] disc_out_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] frame_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] clr_int_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] clr_ro_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] pix_rst_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] state;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] row_sel1_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] row_sel2_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] col_sel_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] cdata;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] pulse_cmd;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] apulse_gated_b;

    //Digital Pixel internal signals
    logic [NumberOfRows-1:0][NumberOfCols-1:0] reg_pulse;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] reg_mask;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] i_reg_d;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] i_reg_q;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] i_reg_q_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] i_reg_ck;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] i_reg_ck_last; //only used for flop modeling
    logic [NumberOfRows-1:0][NumberOfCols-1:0] r_reg_d;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] r_reg_q;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] r_reg_q_b;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] r_reg_ck;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] r_reg_ck_last; //only used for flop modeling
    logic [NumberOfRows-1:0][NumberOfCols-1:0] p_latch_d;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] p_latch_en;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] p_latch_q;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] m_latch_d;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] m_latch_en;
    logic [NumberOfRows-1:0][NumberOfCols-1:0] m_latch_q;

    `define MUX(SEL, I0, I1) ( ((~(SEL))&(I0)) | ((SEL)&(I1)) )
    `define NOR(I0, I1) ( ~((I0) | (I1)) )
    `define NAND(I0, I1) ( ~((I0) & (I1)) )

    ///////////////////////////////////////////////////////////////////////////////////////////////////
    //Analog pixel logic
    assign disc_out_b   = ~i_hit; //TODO: Add support for apulse
    ///////////////////////////////////////////////////////////////////////////////////////////////////

    ///////////////////////////////////////////////////////////////////////////////////////////////////
    //Digital pixel logic

    //Memory cells random initilization
    initial begin
        foreach(i_reg_q[row,col]) begin
            if($test$plusargs("MATRIX_INIT_RAND")) begin
                i_reg_q[row][col]   = $urandom();
                r_reg_q[row][col]   = $urandom();
                p_latch_q[row][col] = $urandom();
                m_latch_q[row][col] = $urandom();
            end else begin
                i_reg_q[row][col]   = 1'b0;
                r_reg_q[row][col]   = 1'b0;
                p_latch_q[row][col] = 1'b0;
                m_latch_q[row][col] = 1'b0;
            end
        end
    end

    //Integration register
    assign i_reg_q_b    = ~i_reg_q;
    assign i_reg_d      = i_reg_q_b;
    assign i_reg_ck     = ~(`MUX(i_reg_q_b, frame_b, disc_out_b)); //TODO: Add support for dpulse

    always @(i_reg_ck or clr_int_b) begin
        foreach(i_reg_q[row,col]) begin
            if(clr_int_b[row][col] === 1'b0) begin
                i_reg_q[row][col] <= 1'b0;
            end else if((i_reg_ck[row][col] === 1'b1) && (i_reg_ck_last[row][col] === 1'b0)) begin //posedge of ck
                i_reg_q[row][col] <= i_reg_d[row][col];
            end
        end
        i_reg_ck_last <= #1 i_reg_ck;
    end

    //Readout register
    assign r_reg_q_b    = ~r_reg_q;
    assign r_reg_d      = `NOR(i_reg_q_b, r_reg_q);
    assign r_reg_ck     = ~(`MUX(r_reg_q_b, pix_rst_b, frame_b));

    always @(r_reg_ck or clr_ro_b) begin
        foreach(r_reg_q[row,col]) begin
            if(clr_ro_b[row][col] === 1'b0) begin
                r_reg_q[row][col] <= 1'b0;
            end else if((r_reg_ck[row][col] === 1'b1) && (r_reg_ck_last[row][col] === 1'b0)) begin //posedge of ck
                r_reg_q[row][col] <= r_reg_d[row][col];
            end
        end
        r_reg_ck_last <= #1 r_reg_ck;
    end

    //Masked output
    assign state = `NOR(r_reg_q_b, reg_mask);

    //Pulse EN latch
    assign p_latch_en = `NOR(row_sel1_b, col_sel_b);
    always @(p_latch_en) begin
        foreach(p_latch_q[row,col]) begin
            if(p_latch_en[row][col]) begin
                p_latch_q[row][col] <= cdata[row][col];
            end
        end
    end
    assign reg_pulse        = p_latch_q;
    assign pulse_gated_b    = `NAND(reg_pulse, pulse_cmd);

    //Mask latch
    assign m_latch_en = `NOR(row_sel2_b, col_sel_b);
    always @(m_latch_en) begin
        foreach(m_latch_q[row,col]) begin
            if(m_latch_en[row][col]) begin
                m_latch_q[row][col] <= cdata[row][col];
            end
        end
    end
    assign reg_mask = m_latch_q;
    //////////////////////////////////////////////////////////////////////////////////



    //////////////////////////////////////////////////////////////////////////////////
    //Global signals
    always_comb begin
        foreach(frame_b[row,col]) begin
            frame_b[row][col]   = ~perip_frame_i[col/2];
            clr_int_b[row][col] = ~perip_clr_int_i[col/2];
            clr_ro_b[row][col]  = ~perip_clr_ro_i[col/2];
            pulse_cmd[row][col] = perip_pulse_cmd_i[col/2];
            cdata[row][col]     = perip_cfg_data_i;
        end
    end
    //////////////////////////////////////////////////////////////////////////////////



    //////////////////////////////////////////////////////////////////////////////////
    //Priority encoder
    function automatic int row_addr_encode(int dc);
        for(int row=0 ; row<NumberOfRows ; ++row) if(state[row][2*dc]   === 1'b1) return {row[30:0], 1'b0}; //Left column
        for(int row=0 ; row<NumberOfRows ; ++row) if(state[row][2*dc+1] === 1'b1) return {row[30:0], 1'b1}; //Right column
        return 0;
    endfunction

    function automatic bit row_addr_valid(int dc);
        for(int row=0 ; row<NumberOfRows ; ++row) if(state[row][2*dc]   === 1'b1) return 1'b1; //Left column
        for(int row=0 ; row<NumberOfRows ; ++row) if(state[row][2*dc+1] === 1'b1) return 1'b1; //Right column
        return 1'b0;
    endfunction

    bit   [NumberOfDoubleCols-1:0][DColRowAddrBitW-1:0] row_addr;
    logic [NumberOfDoubleCols*DColRowAddrBitW-1:0]      perip_hit_row_addr;
    logic [NumberOfDoubleCols-1:0]                      perip_hit_valid;

    always_comb begin
        for(int dc=0 ; dc<NumberOfDoubleCols ; dc++) begin
            row_addr[dc] = row_addr_encode(dc);
            perip_hit_row_addr[dc*DColRowAddrBitW+:DColRowAddrBitW] = row_addr[dc];
            perip_hit_valid[dc]  = row_addr_valid(dc);
            foreach(pix_rst_b[row]) begin
                pix_rst_b[row][2*dc]   = 1'b0;
                pix_rst_b[row][2*dc+1] = 1'b0;
            end
            if(perip_hit_valid[dc]) begin
                int r,c;
                c = 2*dc + (row_addr[dc]/NumberOfRows);
                r = row_addr[dc]>>1;
                pix_rst_b[r][c] = ~perip_pix_rst_i[dc];
            end
        end
    end

    parameter time MOSAIX_MATRIX_HIT_ROW_ADDR_DELAY = 10ns;
    parameter time MOSAIX_MATRIX_HIT_VALID_DELAY    = 10ns;

    assign #(MOSAIX_MATRIX_HIT_ROW_ADDR_DELAY) perip_hit_row_addr_o = perip_hit_row_addr;
    assign #(MOSAIX_MATRIX_HIT_VALID_DELAY)    perip_hit_valid_o    = perip_hit_valid;
    //////////////////////////////////////////////////////////////////////////////////



    //////////////////////////////////////////////////////////////////////////////////
    //Cfg decoder
    always_comb begin
        foreach(col_sel_b[row]) col_sel_b[row] = ~perip_cfg_col_sel_i;
        foreach(row_sel1_b[row,col]) begin
            row_sel1_b[row][col] = (row==perip_cfg_row_addr_i) ? perip_cfg_pulse_en_i : 1'b1;
            row_sel2_b[row][col] = (row==perip_cfg_row_addr_i) ? perip_cfg_mask_i     : 1'b1;
        end
    end
    //////////////////////////////////////////////////////////////////////////////////

endmodule
