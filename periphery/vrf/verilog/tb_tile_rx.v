/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/09/21 Pedro Leitao    : Created                                       *
**  2024/01/16 Manuel Viqueira Rodriguez    : Adding protocol receiver and     *
**                               basic error detections.                       *
**                                                                             *
**                                                                             *
**  To be used as part of testbench                                            *
**  Decodes the data coming from the tile                                      *
********************************************************************************/


module tb_tile_rx #(
    parameter Filename = "tb_tile_rx.txt"
) (
    input  wire clk160M,
    input  wire data_i,
    input  wire rst_i,
    output wire lock_o
);

  localparam LockConfidenceThres = 7;
  string filename_ = $sformatf("%s", Filename);

  wire   data_i_;
  assign data_i_ = data_i === 1'bx ? $urandom() : data_i;

  //Variables for reading input data
  integer num_pixel_hits[4][$];
  integer current_frame_pixel_hits[4];
  reg [7:0] frame_counter;
  reg [3:0] readed_regions;
  reg [3:0] region;

  // frame alignment management
  reg skip_cycle = 0;
  wire clk40M;
  reg lock;

  tb_clkdiv tb_clkdiv_inst (
      .clk160M_i(clk160M),
      .skip_cycle_i(skip_cycle),
      .clk40M_o(clk40M)
  );

  //Communication link word parameters
  localparam bit MSBData = 1'b0;
  //localparam MSBDataExtension = 5'b11001;
  localparam bit [4:0] MSBTileHeader = 5'b10110;
  localparam bit [2:0] MSBRegionHeader = 3'b100;
  localparam bit [4:0] MSBEmptyFrame = 5'b11000;
  localparam bit [3:0] MSBTileTrailer = 4'b1010;
  localparam bit [2:0] MSBReadoutStatus_1 = 3'b111;
  localparam bit [3:0] MSBReadoutStatus_2_3 = 4'b1101;
  //localparam bit [2:0] MSBidle = 3'b101;
  localparam bit [15:0] IdleWord = 16'hBEEF;

  reg data_i_2;
  always @(negedge clk160M) data_i_2 <= data_i_;

  reg [15:0] rec_data;
  reg [15:0] rs_data;
  reg load_16b = 0;
  always @(posedge clk160M)
    if (rst_i) rec_data <= 0;
    else rec_data <= {rec_data, data_i_2};
  always @(posedge clk40M) begin
    rs_data  <= rec_data;
    load_16b <= 1;
    @(posedge clk40M);
    load_16b <= 0;
    @(posedge clk40M);
    @(posedge clk40M);
  end

  // frame alignment to idle
  wire    rec_idle = rec_data == IdleWord;
  wire    rs_idle = rs_data == IdleWord;
  wire    rs_tile_reg_header = (rs_data[15:13] == MSBRegionHeader);
  wire    rs_tile_trailer = (rs_data[15:13] == MSBTileTrailer);
  wire    rs_tile_header = (rs_data[15:13] == MSBTileHeader);
  wire    rs_tile_data = (rs_data[15] == MSBData);
  wire    rs_special_k_valid = rs_idle | rs_tile_reg_header | rs_tile_trailer | rs_tile_header;
  wire    rs_valid = rs_special_k_valid | rs_tile_data;

  integer lock_confidence;
  initial begin
    lock = 0;
    lock_confidence = 0;
    forever begin
      @(posedge load_16b);
      @(posedge load_16b);
      if (rst_i) lock_confidence = 0;
      if (lock_confidence > LockConfidenceThres) begin
        lock = 1;
      end else begin
        lock = 0;
        if (rs_idle) begin
          lock_confidence = lock_confidence + 1;
        end else begin
          if (lock_confidence == 0) begin
            lock_confidence = 0;
            @(posedge clk160M);
            skip_cycle = 1;
            @(posedge clk160M);
            skip_cycle = 0;
          end else lock_confidence = lock_confidence - 1;
        end
      end
    end
  end
  assign lock_o = lock;

  // store non-idles from tile into rx_msg
  mailbox rx_msg_mbx = new();
  integer rx_msg_mbx_size;
  initial begin
    forever begin
      @(negedge load_16b);
      if (lock) begin
        if (rs_idle == 0) rx_msg_mbx.put(rs_data);
        rx_msg_mbx_size = rx_msg_mbx.num();
      end
    end
  end

  // consume the rx_msg_mbx mailbox
  reg [15:0] rx_msg;
  integer rx_msg_fwrite;


  // Variables used for the status message reception
  reg [3:0] status_message;
  reg [31:0] full_frame_counter;
  int skipped_frames;

  initial begin
    rx_msg_fwrite = $fopen(filename_, "w");
    forever begin
      rx_msg_mbx.get(rx_msg);  //blocking
      $fwrite(rx_msg_fwrite, "%h\n", rx_msg);  // save to file for post processing?

      if (rx_msg[15:11] == MSBTileHeader) begin
        $write("[%s] MSBTileHeader  : %16b", filename_, rx_msg);
        $write(" : TileAddress : %3d", rx_msg[7:0]);
        $write("\n");

        //Pop current frame pixel hits for each region
        //current_frame_pixel_hits = num_pixel_hits.pop_front();
        for (int i = 0; i < 4; i = i + 1) begin
          current_frame_pixel_hits[i] = num_pixel_hits[i].pop_front();
          //num_pixel_hits[i].pop_front();
        end

        readed_regions = {4{1'b1}};

      end

      if (rx_msg[15:11] == MSBEmptyFrame) begin
        $write("[%s] MSBEmptyFrame  : %16b", filename_, rx_msg);
        frame_counter = rx_msg[10:0];
        $write(" : IntgCounter : %4d", frame_counter);
        $write("\n");

        //Pop current frame pixel hits for each region
        //current_frame_pixel_hits = num_pixel_hits.pop_front();
        if ($size(current_frame_pixel_hits[0]) > 0) begin
          for (int i = 0; i < 4; i = i + 1) begin
            current_frame_pixel_hits[i] = num_pixel_hits[i].pop_front();
            if (current_frame_pixel_hits[i] > 0) begin
              $error(
                  " : *E* Region [%d] for integration counter [%d] sent empty but has %10d pixel hits",
                  region, frame_counter, current_frame_pixel_hits[i]);
            end
          end
        end

      end


      if (rx_msg[15:12] == MSBTileTrailer) begin
        $write("[%s] MSBTileTrailer : %16b", filename_, rx_msg);
        $write(" : Checksum : %8b", rx_msg[11:4]);
        $write(" : Reserved : %3b", rx_msg[3:0]);
        $write("\n");


        //Check if all regions with data were correctly sent
        for (int j = 0; j < 4; j++) begin
          if ((readed_regions[j] == 1'b1) && (current_frame_pixel_hits[j] > 0))
            $error(
                " : *E* Region [%d] for integration counter [%d] has data which was not transferred",
                j,
                frame_counter
            );
        end

      end

      if (rx_msg[15:13] == MSBRegionHeader) begin
        $write("[%s] MSBRegionHeader: %16b", filename_, rx_msg);
        region = rx_msg[12:11];
        $write(" : Region : %1d", region);
        frame_counter = rx_msg[10:0];
        $write(" : IntgCounter : %4d", frame_counter);
        $write("\n");

        //Check if current region data was sent before or not
        if (readed_regions[region]) readed_regions[region] = 1'b0;
        else
          $error(
              " : *E* Region [%d] for integration counter [%d] was sent twice",
              region,
              frame_counter
          );

      end

      if (rx_msg[15] == MSBData) begin
        $write("[%s] MSBData        : %b", filename_, rx_msg);
        $write(" : Row : %3d", rx_msg[14:6]);
        $write(" : Column : %3d", rx_msg[5:0]);
        $write("\n");

        //Count the number of hits transmitted for the current region
        if (current_frame_pixel_hits[region] > 0)
          current_frame_pixel_hits[region] = current_frame_pixel_hits[region] - 1;
        else
          $error(
              " : *E* Region [%d] for integration counter [%d] sent more pixel hits than it suppose to",
              region,
              frame_counter
          );

      end

      if (rx_msg[15:13] == MSBReadoutStatus_1) begin
        $warning("[%s] MSBReadoutStatus_1: %16b", filename_, rx_msg);
        $write(" : Status reserved bits : %1d", rx_msg[12:8]);
        $write(" : 8 MSB bits of intgCounter : %4d", rx_msg[7:0]);
        $write("\n");
        status_message = 2;
        full_frame_counter[31:24] = rx_msg[7:0];

      end



      if (rx_msg[15:12] == MSBReadoutStatus_2_3) begin
        $warning("[%s] MSBReadoutStatus_2_3: %16b", filename_, rx_msg);
        $write(" : 12 next bits of intgCounter : %4d", rx_msg[11:0]);
        $write("\n");

        status_message = status_message - 1;

        if (status_message == 1) begin
          full_frame_counter[23:12] = rx_msg[11:0];

        end else if (status_message == 0) begin
          full_frame_counter[11:0] = rx_msg[11:0];

          if (frame_counter == (full_frame_counter[11:0] + 1))
            $warning("Current full frame: %10d. No frames dropped", full_frame_counter);
          else begin
            if (full_frame_counter[11:0] > frame_counter)
              skipped_frames = full_frame_counter[11:0] - frame_counter - 1;
            else skipped_frames = frame_counter - full_frame_counter[11:0];
            $warning("%4d frames dropped", skipped_frames);
            $warning("Current full frame: %10d.", full_frame_counter);

            for (int j = skipped_frames; j > 0; j = j - 1) begin
              for (int i = 0; i < 4; i = i + 1) begin
                num_pixel_hits[i].pop_front();
              end
            end
            frame_counter = full_frame_counter[11:0];
          end
        end else begin
          $error("Status message longer than 3 words");
        end




      end

    end
  end


endmodule

module tb_clkdiv (
    input  wire clk160M_i,
    input  wire skip_cycle_i,
    output wire clk40M_o
);

  reg [1:0] div;
  initial div = 0;
  always @(posedge clk160M_i) div = skip_cycle_i ? div : div - 1;

  assign clk40M_o = div[1];

endmodule
