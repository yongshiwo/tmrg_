module testTMR;
wor ciaoTmrError;
wire ciao;
task not_inline;
  input a;
  input b;
  output c;
  c = a^b;
endtask
task automatic mux (
  input logic a,
  output logic b
);
  b = a;
endtask
logic ciaoA;
logic ciaoB;
logic ciaoC;
logic ciao_outA;
logic ciao_outB;
logic ciao_outC;
logic ciao_out_notmr;
initial
  begin
        #1 mux(ciaoA, ciao_outA)
  end
initial
  begin
        #1 mux(ciaoB, ciao_outB)
  end
initial
  begin
        #1 mux(ciaoC, ciao_outC)
  end
initial
  begin
        #1 not_inline(ciao, 1'b1, ciao_out_notmr)
  end

majorityVoter ciaoVoter (
    .inA(ciaoA),
    .inB(ciaoB),
    .inC(ciaoC),
    .out(ciao),
    .tmrErr(ciaoTmrError)
  );
endmodule

