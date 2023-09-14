module 
    dllStartUp (
    input wire clock,
    input wire [1:0] dllConfirmCountSelect,
    input wire reset,
    input wire GWTEnable,
    input wire startUpEnable,
    input wire dllLate,
    output wire dllForceDown
);


wire [11:0] nextCount;
wire [1:0] nextState;

wire [11:0] count;
wire [1:0] state;


NextStateCombinationalProcedure U0(
    .dllConfirmCountSelect(dllConfirmCountSelect),
    .dllLate(dllLate),
    .count(count),
    .state(state),
    
    .nextDllForceDown(nextDllForceDown),
    .nextCount(nextCount),
    .nextState(nextState)
    );
 
ClockResetProcedure U1(
    .clock(clock),
    .reset(reset),
    .GWTEnable(GWTEnable),
    .startUpEnable(startUpEnable),
    .nextDllForceDown(nextDllForceDown),
    .nextCount(nextCount),
    .nextState(nextState),
    
    .dllForceDown(dllForceDown),
    .count(count),
    .state(state)
    );
    
endmodule


module  NextStateCombinationalProcedure (
    input [1:0] dllConfirmCountSelect,
    input dllLate,
    input wire [11:0] count,
    input wire [1:0] state,
   
    output reg nextDllForceDown,
    output reg [11:0] nextCount,
    output reg [1:0] nextState
    );


localparam resetState        = 2'b00;
localparam forceDownState    = 2'b01;
localparam confirmEarlyState = 2'b10;
localparam freeRunningState  = 2'b11;


reg [11:0] endCount;

always @(dllConfirmCountSelect)
    begin
    case(dllConfirmCountSelect)
    2'b00 : endCount = 12'b000000111111;
    2'b01 : endCount = 12'b000100000000;
    2'b10 : endCount = 12'b001000000000;
    2'b11 : endCount = 12'b100000000000;
    endcase
    end



always @(dllLate or count or state or endCount)
    begin
        case (state)
         resetState :
            begin
            
            nextDllForceDown = 1'b1;
            nextCount = 12'b000000000000;
            nextState = forceDownState;
            end

        forceDownState :
            begin
            if (dllLate)
                begin
                
                nextDllForceDown = 1'b1;
                nextCount = 12'b000000000000;
                nextState = forceDownState;
                end
            else
                begin
                
                nextDllForceDown = 1'b1;
                nextCount = count + 12'b000000000001;
                nextState = confirmEarlyState;
                end
            end

        confirmEarlyState :
            begin
            if (dllLate)
                begin
                
                nextDllForceDown = 1'b1;
                nextCount = 12'b000000000000;
                nextState = forceDownState;
                end
            else
                begin
                if (count == endCount)
                    begin
                    
                    nextDllForceDown = 1'b0;
                    nextCount = 12'b000000000000;
                    nextState = freeRunningState;
                    end
                else
                    begin
                    
                    nextDllForceDown = 1'b1;
                    nextCount = count + 12'b000000000001;
                    nextState = confirmEarlyState;
                    end
                end
            end

        freeRunningState :
            begin
            
            nextDllForceDown = 1'b0;
            nextCount = 12'b000000000000;
            nextState = freeRunningState;
            end


        endcase
   end
endmodule


module  ClockResetProcedure (
    input wire clock,
    input wire reset,
    input wire GWTEnable,
    input wire startUpEnable,
    input wire nextDllForceDown,
    input wire [11:0] nextCount,
    input wire [1:0] nextState,
    
    output reg dllForceDown,
    output reg [11:0] count,
    output reg [1:0] state
    );




always @(posedge clock or negedge reset)
    begin
	if (reset == 1'b0)
	begin
        	dllForceDown <= 1'b0;
        	count <= 12'b000000000000;
        	state <= 2'b00;
	end
	else 
	begin
    	    dllForceDown <= nextDllForceDown & GWTEnable & startUpEnable ;
    	    count <= nextCount & {12{GWTEnable}} & {12{startUpEnable}};
            state <= nextState & {2{GWTEnable}} & {2{startUpEnable}};
	end
    end


endmodule
