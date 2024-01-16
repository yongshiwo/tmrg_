module a (input [5:0] b);
  (* ATTRIBUTE = "value" *) reg x;
  (* ATTRIBUTE = "value" *) reg v [5];
  (* ATTRIBUTE = "value" *) reg u [3:0];
  (* DONT_TOUCH = "true" *) wire y;
  (* DONT_TOUCH = "true" *) wire w [3];
  (* DONT_TOUCH = "yes" *) wire [5:0] bVoted = b;
endmodule
