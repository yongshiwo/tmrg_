//LOCK Detector
//Monitors dllLate signal
module GWTLockDetector (reset, clock, dllLate, Threshold_for_DLL_Lock, DLL_Lock);
//parameter  BITS_LOCK_RANGE = 6;
//---------------------------------------------
// INPUT PORTS
//---------------------------------------------
input wire reset;					                          ///> Active low asynchronous Reset
input wire clock;					                         ///> [clk320MHz]
input wire dllLate;					                      	///> Output of the Phase Detector block in the DLL cell
input wire [5:0] Threshold_for_DLL_Lock;	               ///> Threshold for consecutives 0s or 1s : range: 4 ...64
//---------------------------------------------
// OUTPUT PORTS
//---------------------------------------------
output wire DLL_Lock;				

reg [5:0] LockCounterH, LockCounterL;


always @(posedge clock or negedge reset) 
begin
	if (reset == 1'b0)
	begin
		LockCounterH <= 6'b000000;
		LockCounterL <= 6'b000000;

	end
	else 
	begin			
		if ( dllLate == 1'b1 )
		begin
			if (LockCounterH == 6'b111111) // prevent counter turnaround --> counterH = 63 = 3F 
			begin
				LockCounterH <= 6'b111111;   //stay --> counterH = 63 = 3F 
			end
			else
			begin
				LockCounterH <= LockCounterH + 1'b1; 
				LockCounterL <=  6'b000000;
			end
		end
		else
		begin
			if (LockCounterL == 6'b111111) // prevent counter turnaround --> counterH = 63 = 3F
			begin
				LockCounterL <=  6'b111111;  // stay --> counterH = 63 = 3F 
		end
			else
			begin
				LockCounterL <= LockCounterL + 1'b1; 
				LockCounterH <=  6'b000000;
			end
		end


	end

end

		assign DLL_Lock = !((LockCounterH >= Threshold_for_DLL_Lock-1) || (LockCounterL >= Threshold_for_DLL_Lock-1) || !reset) ;
                    

endmodule

