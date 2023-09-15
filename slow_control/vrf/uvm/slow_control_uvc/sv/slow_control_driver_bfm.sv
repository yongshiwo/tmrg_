interface slow_control_driver_bfm(
    output logic clk,
    output logic wr,
    input  logic rd
);

    import slow_control_pkg::*;
    import uvm_pkg::*;

    /////////////////////////////////////////////////////////////////////
    // Clock generator
    bit clk_enabled;
    bit clk_running;

    int clk_jitter_ps;
    int clk_period_ps;
    int clk_high_ps;
    int clk_low_ps;

    function automatic void configure_clk(real freq_mhz = 40.0, real duty_cycle = 50.0, int jitter_ps = 0);
        clk_period_ps = int'(1000000/freq_mhz);
        clk_high_ps   = int'(clk_period_ps * (duty_cycle/100.0));
        clk_low_ps    = clk_period_ps - clk_high_ps;
        clk_jitter_ps = jitter_ps;
    endfunction

    function automatic void start_clk();
        clk_enabled = 1;
    endfunction

    task automatic halt_clk();
        clk_enabled = 0;
        wait(clk_running == 1'b0);
    endtask

    task automatic wait_clk(int cycles, bit wait_edge); //wait_edge = 0 (falling edge); 1 (raising edge)
        if(wait_edge) begin
            repeat(cycles) @(posedge clk);
        end else begin
            repeat(cycles) @(negedge clk);
        end
    endtask

    bit clk_ideal; //Only used for debug

    int jl, jh; //jitter

    initial begin : clock_toggle_thread
        clk = 1'b0;
        clk_ideal = 1'b0;
        forever begin
            jl = 0;
            jh = 0;
            wait(clk_enabled === 1'b1);
            #($urandom_range(0, clk_period_ps-1)*1ps);
            clk_running = 1'b1;
            fork
                while(clk_enabled === 1'b1) begin
                    #(clk_low_ps *1ps) clk_ideal = ~clk_ideal;
                    #(clk_high_ps*1ps) clk_ideal = ~clk_ideal;
                end
                while(clk_enabled === 1'b1) begin
                    assert(std::randomize(jl) with {jl inside {[-clk_jitter_ps:clk_jitter_ps]};});
                    #((clk_low_ps  + jl - jh)*1ps) clk = ~clk;
                    assert(std::randomize(jh) with {jh inside {[-clk_jitter_ps:clk_jitter_ps]};});
                    #((clk_high_ps - jl + jh)*1ps) clk = ~clk;
                end
            join
            clk_running = 1'b0;
        end
    end
    ////////////////////////////////////////////////////////////////////

    bit clk_rx;
    longint phase_delay_ps, clk_edge_ps;
    int reg_addr_width = 7;
    int reg_data_width = 16;

    function automatic void configure_widths(int data_w, int addr_w);
        reg_addr_width = addr_w;
        reg_data_width = data_w;
    endfunction

    always @(clk) clk_rx <= #(phase_delay_ps*1ps) clk;

    initial wr = 1'b0;

    task automatic drive_txn(ref slow_control_txn_item txn);
        bit ser_dat[$];
        txn.serialize(ser_dat, reg_addr_width, reg_data_width);

        for(int i=0 ; i<ser_dat.size() ; ++i) begin
            wr <= ser_dat[i];
            @(posedge clk);
        end

        if(txn.req_rw == SLOW_CONTROL_RD) begin
            int timeout_cntr = 50;
            bit rsp_timedout;
            bit dser_dat[$];

            fork begin
                fork
                    begin
                        @(posedge rd);
                        phase_delay_ps = ($time - clk_edge_ps) % clk_period_ps;
                        if(phase_delay_ps == 0) #1ps;
                        @(posedge clk_rx);
                        dser_dat.push_back(1'b1);
                    end
                    begin
                        repeat(timeout_cntr) @(posedge clk);
                        rsp_timedout = 1'b1;
                    end
                join_any
                disable fork;
            end join

            txn.rsp_timedout = rsp_timedout;
            if(!txn.rsp_timedout) begin
                repeat(txn.width(reg_addr_width, reg_data_width)-1) begin
                    @(posedge clk_rx);
                    dser_dat.push_back(rd);
                end
                txn.deserialize(dser_dat, reg_addr_width, reg_data_width, SLOW_CONTROL_RSP);
            end
            phase_delay_ps = 64'd0;

        end

    endtask

endinterface
