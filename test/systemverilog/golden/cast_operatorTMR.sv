module cast_operatorTMR;
parameter int unsigned BUFFER_SIZE = 255;
typedef logic [$clog2(BUFFER_SIZE+1) - 1:0] my_type;
logic has_spaceA;
logic has_spaceB;
logic has_spaceC;
logic [$clog2(BUFFER_SIZE+1) - 1:0] usedA;
logic [$clog2(BUFFER_SIZE+1) - 1:0] usedB;
logic [$clog2(BUFFER_SIZE+1) - 1:0] usedC;

always_comb
  begin
    has_spaceA = usedA<$clog2(BUFFER_SIZE+1)' (BUFFER_SIZE) ;
    has_spaceA = usedA< ($clog2(BUFFER_SIZE+1)) ' (BUFFER_SIZE) ;
    has_spaceA = usedA<int' (BUFFER_SIZE) ;
    has_spaceA = usedA<my_type' (BUFFER_SIZE) ;
    has_spaceA = usedA<9' (BUFFER_SIZE) ;
    has_spaceA = usedA< (9) ' (BUFFER_SIZE) ;
    has_spaceA = usedA<unsigned' (BUFFER_SIZE) ;
  end

always_comb
  begin
    has_spaceB = usedB<$clog2(BUFFER_SIZE+1)' (BUFFER_SIZE) ;
    has_spaceB = usedB< ($clog2(BUFFER_SIZE+1)) ' (BUFFER_SIZE) ;
    has_spaceB = usedB<int' (BUFFER_SIZE) ;
    has_spaceB = usedB<my_type' (BUFFER_SIZE) ;
    has_spaceB = usedB<9' (BUFFER_SIZE) ;
    has_spaceB = usedB< (9) ' (BUFFER_SIZE) ;
    has_spaceB = usedB<unsigned' (BUFFER_SIZE) ;
  end

always_comb
  begin
    has_spaceC = usedC<$clog2(BUFFER_SIZE+1)' (BUFFER_SIZE) ;
    has_spaceC = usedC< ($clog2(BUFFER_SIZE+1)) ' (BUFFER_SIZE) ;
    has_spaceC = usedC<int' (BUFFER_SIZE) ;
    has_spaceC = usedC<my_type' (BUFFER_SIZE) ;
    has_spaceC = usedC<9' (BUFFER_SIZE) ;
    has_spaceC = usedC< (9) ' (BUFFER_SIZE) ;
    has_spaceC = usedC<unsigned' (BUFFER_SIZE) ;
  end
endmodule

