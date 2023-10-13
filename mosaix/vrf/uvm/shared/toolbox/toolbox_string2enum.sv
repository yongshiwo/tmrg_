`ifndef _TOOLBOX_STRING2ENUM_SV
`define _TOOLBOX_STRING2ENUM_SV

class string2enum #(type E=uvm_active_passive_enum);
	static function E convert(string value);
		E p;
		
		p = p.first();
		while (p != p.last()) begin
			if (p.name() == value) begin
				return p;
			end
		end
	endfunction
endclass

`endif //_TOOLBOX_STRING2ENUM_SV
