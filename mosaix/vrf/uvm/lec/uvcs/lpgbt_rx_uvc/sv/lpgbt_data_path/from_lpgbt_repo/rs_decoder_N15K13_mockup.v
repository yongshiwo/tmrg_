module rs_decoder_N15K13_mockup(msg, error, decMsg);

	parameter N = 15;
	parameter K = 13;
	parameter m = 4;
	parameter INP_BW = N*m;
	parameter OUT_BW = K*m;

	// IO definitions
	input      [INP_BW-1:0] msg;
	output            [2:0] error;
	output reg [OUT_BW-1:0] decMsg;

	// Connection wires and regs
	wire [m-1:0] outSt1;
	wire [m-1:0] outSt2;
	wire [m-1:0] outSt3;
	wire [m-1:0] outSt4;
	wire [m-1:0] outSt5;
	wire [m-1:0] outSt6;
	wire [m-1:0] outSt7;
	wire [m-1:0] outSt8;
	wire [m-1:0] outSt9;
	wire [m-1:0] outSt10;
	wire [m-1:0] outSt11;
	wire [m-1:0] outSt12;
	wire [m-1:0] outSt13;
	wire [m-1:0] outAdd0;
	wire [m-1:0] outAdd1;
	wire [m-1:0] outAdd2;
	wire [m-1:0] outAdd3;
	wire [m-1:0] outAdd4;
	wire [m-1:0] outAdd5;
	wire [m-1:0] outAdd6;
	wire [m-1:0] outAdd7;
	wire [m-1:0] outAdd8;
	wire [m-1:0] outAdd9;
	wire [m-1:0] outAdd10;
	wire [m-1:0] outAdd11;
	wire [m-1:0] outAdd12;
	wire [m-1:0] outMult0;
	wire [m-1:0] outMult1;
	wire [m-1:0] outMult2;
	wire [m-1:0] outMult3;
	wire [m-1:0] outMult4;
	wire [m-1:0] outMult5;
	wire [m-1:0] outMult6;
	wire [m-1:0] outMult7;
	wire [m-1:0] outMult8;
	wire [m-1:0] outMult9;
	wire [m-1:0] outMult10;
	wire [m-1:0] outMult11;
	wire [m-1:0] outMult12;
	wire [m-1:0] outMult13;
	wire [m-1:0] syndr0;
	wire [m-1:0] syndr1;
	wire [m-1:0] syndr0_inv;
	wire [m-1:0] syndrProd;
	wire [m-1:0] errorPos;


	// Evaluating the first syndrome
	gf_add_4_mockup    ADD_0    (msg[0 +: m],   msg[m +: m], outSt1);
	gf_add_4_mockup    ADD_1    (msg[2*m +: m], outSt1,      outSt2);
	gf_add_4_mockup    ADD_2    (msg[3*m +: m], outSt2,      outSt3);
	gf_add_4_mockup    ADD_3    (msg[4*m +: m], outSt3,      outSt4);
	gf_add_4_mockup    ADD_4    (msg[5*m +: m], outSt4,      outSt5);
	gf_add_4_mockup    ADD_5    (msg[6*m +: m], outSt5,      outSt6);
	gf_add_4_mockup    ADD_6    (msg[7*m +: m], outSt6,      outSt7);
	gf_add_4_mockup    ADD_7    (msg[8*m +: m], outSt7,      outSt8);
	gf_add_4_mockup    ADD_8    (msg[9*m +: m], outSt8,      outSt9);
	gf_add_4_mockup    ADD_9    (msg[10*m +: m], outSt9,      outSt10);
	gf_add_4_mockup    ADD_10   (msg[11*m +: m], outSt10,      outSt11);
	gf_add_4_mockup    ADD_11   (msg[12*m +: m], outSt11,      outSt12);
	gf_add_4_mockup    ADD_12   (msg[13*m +: m], outSt12,      outSt13);
	gf_add_4_mockup    ADD_13   (msg[14*m +: m], outSt13,      syndr0);

	// Evaluating the second syndrome
	gf_multBy2_4_mockup  MULT2_0 (msg[0 +: m], outMult0);
	gf_add_4_mockup      ADD1_0  (outMult0, msg[m +: m], outAdd0);

	gf_multBy2_4_mockup  MULT2_1 (outAdd0, outMult1);
	gf_add_4_mockup      ADD1_1  (outMult1, msg[2*m +: m], outAdd1);

	gf_multBy2_4_mockup  MULT2_2 (outAdd1, outMult2);
	gf_add_4_mockup      ADD1_2  (outMult2, msg[3*m +: m], outAdd2);

	gf_multBy2_4_mockup  MULT2_3 (outAdd2, outMult3);
	gf_add_4_mockup      ADD1_3  (outMult3, msg[4*m +: m], outAdd3);

	gf_multBy2_4_mockup  MULT2_4 (outAdd3, outMult4);
	gf_add_4_mockup      ADD1_4  (outMult4, msg[5*m +: m], outAdd4);

	gf_multBy2_4_mockup  MULT2_5 (outAdd4, outMult5);
	gf_add_4_mockup      ADD1_5  (outMult5, msg[6*m +: m], outAdd5);

	gf_multBy2_4_mockup  MULT2_6 (outAdd5, outMult6);
	gf_add_4_mockup      ADD1_6  (outMult6, msg[7*m +: m], outAdd6);

	gf_multBy2_4_mockup  MULT2_7 (outAdd6, outMult7);
	gf_add_4_mockup      ADD1_7  (outMult7, msg[8*m +: m], outAdd7);

	gf_multBy2_4_mockup  MULT2_8 (outAdd7, outMult8);
	gf_add_4_mockup      ADD1_8  (outMult8, msg[9*m +: m], outAdd8);

	gf_multBy2_4_mockup  MULT2_9 (outAdd8, outMult9);
	gf_add_4_mockup      ADD1_9  (outMult9, msg[10*m +: m], outAdd9);

	gf_multBy2_4_mockup  MULT2_10 (outAdd9, outMult10);
	gf_add_4_mockup      ADD1_10  (outMult10, msg[11*m +: m], outAdd10);

	gf_multBy2_4_mockup  MULT2_11 (outAdd10, outMult11);
	gf_add_4_mockup      ADD1_11  (outMult11, msg[12*m +: m], outAdd11);

	gf_multBy2_4_mockup  MULT2_12 (outAdd11, outMult12);
	gf_add_4_mockup      ADD1_12  (outMult12, msg[13*m +: m], outAdd12);

	gf_multBy2_4_mockup  MULT2_13 (outAdd12, outMult13);
	gf_add_4_mockup      ADD1_13  (outMult13, msg[14*m +: m], syndr1);

	// Evaluate position of error
	gf_inv_4_mockup    INV4   (syndr0, syndr0_inv);
	gf_mult_4_mockup   MULT4  (syndr0_inv, syndr1, syndrProd);
	gf_log_4_mockup    LOG4   (syndrProd, domainErr, errorPos);

	// Number of bit errors
	assign error = (syndr0[0] + syndr0[1] + syndr0[2] + syndr0[3]);


	// Correct message.. Correction on parity bits is ignored!
	always @(*) begin
		if(errorPos == 4'd2)
			decMsg[12*m +: m] = msg[12*m +: m] ^ syndr0;
		else
			decMsg[12*m +: m] = msg[12*m +: m];

		if(errorPos == 4'd3)
			decMsg[11*m +: m] = msg[11*m +: m] ^ syndr0;
		else
			decMsg[11*m +: m] = msg[11*m +: m];

		if(errorPos == 4'd4)
			decMsg[10*m +: m] = msg[10*m +: m] ^ syndr0;
		else
			decMsg[10*m +: m] = msg[10*m +: m];

		if(errorPos == 4'd5)
			decMsg[9*m +: m] = msg[9*m +: m] ^ syndr0;
		else
			decMsg[9*m +: m] = msg[9*m +: m];

		if(errorPos == 4'd6)
			decMsg[8*m +: m] = msg[8*m +: m] ^ syndr0;
		else
			decMsg[8*m +: m] = msg[8*m +: m];

		if(errorPos == 4'd7)
			decMsg[7*m +: m] = msg[7*m +: m] ^ syndr0;
		else
			decMsg[7*m +: m] = msg[7*m +: m];

		if(errorPos == 4'd8)
			decMsg[6*m +: m] = msg[6*m +: m] ^ syndr0;
		else
			decMsg[6*m +: m] = msg[6*m +: m];

		if(errorPos == 4'd9)
			decMsg[5*m +: m] = msg[5*m +: m] ^ syndr0;
		else
			decMsg[5*m +: m] = msg[5*m +: m];

		if(errorPos == 4'd10)
			decMsg[4*m +: m] = msg[4*m +: m] ^ syndr0;
		else
			decMsg[4*m +: m] = msg[4*m +: m];

		if(errorPos == 4'd11)
			decMsg[3*m +: m] = msg[3*m +: m] ^ syndr0;
		else
			decMsg[3*m +: m] = msg[3*m +: m];

		if(errorPos == 4'd12)
			decMsg[2*m +: m] = msg[2*m +: m] ^ syndr0;
		else
			decMsg[2*m +: m] = msg[2*m +: m];

		if(errorPos == 4'd13)
			decMsg[m +: m] = msg[m +: m] ^ syndr0;
		else
			decMsg[m +: m] = msg[m +: m];

		if(errorPos == 4'd14)
			decMsg[0 +: m] = msg[0 +: m] ^ syndr0;
		else
			decMsg[0 +: m] = msg[0 +: m];

	end

endmodule
