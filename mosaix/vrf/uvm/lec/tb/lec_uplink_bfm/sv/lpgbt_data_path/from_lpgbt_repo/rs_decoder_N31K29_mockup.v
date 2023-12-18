module rs_decoder_N31K29_mockup(msg, error, decMsg);

	parameter N = 31;
	parameter K = 29;
	parameter m = 5;
	parameter INP_BW = N*m;
	parameter OUT_BW = K*m;

	// IO definitions
	input      [INP_BW-1:0] msg;
	output     [2:0]        error;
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
	wire [m-1:0] outSt14;
	wire [m-1:0] outSt15;
	wire [m-1:0] outSt16;
	wire [m-1:0] outSt17;
	wire [m-1:0] outSt18;
	wire [m-1:0] outSt19;
	wire [m-1:0] outSt20;
	wire [m-1:0] outSt21;
	wire [m-1:0] outSt22;
	wire [m-1:0] outSt23;
	wire [m-1:0] outSt24;
	wire [m-1:0] outSt25;
	wire [m-1:0] outSt26;
	wire [m-1:0] outSt27;
	wire [m-1:0] outSt28;
	wire [m-1:0] outSt29;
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
	wire [m-1:0] outAdd13;
	wire [m-1:0] outAdd14;
	wire [m-1:0] outAdd15;
	wire [m-1:0] outAdd16;
	wire [m-1:0] outAdd17;
	wire [m-1:0] outAdd18;
	wire [m-1:0] outAdd19;
	wire [m-1:0] outAdd20;
	wire [m-1:0] outAdd21;
	wire [m-1:0] outAdd22;
	wire [m-1:0] outAdd23;
	wire [m-1:0] outAdd24;
	wire [m-1:0] outAdd25;
	wire [m-1:0] outAdd26;
	wire [m-1:0] outAdd27;
	wire [m-1:0] outAdd28;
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
	wire [m-1:0] outMult14;
	wire [m-1:0] outMult15;
	wire [m-1:0] outMult16;
	wire [m-1:0] outMult17;
	wire [m-1:0] outMult18;
	wire [m-1:0] outMult19;
	wire [m-1:0] outMult20;
	wire [m-1:0] outMult21;
	wire [m-1:0] outMult22;
	wire [m-1:0] outMult23;
	wire [m-1:0] outMult24;
	wire [m-1:0] outMult25;
	wire [m-1:0] outMult26;
	wire [m-1:0] outMult27;
	wire [m-1:0] outMult28;
	wire [m-1:0] outMult29;
	wire [m-1:0] syndr0;
	wire [m-1:0] syndr1;
	wire [m-1:0] syndr0_inv;
	wire [m-1:0] syndrProd;
	wire [m-1:0] errorPos;


	// Evaluating the first syndrome
	gf_add_5_mockup    ADD_0    (msg[0 +: m],   msg[m +: m], outSt1);
	gf_add_5_mockup    ADD_1    (msg[2*m +: m], outSt1,      outSt2);
	gf_add_5_mockup    ADD_2    (msg[3*m +: m], outSt2,      outSt3);
	gf_add_5_mockup    ADD_3    (msg[4*m +: m], outSt3,      outSt4);
	gf_add_5_mockup    ADD_4    (msg[5*m +: m], outSt4,      outSt5);
	gf_add_5_mockup    ADD_5    (msg[6*m +: m], outSt5,      outSt6);
	gf_add_5_mockup    ADD_6    (msg[7*m +: m], outSt6,      outSt7);
	gf_add_5_mockup    ADD_7    (msg[8*m +: m], outSt7,      outSt8);
	gf_add_5_mockup    ADD_8    (msg[9*m +: m], outSt8,      outSt9);
	gf_add_5_mockup    ADD_9    (msg[10*m +: m], outSt9,      outSt10);
	gf_add_5_mockup    ADD_10   (msg[11*m +: m], outSt10,      outSt11);
	gf_add_5_mockup    ADD_11   (msg[12*m +: m], outSt11,      outSt12);
	gf_add_5_mockup    ADD_12   (msg[13*m +: m], outSt12,      outSt13);
	gf_add_5_mockup    ADD_13   (msg[14*m +: m], outSt13,      outSt14);
	gf_add_5_mockup    ADD_14   (msg[15*m +: m], outSt14,      outSt15);
	gf_add_5_mockup    ADD_15   (msg[16*m +: m], outSt15,      outSt16);
	gf_add_5_mockup    ADD_16   (msg[17*m +: m], outSt16,      outSt17);
	gf_add_5_mockup    ADD_17   (msg[18*m +: m], outSt17,      outSt18);
	gf_add_5_mockup    ADD_18   (msg[19*m +: m], outSt18,      outSt19);
	gf_add_5_mockup    ADD_19   (msg[20*m +: m], outSt19,      outSt20);
	gf_add_5_mockup    ADD_20   (msg[21*m +: m], outSt20,      outSt21);
	gf_add_5_mockup    ADD_21   (msg[22*m +: m], outSt21,      outSt22);
	gf_add_5_mockup    ADD_22   (msg[23*m +: m], outSt22,      outSt23);
	gf_add_5_mockup    ADD_23   (msg[24*m +: m], outSt23,      outSt24);
	gf_add_5_mockup    ADD_24   (msg[25*m +: m], outSt24,      outSt25);
	gf_add_5_mockup    ADD_25   (msg[26*m +: m], outSt25,      outSt26);
	gf_add_5_mockup    ADD_26   (msg[27*m +: m], outSt26,      outSt27);
	gf_add_5_mockup    ADD_27   (msg[28*m +: m], outSt27,      outSt28);
	gf_add_5_mockup    ADD_28   (msg[29*m +: m], outSt28,      outSt29);
	gf_add_5_mockup    ADD_29   (msg[30*m +: m], outSt29,      syndr0);

	// Evaluating the second syndrome
	gf_multBy2_5_mockup  MULT2_0 (msg[0 +: m], outMult0);
	gf_add_5_mockup      ADD1_0  (outMult0, msg[m +: m], outAdd0);

	gf_multBy2_5_mockup  MULT2_1 (outAdd0, outMult1);
	gf_add_5_mockup      ADD1_1  (outMult1, msg[2*m +: m], outAdd1);

	gf_multBy2_5_mockup  MULT2_2 (outAdd1, outMult2);
	gf_add_5_mockup      ADD1_2  (outMult2, msg[3*m +: m], outAdd2);

	gf_multBy2_5_mockup  MULT2_3 (outAdd2, outMult3);
	gf_add_5_mockup      ADD1_3  (outMult3, msg[4*m +: m], outAdd3);

	gf_multBy2_5_mockup  MULT2_4 (outAdd3, outMult4);
	gf_add_5_mockup      ADD1_4  (outMult4, msg[5*m +: m], outAdd4);

	gf_multBy2_5_mockup  MULT2_5 (outAdd4, outMult5);
	gf_add_5_mockup      ADD1_5  (outMult5, msg[6*m +: m], outAdd5);

	gf_multBy2_5_mockup  MULT2_6 (outAdd5, outMult6);
	gf_add_5_mockup      ADD1_6  (outMult6, msg[7*m +: m], outAdd6);

	gf_multBy2_5_mockup  MULT2_7 (outAdd6, outMult7);
	gf_add_5_mockup      ADD1_7  (outMult7, msg[8*m +: m], outAdd7);

	gf_multBy2_5_mockup  MULT2_8 (outAdd7, outMult8);
	gf_add_5_mockup      ADD1_8  (outMult8, msg[9*m +: m], outAdd8);

	gf_multBy2_5_mockup  MULT2_9 (outAdd8, outMult9);
	gf_add_5_mockup      ADD1_9  (outMult9, msg[10*m +: m], outAdd9);

	gf_multBy2_5_mockup  MULT2_10 (outAdd9, outMult10);
	gf_add_5_mockup      ADD1_10  (outMult10, msg[11*m +: m], outAdd10);

	gf_multBy2_5_mockup  MULT2_11 (outAdd10, outMult11);
	gf_add_5_mockup      ADD1_11  (outMult11, msg[12*m +: m], outAdd11);

	gf_multBy2_5_mockup  MULT2_12 (outAdd11, outMult12);
	gf_add_5_mockup      ADD1_12  (outMult12, msg[13*m +: m], outAdd12);

	gf_multBy2_5_mockup  MULT2_13 (outAdd12, outMult13);
	gf_add_5_mockup      ADD1_13  (outMult13, msg[14*m +: m], outAdd13);

	gf_multBy2_5_mockup  MULT2_14 (outAdd13, outMult14);
	gf_add_5_mockup      ADD1_14  (outMult14, msg[15*m +: m], outAdd14);

	gf_multBy2_5_mockup  MULT2_15 (outAdd14, outMult15);
	gf_add_5_mockup      ADD1_15  (outMult15, msg[16*m +: m], outAdd15);

	gf_multBy2_5_mockup  MULT2_16 (outAdd15, outMult16);
	gf_add_5_mockup      ADD1_16  (outMult16, msg[17*m +: m], outAdd16);

	gf_multBy2_5_mockup  MULT2_17 (outAdd16, outMult17);
	gf_add_5_mockup      ADD1_17  (outMult17, msg[18*m +: m], outAdd17);

	gf_multBy2_5_mockup  MULT2_18 (outAdd17, outMult18);
	gf_add_5_mockup      ADD1_18  (outMult18, msg[19*m +: m], outAdd18);

	gf_multBy2_5_mockup  MULT2_19 (outAdd18, outMult19);
	gf_add_5_mockup      ADD1_19  (outMult19, msg[20*m +: m], outAdd19);

	gf_multBy2_5_mockup  MULT2_20 (outAdd19, outMult20);
	gf_add_5_mockup      ADD1_20  (outMult20, msg[21*m +: m], outAdd20);

	gf_multBy2_5_mockup  MULT2_21 (outAdd20, outMult21);
	gf_add_5_mockup      ADD1_21  (outMult21, msg[22*m +: m], outAdd21);

	gf_multBy2_5_mockup  MULT2_22 (outAdd21, outMult22);
	gf_add_5_mockup      ADD1_22  (outMult22, msg[23*m +: m], outAdd22);

	gf_multBy2_5_mockup  MULT2_23 (outAdd22, outMult23);
	gf_add_5_mockup      ADD1_23  (outMult23, msg[24*m +: m], outAdd23);

	gf_multBy2_5_mockup  MULT2_24 (outAdd23, outMult24);
	gf_add_5_mockup      ADD1_24  (outMult24, msg[25*m +: m], outAdd24);

	gf_multBy2_5_mockup  MULT2_25 (outAdd24, outMult25);
	gf_add_5_mockup      ADD1_25  (outMult25, msg[26*m +: m], outAdd25);

	gf_multBy2_5_mockup  MULT2_26 (outAdd25, outMult26);
	gf_add_5_mockup      ADD1_26  (outMult26, msg[27*m +: m], outAdd26);

	gf_multBy2_5_mockup  MULT2_27 (outAdd26, outMult27);
	gf_add_5_mockup      ADD1_27  (outMult27, msg[28*m +: m], outAdd27);

	gf_multBy2_5_mockup  MULT2_28 (outAdd27, outMult28);
	gf_add_5_mockup      ADD1_28  (outMult28, msg[29*m +: m], outAdd28);

	gf_multBy2_5_mockup  MULT2_29 (outAdd28, outMult29);
	gf_add_5_mockup      ADD1_29  (outMult29, msg[30*m +: m], syndr1);

	// Evaluate position of error
	gf_inv_5_mockup    INV45   (syndr0, syndr0_inv);
	gf_mult_5_mockup   MULT5  (syndr0_inv, syndr1, syndrProd);
	gf_log_5_mockup    LOG5   (syndrProd, domainErr, errorPos);

	assign error = (syndr0[0] + syndr0[1] + syndr0[2] + syndr0[3] + syndr0[4]);

	// Correct message.. Correction on parity bits is ignored!
	always @(*) begin
		if(errorPos == 5'd2)
			decMsg[28*m +: m] = msg[28*m +: m] ^ syndr0;
		else
			decMsg[28*m +: m] = msg[28*m +: m];

		if(errorPos == 5'd3)
			decMsg[27*m +: m] = msg[27*m +: m] ^ syndr0;
		else
			decMsg[27*m +: m] = msg[27*m +: m];

		if(errorPos == 5'd4)
			decMsg[26*m +: m] = msg[26*m +: m] ^ syndr0;
		else
			decMsg[26*m +: m] = msg[26*m +: m];

		if(errorPos == 5'd5)
			decMsg[25*m +: m] = msg[25*m +: m] ^ syndr0;
		else
			decMsg[25*m +: m] = msg[25*m +: m];

		if(errorPos == 5'd6)
			decMsg[24*m +: m] = msg[24*m +: m] ^ syndr0;
		else
			decMsg[24*m +: m] = msg[24*m +: m];

		if(errorPos == 5'd7)
			decMsg[23*m +: m] = msg[23*m +: m] ^ syndr0;
		else
			decMsg[23*m +: m] = msg[23*m +: m];

		if(errorPos == 5'd8)
			decMsg[22*m +: m] = msg[22*m +: m] ^ syndr0;
		else
			decMsg[22*m +: m] = msg[22*m +: m];

		if(errorPos == 5'd9)
			decMsg[21*m +: m] = msg[21*m +: m] ^ syndr0;
		else
			decMsg[21*m +: m] = msg[21*m +: m];

		if(errorPos == 5'd10)
			decMsg[20*m +: m] = msg[20*m +: m] ^ syndr0;
		else
			decMsg[20*m +: m] = msg[20*m +: m];

		if(errorPos == 5'd11)
			decMsg[19*m +: m] = msg[19*m +: m] ^ syndr0;
		else
			decMsg[19*m +: m] = msg[19*m +: m];

		if(errorPos == 5'd12)
			decMsg[18*m +: m] = msg[18*m +: m] ^ syndr0;
		else
			decMsg[18*m +: m] = msg[18*m +: m];

		if(errorPos == 5'd13)
			decMsg[17*m +: m] = msg[17*m +: m] ^ syndr0;
		else
			decMsg[17*m +: m] = msg[17*m +: m];

		if(errorPos == 5'd14)
			decMsg[16*m +: m] = msg[16*m +: m] ^ syndr0;
		else
			decMsg[16*m +: m] = msg[16*m +: m];

		if(errorPos == 5'd15)
			decMsg[15*m +: m] = msg[15*m +: m] ^ syndr0;
		else
			decMsg[15*m +: m] = msg[15*m +: m];

		if(errorPos == 5'd16)
			decMsg[14*m +: m] = msg[14*m +: m] ^ syndr0;
		else
			decMsg[14*m +: m] = msg[14*m +: m];

		if(errorPos == 5'd17)
			decMsg[13*m +: m] = msg[13*m +: m] ^ syndr0;
		else
			decMsg[13*m +: m] = msg[13*m +: m];

		if(errorPos == 5'd18)
			decMsg[12*m +: m] = msg[12*m +: m] ^ syndr0;
		else
			decMsg[12*m +: m] = msg[12*m +: m];

		if(errorPos == 5'd19)
			decMsg[11*m +: m] = msg[11*m +: m] ^ syndr0;
		else
			decMsg[11*m +: m] = msg[11*m +: m];

		if(errorPos == 5'd20)
			decMsg[10*m +: m] = msg[10*m +: m] ^ syndr0;
		else
			decMsg[10*m +: m] = msg[10*m +: m];

		if(errorPos == 5'd21)
			decMsg[9*m +: m] = msg[9*m +: m] ^ syndr0;
		else
			decMsg[9*m +: m] = msg[9*m +: m];

		if(errorPos == 5'd22)
			decMsg[8*m +: m] = msg[8*m +: m] ^ syndr0;
		else
			decMsg[8*m +: m] = msg[8*m +: m];

		if(errorPos == 5'd23)
			decMsg[7*m +: m] = msg[7*m +: m] ^ syndr0;
		else
			decMsg[7*m +: m] = msg[7*m +: m];

		if(errorPos == 5'd24)
			decMsg[6*m +: m] = msg[6*m +: m] ^ syndr0;
		else
			decMsg[6*m +: m] = msg[6*m +: m];

		if(errorPos == 5'd25)
			decMsg[5*m +: m] = msg[5*m +: m] ^ syndr0;
		else
			decMsg[5*m +: m] = msg[5*m +: m];

		if(errorPos == 5'd26)
			decMsg[4*m +: m] = msg[4*m +: m] ^ syndr0;
		else
			decMsg[4*m +: m] = msg[4*m +: m];

		if(errorPos == 5'd27)
			decMsg[3*m +: m] = msg[3*m +: m] ^ syndr0;
		else
			decMsg[3*m +: m] = msg[3*m +: m];

		if(errorPos == 5'd28)
			decMsg[2*m +: m] = msg[2*m +: m] ^ syndr0;
		else
			decMsg[2*m +: m] = msg[2*m +: m];

		if(errorPos == 5'd29)
			decMsg[m +: m] = msg[m +: m] ^ syndr0;
		else
			decMsg[m +: m] = msg[m +: m];

		if(errorPos == 5'd30)
			decMsg[0 +: m] = msg[0 +: m] ^ syndr0;
		else
			decMsg[0 +: m] = msg[0 +: m];
	end

endmodule
