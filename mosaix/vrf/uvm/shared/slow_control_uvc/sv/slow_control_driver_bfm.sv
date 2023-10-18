interface slow_control_driver_bfm(
    output logic clk_wr,
    output logic wr,
    input  logic clk_rd,
    input  logic rd
);

    import slow_control_pkg::*;
    import uvm_pkg::*;

    /////////////////////////////////////////////////////////////////////
    // Clock generator
    bit clk_enabled;

    int clk_jitter_ps;
    int clk_period_ps;

    function automatic void configure_clk(real freq_mhz, int jitter_ps);
        clk_period_ps = int'(1000000/freq_mhz);
        clk_jitter_ps = jitter_ps;
    endfunction

    function automatic void start_clk();
        clk_enabled = 1;
    endfunction

    bit clk_ideal; //Only used for debug

    int jl, jh; //jitter

    initial begin : clock_toggle_thread
        clk_wr = 1'b0;
        clk_ideal = 1'b0;
        forever begin
            jl = 0;
            jh = 0;
            wait(clk_enabled === 1'b1);
            #($urandom_range(0, clk_period_ps-1)*1ps);
            fork
                while(clk_enabled === 1'b1) begin
                    #((clk_period_ps/2)*1ps) clk_ideal = ~clk_ideal;
                    #((clk_period_ps/2)*1ps) clk_ideal = ~clk_ideal;
                end
                while(clk_enabled === 1'b1) begin
                    assert(std::randomize(jl) with {jl inside {[-clk_jitter_ps:clk_jitter_ps]};});
                    #(((clk_period_ps/2) + jl - jh)*1ps) clk_wr = ~clk_wr;
                    assert(std::randomize(jh) with {jh inside {[-clk_jitter_ps:clk_jitter_ps]};});
                    #(((clk_period_ps/2) - jl + jh)*1ps) clk_wr = ~clk_wr;
                end
            join
        end
    end
    ////////////////////////////////////////////////////////////////////

    int reg_addr_width;
    int reg_data_width;

    function automatic void configure_widths(int data_w, int addr_w);
        reg_addr_width = addr_w;
        reg_data_width = data_w;
    endfunction

    initial wr = 1'b0;

    task automatic drive_txn(ref slow_control_txn_item txn);
        bit ser_dat[$];
        txn.serialize(ser_dat, reg_addr_width, reg_data_width);

        for(int i=0 ; i<ser_dat.size() ; ++i) begin
            @(posedge clk_wr);
            wr <= ser_dat[i];
        end

        if(txn.req_rw == SLOW_CONTROL_RD) begin
            int timeout_cntr = 50;
            bit rsp_timedout;
            bit dser_dat[$];

            fork begin
                fork
                    begin
                        do begin
                            @(posedge clk_rd);
                            if(rd === 1'b1) dser_dat.push_back(1'b1);
                        end while(rd !== 1'b1);
                    end
                    begin
                        repeat(timeout_cntr) @(posedge clk_wr);
                        rsp_timedout = 1'b1;
                    end
                join_any
                disable fork;
            end join

            txn.rsp_timedout = rsp_timedout;
            if(!txn.rsp_timedout) begin
                repeat(txn.width(reg_addr_width, reg_data_width)-1) begin
                    @(posedge clk_rd);
                    dser_dat.push_back(rd);
                end
                txn.deserialize(dser_dat, reg_addr_width, reg_data_width, SLOW_CONTROL_RSP);
            end
        end

    endtask

endinterface
