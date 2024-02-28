module a;
endmodule

module b (input wire bb);
endmodule

module c import p::*; (input wire cc);
endmodule

module d #(parameter DD=1) (input wire dd);
endmodule

module e import p::*; #(parameter DD=1) (input wire ee);
endmodule

module f ();
a a();
b b();
c c();
d d();
e e();
endmodule
