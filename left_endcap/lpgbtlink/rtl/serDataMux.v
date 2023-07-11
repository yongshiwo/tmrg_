/* ******************************************************************************
 *  GBTX Project, Copyright (C) CERN                                           *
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
 *                                                                             *
 *  History:                                                                   *
 *  2015/08/14 Szymon Kulis    : Created                                       *
 *  2016/11/30 Szymon Kulis    : Bits swapped                                  *
 *  2023/05/26 Pedro Leitao    : Removed tx_data_rate, forced to 5GFEC12       *
 *                                                                             *
 **************************************************************************** */

module serDataMux (
    input  [127:0] dataIn,
    output [ 63:0] dataSer1,
    output [ 63:0] dataSer3
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  wire [63:0] lowSpeedHigh = {
    dataIn[127],
    dataIn[125],
    dataIn[123],
    dataIn[121],
    dataIn[119],
    dataIn[117],
    dataIn[115],
    dataIn[113],
    dataIn[111],
    dataIn[109],
    dataIn[107],
    dataIn[105],
    dataIn[103],
    dataIn[101],
    dataIn[99],
    dataIn[97],
    dataIn[95],
    dataIn[93],
    dataIn[91],
    dataIn[89],
    dataIn[87],
    dataIn[85],
    dataIn[83],
    dataIn[81],
    dataIn[79],
    dataIn[77],
    dataIn[75],
    dataIn[73],
    dataIn[71],
    dataIn[69],
    dataIn[67],
    dataIn[65],
    dataIn[63],
    dataIn[61],
    dataIn[59],
    dataIn[57],
    dataIn[55],
    dataIn[53],
    dataIn[51],
    dataIn[49],
    dataIn[47],
    dataIn[45],
    dataIn[43],
    dataIn[41],
    dataIn[39],
    dataIn[37],
    dataIn[35],
    dataIn[33],
    dataIn[31],
    dataIn[29],
    dataIn[27],
    dataIn[25],
    dataIn[23],
    dataIn[21],
    dataIn[19],
    dataIn[17],
    dataIn[15],
    dataIn[13],
    dataIn[11],
    dataIn[9],
    dataIn[7],
    dataIn[5],
    dataIn[3],
    dataIn[1]
  };

  wire [63:0] lowSpeedLow = {
    dataIn[126],
    dataIn[124],
    dataIn[122],
    dataIn[120],
    dataIn[118],
    dataIn[116],
    dataIn[114],
    dataIn[112],
    dataIn[110],
    dataIn[108],
    dataIn[106],
    dataIn[104],
    dataIn[102],
    dataIn[100],
    dataIn[98],
    dataIn[96],
    dataIn[94],
    dataIn[92],
    dataIn[90],
    dataIn[88],
    dataIn[86],
    dataIn[84],
    dataIn[82],
    dataIn[80],
    dataIn[78],
    dataIn[76],
    dataIn[74],
    dataIn[72],
    dataIn[70],
    dataIn[68],
    dataIn[66],
    dataIn[64],
    dataIn[62],
    dataIn[60],
    dataIn[58],
    dataIn[56],
    dataIn[54],
    dataIn[52],
    dataIn[50],
    dataIn[48],
    dataIn[46],
    dataIn[44],
    dataIn[42],
    dataIn[40],
    dataIn[38],
    dataIn[36],
    dataIn[34],
    dataIn[32],
    dataIn[30],
    dataIn[28],
    dataIn[26],
    dataIn[24],
    dataIn[22],
    dataIn[20],
    dataIn[18],
    dataIn[16],
    dataIn[14],
    dataIn[12],
    dataIn[10],
    dataIn[8],
    dataIn[6],
    dataIn[4],
    dataIn[2],
    dataIn[0]
  };

  assign dataSer1 = lowSpeedLow;
  assign dataSer3 = lowSpeedHigh;
endmodule
