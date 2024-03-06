typedef logic [99:0] tipo_t;
typedef tipo_t [99:0] supertipo_t;

module a;

supertipo_t aa;
supertipo_t aaVoted = aa;

endmodule
