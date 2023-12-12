/** ****************************************************************************
 *  lpGBTX                                                                     *
 *  Copyright (C) 2011-2016 GBTX Team, CERN                                    *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *******************************************************************************
 *
 *  file: upLinkDeinterleaver.v
 *
 *  upLinkDeinterleaver
 *
 *  History:
 *  2016/10/26 Jose Fonseca    : Created
 *
 **/

module upLinkDeinterleaver_mockup (
	// Input data, Frame from channel
	input [255:0] upLinkFrame,
	input         dataRateMode,
	input         fecMode,
	input         clk,
    input         bypass,

	// Output data (and fec codes)
	output reg [233:0]  dataFec5,
	output reg [205:0]  dataFec12,
	output reg [19:0]   fec5,
	output reg [47:0]   fec12
);

// -------------------------------------------------------------------------- //
// ------------- Triple Modular Redundancy Generator Directives ------------- //
// -------------------------------------------------------------------------- //
// tmrg default triplicate
// -------------------------------------------------------------------------- //
	localparam FEC5            = 1'b0;
	localparam FEC12           = 1'b1;
	localparam TxDataRate5G12  = 1'b0;
	localparam TxDataRate10G24 = 1'b1;
	localparam HEADER          = 2'b10;

	always @(*) begin
		if(fecMode == FEC5) begin
			if(dataRateMode == TxDataRate5G12) begin
				dataFec5[233:116] = 118'd0;
				dataFec5[115:0]   = upLinkFrame[125:10];
				fec5[19:10]       = 10'd0;
				fec5[9:0]         = upLinkFrame[9:0];
			end
			else begin
                if(bypass) begin
                    {dataFec5, fec5} = upLinkFrame[253:0];
                end else begin
                    // Code 0
                    dataFec5[116:115] = upLinkFrame[251:250];
                    dataFec5[114:0]   = {upLinkFrame[244:240],
                            upLinkFrame[234:230],
                            upLinkFrame[224:220],
                            upLinkFrame[214:210],
                            upLinkFrame[204:200],
                            upLinkFrame[194:190],
                            upLinkFrame[184:180],
                            upLinkFrame[174:170],
                            upLinkFrame[164:160],
                            upLinkFrame[154:150],
                            upLinkFrame[144:140],
                            upLinkFrame[134:130],
                            upLinkFrame[124:120],
                            upLinkFrame[114:110],
                            upLinkFrame[104:100],
                            upLinkFrame[94:90],
                            upLinkFrame[84:80],
                            upLinkFrame[74:70],
                            upLinkFrame[64:60],
                            upLinkFrame[54:50],
                            upLinkFrame[44:40],
                            upLinkFrame[34:30],
                            upLinkFrame[24:20]};

                    // Code 1
                    dataFec5[233:232] = upLinkFrame[253:252];
                    dataFec5[231:117] = {upLinkFrame[249:245],
                            upLinkFrame[239:235],
                            upLinkFrame[229:225],
                            upLinkFrame[219:215],
                            upLinkFrame[209:205],
                            upLinkFrame[199:195],
                            upLinkFrame[189:185],
                            upLinkFrame[179:175],
                            upLinkFrame[169:165],
                            upLinkFrame[159:155],
                            upLinkFrame[149:145],
                            upLinkFrame[139:135],
                            upLinkFrame[129:125],
                            upLinkFrame[119:115],
                            upLinkFrame[109:105],
                            upLinkFrame[99:95],
                            upLinkFrame[89:85],
                            upLinkFrame[79:75],
                            upLinkFrame[69:65],
                            upLinkFrame[59:55],
                            upLinkFrame[49:45],
                            upLinkFrame[39:35],
                            upLinkFrame[29:25]};


                    // FEC
                    fec5 = {upLinkFrame[19:15], upLinkFrame[9:5], upLinkFrame[14:10], upLinkFrame[4:0]};
                end

			end
		end
		else begin
			if(dataRateMode == TxDataRate5G12) begin
                if(bypass) begin
                    {dataFec12[101:0], fec12[23:0]} = upLinkFrame[125:0];
                end else begin
                    // Code 0
                    dataFec12[67:66] = upLinkFrame[123:122];
                    dataFec12[33:0]  = {upLinkFrame[121:120],
                            upLinkFrame[111:108],
                            upLinkFrame[99:96],
                            upLinkFrame[87:84],
                            upLinkFrame[75:72],
                            upLinkFrame[63:60],
                            upLinkFrame[51:48],
                            upLinkFrame[39:36],
                            upLinkFrame[27:24]};

                    // Code 1
                    dataFec12[101:100] =  upLinkFrame[125:124];
                    dataFec12[65:34]   = {upLinkFrame[115:112],
                            upLinkFrame[103:100],
                            upLinkFrame[91:88],
                            upLinkFrame[79:76],
                            upLinkFrame[67:64],
                            upLinkFrame[55:52],
                            upLinkFrame[43:40],
                            upLinkFrame[31:28]};

                    // Code 2
                    dataFec12[99:68]   = {upLinkFrame[119:116],
                            upLinkFrame[107:104],
                            upLinkFrame[95:92],
                            upLinkFrame[83:80],
                            upLinkFrame[71:68],
                            upLinkFrame[59:56],
                            upLinkFrame[47:44],
                            upLinkFrame[35:32]};

                    dataFec12[205:102] = 104'd0;


                    // FEC
                    fec12[23:0]  = {upLinkFrame[23:20], upLinkFrame[11:8], upLinkFrame[19:16], upLinkFrame[7:4], upLinkFrame[15:12], upLinkFrame[3:0]};
                    fec12[43:24] = 24'd0;
                end

			end
			else begin
                if(bypass) begin
                    {dataFec12, fec12} = upLinkFrame[253:0];
                end else begin
                    // Code 0
                    dataFec12[135:134] = upLinkFrame[243:242];
                    dataFec12[33:32]   = upLinkFrame[241:240];
                    dataFec12[31:0]    = {upLinkFrame[219:216],
                            upLinkFrame[195:192],
                            upLinkFrame[171:168],
                            upLinkFrame[147:144],
                            upLinkFrame[123:120],
                            upLinkFrame[99:96],
                            upLinkFrame[75:72],
                            upLinkFrame[51:48]};

                    // Code 1
                    dataFec12[169:168] = upLinkFrame[247:246];
                    dataFec12[67:66]   = upLinkFrame[245:244];
                    dataFec12[65:34]    = {upLinkFrame[223:220],
                            upLinkFrame[199:196],
                            upLinkFrame[175:172],
                            upLinkFrame[151:148],
                            upLinkFrame[127:124],
                            upLinkFrame[103:100],
                            upLinkFrame[79:76],
                            upLinkFrame[55:52]};

                    // Code 2
                    dataFec12[203:202] = upLinkFrame[251:250];
                    dataFec12[101:100] = upLinkFrame[249:248];
                    dataFec12[99:68]   = {upLinkFrame[227:224],
                            upLinkFrame[203:200],
                            upLinkFrame[179:176],
                            upLinkFrame[155:152],
                            upLinkFrame[131:128],
                            upLinkFrame[107:104],
                            upLinkFrame[83:80],
                            upLinkFrame[59:56]};

                    // Code 3
                    dataFec12[205:204] = upLinkFrame[253:252];
                    dataFec12[133:102] = {upLinkFrame[231:228],
                            upLinkFrame[207:204],
                            upLinkFrame[183:180],
                            upLinkFrame[159:156],
                            upLinkFrame[135:132],
                            upLinkFrame[111:108],
                            upLinkFrame[87:84],
                            upLinkFrame[63:60]};

                    // Code 4
                    dataFec12[167:136] = {upLinkFrame[235:232],
                            upLinkFrame[211:208],
                            upLinkFrame[187:184],
                            upLinkFrame[163:160],
                            upLinkFrame[139:136],
                            upLinkFrame[115:112],
                            upLinkFrame[91:88],
                            upLinkFrame[67:64]};

                    // Code 5
                    dataFec12[201:170] = {upLinkFrame[239:236],
                            upLinkFrame[215:212],
                            upLinkFrame[191:188],
                            upLinkFrame[167:164],
                            upLinkFrame[143:140],
                            upLinkFrame[119:116],
                            upLinkFrame[95:92],
                            upLinkFrame[71:68]};


                    // FEC
                    fec12 = {upLinkFrame[47:44], upLinkFrame[23:20], upLinkFrame[43:40], upLinkFrame[19:16], upLinkFrame[39:36], upLinkFrame[15:12], upLinkFrame[35:32], upLinkFrame[11:8], upLinkFrame[31:28],
                        upLinkFrame[7:4],   upLinkFrame[27:24], upLinkFrame[3:0]};
                end
			end
		end
	end

endmodule
