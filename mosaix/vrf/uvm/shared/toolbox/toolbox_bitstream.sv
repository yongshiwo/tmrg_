`ifndef _TOOLBOX_BITSTREAM_SVH
`define _TOOLBOX_BITSTREAM_SVH

class toolbox_bitstream extends uvm_object;
   bit data[$];
   int r_ptr;
   
   `uvm_object_utils(toolbox_bitstream)
   
   function new (string name = "toolbox_bitstream");
      super.new(name);
      data.delete();
      r_ptr = -1;
   endfunction
   
   virtual function void init_parsing();
      r_ptr = data.size()-1;
   endfunction
   
   virtual function void push_block(longint unsigned in_data, int unsigned size);
      if (size > 64) begin
         `uvm_warning("TOOLBOX_BITSTREAM", "Unsopported  data size. Using 64 bits.")
         size = 64;
      end
      else if (size == 0) begin
         `uvm_warning("TOOLBOX_BITSTREAM", "Null size operation. No effect.")
      end
      
      for (int b = size-1; b >= 0; b--)
         data.push_back(in_data[b]);
   endfunction
   
   virtual function longint unsigned get_next_slice(int unsigned size);
      byte unsigned ret;
      
      if (size > 64) begin
         `uvm_warning("TOOLBOX_BITSTREAM", "Unsopported slice size. Using 32 bits")
         size = 64;
      end
      
      if (size == 0) begin
         `uvm_warning("TOOLBOX_BITSTREAM", "Null-size operation. Returning 0")
         return 0;
      end
      else begin
         for (int b = size-1; b >= 0; b--) begin
            ret[b] = data[r_ptr--];
         end
      end
      
      return ret;
   endfunction
   
   virtual function longint unsigned peek_next_slice(int unsigned size);
      byte unsigned ret;
      
      if (size > 64) begin
         `uvm_warning("TOOLBOX_BITSTREAM", "Unsopported slice size. Using 32 bits")
         size = 64;
      end
      
      if (size == 0) begin
         `uvm_warning("TOOLBOX_BITSTREAM", "Null-size operation. Returning 0")
         return 0;
      end
      else begin
         int unsigned ptr = r_ptr;
         for (int b = size-1; b >= 0; b--) begin
            ret[b] = data[ptr--];
         end
      end
      
      return ret;
   endfunction
   
   virtual function bit empty();
      return (r_ptr <= 0);
   endfunction
   
   virtual function bit rollback(int n_bits);
      r_ptr += n_bits;
   endfunction
   
   virtual function bit fast_forward(int n_bits);
      r_ptr -= n_bits;
   endfunction
   
   virtual function int unsigned size();
      return r_ptr;
   endfunction
   
   virtual function void delete();
      data.delete();
   endfunction
   
   virtual function void do_copy(uvm_object rhs);
      toolbox_bitstream rhs_;
      
      if ($cast(rhs_, rhs)) begin
         data = rhs_.data;
         r_ptr = rhs_.r_ptr;
      end
      else
         `uvm_error("RD53_BITSTREAM_T", "Unexpected rhs in do_copy");
   endfunction
   
   virtual function bit do_compare(uvm_object rhs, uvm_comparer comparer);
      toolbox_bitstream rhs_;
      
      if ($cast(rhs_, rhs)) begin
         return (super.do_compare(rhs, comparer) && rhs_.data == data && rhs_.r_ptr == r_ptr);
      end
      else
         `uvm_error("RD53_BITSTREAM_T", "Unexpected rhs in do_compare");
   endfunction
   
   virtual function string convert2string();
      string msg = "";
      
      for (int b = data.size()-1; b >= 0; b--)
         msg = {msg, $sformatf("%0d", data[b])};
      return msg;
   endfunction
   
   virtual function void do_print(uvm_printer printer);
      printer.m_string = convert2string();
   endfunction
endclass

`endif //_TOOLBOX_BITSTREAM_SVH