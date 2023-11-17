`ifndef __SLOW_CONTROL_PHY__SV__
`define __SLOW_CONTROL_PHY__SV__
//=============================================================================
// Title         : Power Management Physical Block (Slow Control)
// Project       : MOSAIX
//=============================================================================
// File          : slow_control_phy.sv
// Author        : Ioannis Tsiokanos
// Created       :
// Last modified : 26.10.2023
// ============================================================================
// Comments      : sc_phy based on oversampling. The very first bit needs to be
//                 a manchester encoded 0. The circuit detects a parametrizable
//                 number of manchester encoded 0s before sending data and clock
//                 to the endpoins. It automatically detects the data input rate
//                 and adjusts the output clock period accordingly.The user should
//                 reset the design each time the input data rate changes.
// ============================================================================
// ToDo          : 2 FF-based synchronizers may not be a reliable solution for
//                 receiving write input data from the user and read data from
//                 enpoints. Considering a data recovery scheme based on oversampling
//=============================================================================
//=============================================================================

module  slow_control_phy #(
  parameter IDLE_SIZE = 8           // change here the number of 0s in the IDLE transactions
  )
(
    input  logic rst_n,             // input active low reset from reset synchronizer
    input  logic clk_i,             // global fast input clk (160 MHz)
    input  logic wr_i,              // manchester encoded input to the ASIC
    output logic rd_o,              // manchester encoded output of the ASIC
    output logic clk_o,             // clock recovered from manchester input data
    output logic wr_o,              // recovered NRZ data
    input  logic rd_i               // NRZ response data from endpoint. this must be manchester encoded
);

// Triplication
// tmrg default triplicate

//internal wires
logic wr_sync_1, wr_sync_2;         // 2 FF synchronizer for write input data
logic rd_sync_1, rd_sync_2;         // 2 FF synchronizer for read input data
logic wr_sample_man;                // sampled manchester encoded write data
logic wr_o_temp;                    // temporal signal with the nrz write output data
logic rd_sample_nrz;                // sampled nrz read data
logic data_trans;                   // write input data tranisition
logic [7:0] rd_clk_o_counter;       // counter that helps to generate the manchester encoded read output data
logic rd_en;                        // eanbele signal that helps to generate the manchester encoded read output data

//FSM signals
// Declare state as enum. Gray encoding  !! enum is not supported by tmrg tool
//enum logic [2:0] {FSM_IDLE = 3'b000, FSM_IDLE_1 = 3'b001, FSM_INIT_0 = 3'b011, FSM_INIT_00 = 3'b010, FSM_TRANS = 3'b110} state, state_next;
localparam [2:0]
  FSM_IDLE = 3'b000,
  FSM_IDLE_1 = 3'b001,
  FSM_INIT_0 = 3'b011,
  FSM_INIT_00 = 3'b010,
  FSM_TRANS = 3'b110;

logic   [2:0] state;
logic   [2:0] state_next;

// 8-bit counters (max value than can be presented:127 - enough to identify clock period in the worst-case scenario of clk_i = 320MHz and input data rate = 1.25MHz)
logic [7:0]     clk_counter, clk_counter_next,clk_counter_prev,clk_counter_prev_next, clk_counter_idle,clk_counter_idle_next, pattern_counter, pattern_counter_next,clk_o_counter;                                                                               // counter to generate the divided clock
logic           clk_div, clk_div_next;                 // divided slow clock
logic           read_ready;                            // read_data from endpoints can be read

 //FSM Sequential logic
always @(posedge clk_i) begin
  if (rst_n) begin                                     // reset
    state            <= FSM_IDLE;
    clk_counter      <= 8'b0;
    clk_counter_prev <= 8'b0;
    clk_div          <= 1'b0;
    clk_counter_idle <= 8'b0;
    pattern_counter  <= 8'b0;
  end
  else begin
    state            <= state_next;
    clk_counter      <= clk_counter_next;
    clk_counter_prev <= clk_counter_prev_next;
    clk_div          <= clk_div_next;
    clk_counter_idle <= clk_counter_idle_next;
    pattern_counter  <= pattern_counter_next;
  end
end

//Combinatorial logic
  always_comb begin
    clk_div_next          = clk_div;
    clk_counter_idle_next = clk_counter_idle;
    clk_counter_prev_next = clk_counter_prev;
    pattern_counter_next  = pattern_counter;
    state_next            = state;
    clk_counter_next      = clk_counter;
    case (state)

      FSM_IDLE: begin                                  // stay to this state until reset and the first write input data transition
        clk_div_next         = 1'b0;
        pattern_counter_next = 8'b0;
        clk_counter_next     = 8'b0;
        if (data_trans && !(wr_sample_man^clk_div)) begin
          state_next            = FSM_IDLE_1;
        end
        else begin
          state_next            = FSM_IDLE;
        end
      end

      FSM_IDLE_1: begin                                // estimate the period of slow clock by measuring the number of fast clock cycles between 2 data transitions
        if (data_trans) begin
          clk_counter_idle_next = clk_counter_next;    // clk_counter_idle_next will be used for generating the slow clock. forever #clk_counter_idle/2 clk_0 = !clk_o
          clk_div_next          = ~clk_div;
          if ((wr_sample_man^clk_div)) begin           // falling transition (nrz 0)
            state_next          = FSM_INIT_0;
            clk_counter_next    = 8'b0;
          end
          else begin                                   // rising transition (nrz 1)
            state_next          = FSM_IDLE_1;
            clk_counter_next    = 8'b0;
          end
        end
        else begin                                     // no data transition
          state_next            = FSM_IDLE_1;
          clk_counter_idle_next = clk_counter_idle;
          clk_counter_next      = clk_counter + 1'b1;
          clk_counter_prev_next = clk_counter_prev;
        end
      end


      FSM_INIT_0: begin                                                                       // 2nd manchester encoded data input
        if (data_trans) begin
          clk_counter_prev_next = clk_counter_next;                                           // clk_counter_prev_next counts the number of fast clock cycles between the previous serial input (nrz 0) and the current one
          clk_div_next          = ~clk_div;
          if (!((wr_sample_man^clk_o)) && (clk_counter == clk_counter_idle_next)) begin       // decode/detection of nrz 0
            state_next           = FSM_INIT_00;
            pattern_counter_next = 8'b0;                                                      // detection of the 1st "0" of the sequence of nrz 0s
            clk_counter_next     = 8'b0;                                                      // reset the clock counter
          end
          else begin                                                                          // decode/detection of nrz 1
            state_next          = FSM_INIT_0;
            clk_div_next        = ~clk_div;                                                   // change the phase of the clock
            clk_counter_next    = 8'b0;
          end
        end
        else begin                                                                            // increase the clock counter in case of no data transition
          state_next            = FSM_INIT_0;
          clk_counter_next      = clk_counter + 1'b1;
          clk_counter_prev_next = clk_counter_prev;
        end
      end

      FSM_INIT_00: begin                                                                      // state to detect a fixed number of consecutive nrz 0s
        if (pattern_counter < (((IDLE_SIZE - 1'b1) << 1) - 2)) begin                          // pattern counter counts the input data transitions. For "IDLE_SIZE" consecutive 0s: pattent_counter == ((2 x (IDLE_SIZE -1)) - 2)
         if (data_trans) begin
           if (clk_counter_prev_next == clk_counter) begin                                     // tranzitions across consecutive manchester encoded 0s have the same length (fast clock cycles)
             clk_div_next             = ~clk_div;
             if (!(wr_sample_man^clk_o)) begin                                                 // decode/detection of nrz 0
                 pattern_counter_next = pattern_counter + 1'b1;
                 state_next           = FSM_INIT_00;
                 clk_counter_next     = 8'b0;
             end
             else begin                                                                       // decode/detection of nrz 1
               state_next             = FSM_INIT_0;
               clk_div_next           = 1'b0;
               clk_counter_next       = 8'b0;
             end
           end
           else begin                                                                          // detection of a nrz 0 -> 1 transition
             state_next               = FSM_INIT_0;
             clk_div_next             = 1'b0;
             clk_counter_next         = 8'b0;
           end
         end
         else begin                                                                            // increase the clock counter in case of no data transition
           clk_counter_next           = clk_counter + 1'b1;
           state_next                 = FSM_INIT_00;
         end
        end
        else begin                                                                             // detection of a fixed number of consecutive nrz 0s
            state_next                = FSM_TRANS;
            clk_counter_next          = 8'b0;
        end
      end


      FSM_TRANS: begin                                                                         // transmission phase (atm FSM stays there until reset)
       state_next                     = FSM_TRANS;
       if (clk_counter < 2) begin                                                              // this should be removed. It verifies that the output read data can be read 2 cycles after entering FSM_TRANS state
        read_ready = 0;
        clk_counter_next = clk_counter + 1'b1;
       end
       else begin
        clk_counter_next = 2;
        read_ready = 1;
       end
      end


    default: begin
      state_next                      = FSM_IDLE;
    end
  endcase
end

//2-flip-flops syncronizer for write input data
always @(posedge clk_i) begin
        wr_sync_1 <= wr_i;
end

always @(posedge clk_i) begin
        wr_sync_2 <= wr_sync_1;
end

//sample the write sync data (manchester encoded)
always @(posedge clk_i) begin
    wr_sample_man   <= wr_sync_2;
end

assign data_trans = wr_sample_man ^ wr_sync_2;                  // indicates input data transition

//write output assignemt. Manchester decoder
//temporal write decoded data (wr_o_temp) = wr_sync_2 ^ clk_o only if at data transition time clk_o_counter = 0. Otherwise wr_o_temp = wr_sample_man ^ clk_o
assign wr_o_temp = (state == FSM_TRANS)? (data_trans && !clk_o_counter)? (wr_sync_2 ^ clk_o): (wr_sample_man ^ clk_o): 1'b0;

//negedge FF to avoid glitches
always @(negedge clk_i) begin
  wr_o <= wr_o_temp;
end

//generate the output slow clock
always @(posedge clk_i) begin
    if (rst_n) begin
        clk_o_counter <= 8'b0;
        clk_o <= 1'b0;
    end
    else begin
        if ((state != FSM_IDLE) && (state !=FSM_IDLE_1)) begin              // output slow clock will be generated only when the FSM is not in the 2 idle states
          if (data_trans && (clk_o_counter > clk_counter_idle_next)) begin  // clk_counter_idle_next denotes the the number of fast CCs in a half period of clk_o (forever #clk_counter_idle/2 clk_0 = !clk_o)
            clk_o_counter <= clk_o_counter;
          end
          else if (data_trans && ((clk_o_counter == 1) || !clk_o_counter)) begin
            clk_o_counter <= clk_o_counter;
          end
          else if (data_trans && (clk_o_counter == (clk_counter_idle_next -1'b1))) begin
            clk_o <= ~clk_o;
            clk_o_counter <= 8'b0;
          end
          else begin
            if (clk_o_counter < clk_counter_idle_next) begin
              clk_o_counter <= clk_o_counter + 1'b1;
            end
            else begin
               clk_o <= ~clk_o;
               clk_o_counter <= 8'b0;
            end
          end
        end
        else begin
            clk_o <= clk_o;
        end
    end
end

//////////////////////////////////////////////////
// Logic for input (from endpoints) read data
//////////////////////////////////////////////////

//2-flip-flops syncronizer for read input data
always @(posedge clk_i) begin
  rd_sync_1 <= rd_i;
end

always @(posedge clk_i) begin
  rd_sync_2 <= rd_sync_1;
end

//////////////////////////////////////////////////
// Manchester encoder
logic rd_o_test;
assign rd_o_test = rd_sync_2 ^ clk_o;
//////////////////////////////////////////////////


//generate the manchester encoded data
always @(posedge clk_i) begin
    if (rst_n) begin
        rd_clk_o_counter <= 8'b0;
        rd_en            <= 0;
    end
    else begin
     if (state == FSM_TRANS && read_ready) begin                                // generate read output data only when FSM is in the transmission phase
      if (rd_clk_o_counter < (clk_counter_idle) ) begin
        rd_clk_o_counter <= rd_clk_o_counter + 1'b1;
        rd_o <= rd_sync_2 ^ !rd_en;
      end
      else begin
          rd_en   <= ~rd_en;
          rd_clk_o_counter <= 8'b0;
      end
    end
     else begin
      rd_clk_o_counter <= 8'b0;
      rd_en <= 0;
     end
    end

end

endmodule
`endif
