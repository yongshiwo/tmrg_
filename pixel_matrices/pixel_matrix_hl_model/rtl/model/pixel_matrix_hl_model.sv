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
**                                                                             *
********************************************************************************/

module pixel_matrix_hl_model #(
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows = 512,
    parameter AddrBitWidth = $clog2(NumbersOfRows) + 1
) (
    // inouts
    input  logic [NumbersOfDoubleColumns-1:0]               pe_frame_pulse_i,       // frame pulse
    input  logic [NumbersOfDoubleColumns-1:0]               pe_pixel_reset_bar_i,   // clear pixel per submatrix
    input  logic [NumbersOfDoubleColumns-1:0]               pe_clear_intg_i,        // global integration FF clear, level sensitive
    input  logic [NumbersOfDoubleColumns-1:0]               pe_clear_ro_i,          // global readout FF clear, level sensitive
    output logic [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr_o,        // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
    output logic [NumbersOfDoubleColumns-1:0]               pe_valid_hit_o,         // high if there is data

    // configuration of MASK and PULSE_EN
    input  logic [NumbersOfDoubleColumns-1:0]               cfg_cdata_i,            // configuration data
    input  logic                                            cfg_sel_pulse_en_i,     // select pulse_en latch
    input  logic                                            cfg_sel_mask_i,         // select mask latch
    input  logic [$clog2(NumbersOfRows)-1:0]                cfg_row_addr_i,         // row address where cfg_sel has to be applied
    input  logic [2*NumbersOfDoubleColumns-1:0]             cfg_col_sel_i,          // col select for configuration
    input  logic [NumbersOfDoubleColumns-1:0]               cmd_pulse_i             // pulse command
);

    //////////////////////////////////////////////////////////////////////////////////
    // PIXEL LOGIC
    parameter int NUM_ROWS = NumbersOfRows;
    parameter int NUM_COLS = 2*NumbersOfDoubleColumns;

    bit   [NUM_ROWS-1:0][NUM_COLS-1:0] i_hit;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] disc_out;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] frame;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] clr_int_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] clr_ro_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] pix_rst;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] state;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] row_sel1_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] row_sel2_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] col_sel_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] cdata;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] reg_pulse;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] reg_mask;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] pulse_cmd;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] pulse_gated_b;

    //Integration register
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] i_reg_d;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] i_reg_q;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] i_reg_q_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] i_reg_ck_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] i_reg_ck_b_last; //only used for flop modeling

    `define MUX(SEL, I0, I1) ( ((~(SEL))&(I0)) | ((SEL)&(I1)) )
    assign i_reg_q_b    = ~i_reg_q;
    assign i_reg_d      = i_reg_q_b;
    assign disc_out     = i_hit; //TODO: Add support for pulse
    assign i_reg_ck_b   = `MUX(i_reg_q_b, frame, disc_out);

    always @(i_reg_ck_b or clr_int_b) begin
        foreach(i_reg_q[row,col]) begin
            if(clr_int_b[row][col] === 1'b0) begin
                i_reg_q[row][col] <= 1'b0;
            end else if((i_reg_ck_b[row][col] === 1'b0) && (i_reg_ck_b_last[row][col] === 1'b1)) begin
                i_reg_q[row][col] <= i_reg_d[row][col];
            end
        end
        i_reg_ck_b_last <= #1 i_reg_ck_b;
    end

    initial begin
        foreach(i_reg_q[row,col]) begin
            if($test$plusargs("MATRIX_INIT_RAND")) begin
                i_reg_q[row][col] = $urandom();
            end else begin
                i_reg_q[row][col] = 1'b0;
            end
        end
    end

    //Readout register
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] r_reg_d;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] r_reg_q;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] r_reg_q_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] r_reg_ck_b;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] r_reg_ck_b_last; //only used for flop modeling

    assign r_reg_q_b    = ~r_reg_q;
    assign r_reg_d      = ~(i_reg_q_b | r_reg_q);
    assign r_reg_ck_b   = `MUX(r_reg_q_b, pix_rst, frame);

    always @(r_reg_ck_b or clr_ro_b) begin
        foreach(r_reg_q[row,col]) begin
            if(clr_ro_b[row][col] === 1'b0) begin
                r_reg_q[row][col] <= 1'b0;
            end else if((r_reg_ck_b[row][col] === 1'b0) && (r_reg_ck_b_last[row][col] === 1'b1)) begin
                r_reg_q[row][col] <= r_reg_d[row][col];
            end
        end
        r_reg_ck_b_last <= #1 r_reg_ck_b;
    end

    initial begin
        foreach(r_reg_q[row,col]) begin
            if($test$plusargs("MATRIX_INIT_RAND")) begin
                r_reg_q[row][col] = $urandom();
            end else begin
                r_reg_q[row][col] = 1'b0;
            end
        end
    end

    //Masked output
    assign state = ~(r_reg_q_b|reg_mask);

    //Configuration
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] p_latch_d;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] p_latch_en;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] p_latch_q;

    assign p_latch_en = ~(row_sel1_b|col_sel_b);
    always @(p_latch_en) begin
        foreach(p_latch_q[row,col]) begin
            if(p_latch_en[row][col]) begin
                p_latch_q[row][col] <= cdata[row][col];
            end
        end
    end
    assign reg_pulse = p_latch_q;
    assign pulse_gated_b = ~(reg_pulse&pulse_cmd);
    initial begin
        foreach(p_latch_q[row,col]) begin
            if($test$plusargs("MATRIX_INIT_RAND")) begin
                p_latch_q[row][col] = $urandom();
            end else begin
                p_latch_q[row][col] = 1'b0;
            end
        end
    end

    logic [NUM_ROWS-1:0][NUM_COLS-1:0] m_latch_d;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] m_latch_en;
    logic [NUM_ROWS-1:0][NUM_COLS-1:0] m_latch_q;

    assign m_latch_en = ~(row_sel2_b|col_sel_b);
    always @(m_latch_en) begin
        foreach(m_latch_q[row,col]) begin
            if(m_latch_en[row][col]) begin
                m_latch_q[row][col] <= cdata[row][col];
            end
        end
    end
    assign reg_mask = m_latch_q;
    initial begin
        foreach(m_latch_q[row,col]) begin
            if($test$plusargs("MATRIX_INIT_RAND")) begin
                m_latch_q[row][col] = $urandom();
            end else begin
                m_latch_q[row][col] = 1'b0;
            end
        end
    end
    //////////////////////////////////////////////////////////////////////////////////



    //////////////////////////////////////////////////////////////////////////////////
    //Global signals
    always_comb begin
        foreach(frame[row,col]) begin
            frame[row][col]     = pe_frame_pulse_i[col/2];
            pulse_cmd[row][col] = cmd_pulse_i[col/2];
            clr_int_b[row][col] = ~pe_clear_intg_i[col/2];
            clr_ro_b[row][col]  = ~pe_clear_ro_i[col/2];
            cdata[row][col]     = cfg_cdata_i[col/2];
        end
    end
    //////////////////////////////////////////////////////////////////////////////////



    //////////////////////////////////////////////////////////////////////////////////
    //Priority encoder
    function automatic int row_addr_encode(int dc);
        for(int row=0 ; row<NUM_ROWS ; ++row) if(state[row][2*dc]   === 1'b1) return row; //Left column
        for(int row=0 ; row<NUM_ROWS ; ++row) if(state[row][2*dc+1] === 1'b1) return row+NUM_ROWS; //Right column
    endfunction

    function automatic bit row_addr_valid(int dc);
        for(int row=0 ; row<NUM_ROWS ; ++row) if(state[row][2*dc]   === 1'b1) return 1'b1; //Left column
        for(int row=0 ; row<NUM_ROWS ; ++row) if(state[row][2*dc+1] === 1'b1) return 1'b1; //Right column
        return 1'b0;
    endfunction

    bit   [NumbersOfDoubleColumns-1:0][AddrBitWidth-1:0]    row_addr;
    logic [NumbersOfDoubleColumns*AddrBitWidth-1:0]         pe_pixel_addr;
    logic [NumbersOfDoubleColumns-1:0]                      pe_valid_hit;

    always_comb begin
        for(int dc=0 ; dc<NumbersOfDoubleColumns ; dc++) begin
            row_addr[dc] = row_addr_encode(dc);
            pe_pixel_addr[dc*AddrBitWidth+:AddrBitWidth] = row_addr[dc];
            pe_valid_hit[dc]  = row_addr_valid(dc);
            foreach(pix_rst[row]) begin
                pix_rst[row][2*dc]   = 1'b0;
                pix_rst[row][2*dc+1] = 1'b0;
            end
            if(pe_valid_hit[dc]) begin
                int r,c;
                c = 2*dc + (row_addr[dc]/NUM_ROWS);
                r = (row_addr[dc]%NUM_ROWS);
                pix_rst[r][c] = ~pe_pixel_reset_bar_i[dc];
            end
        end
    end

    parameter time MOSAIX_MATRIX_PE_PIXEL_ADDR_DELAY = 10ns;
    parameter time MOSAIX_MATRIX_PE_VALID_HIT_DELAY  = 10ns;

    assign #(MOSAIX_MATRIX_PE_PIXEL_ADDR_DELAY) pe_pixel_addr_o = pe_pixel_addr;
    assign #(MOSAIX_MATRIX_PE_VALID_HIT_DELAY)  pe_valid_hit_o  = pe_valid_hit;
    //////////////////////////////////////////////////////////////////////////////////



    //////////////////////////////////////////////////////////////////////////////////
    //Cfg decoder
    always_comb begin
        foreach(col_sel_b[row]) col_sel_b[row] = ~cfg_col_sel_i;
        foreach(row_sel1_b[row,col]) begin
            row_sel1_b[row][col] = (row==cfg_row_addr_i) ? cfg_sel_pulse_en_i : 1'b1;
            row_sel2_b[row][col] = (row==cfg_row_addr_i) ? cfg_sel_mask_i     : 1'b1;
        end
    end
    //////////////////////////////////////////////////////////////////////////////////

endmodule
