`ifndef _TOOLBOX_MACROS_SVH
`define _TOOLBOX_MACROS_SVH

`define TOOLBOX_PLUSARG_INT(name, dest) \
	$value$plusargs({name,"=%d"}, dest)

`define TOOLBOX_PLUSARG_STR(name, dest) \
	$value$plusargs({name,"=%s"}, dest)

`define TOOLBOX_PLUSARG_ENUM(enumtype, name, dest) begin \
	string tmp;\
\
	`TOOLBOX_PLUSARG_STR(name, tmp)\
	dest = string2enum#(enumtype)::convert(tmp);\
end

`define TOOLBOX_PLUSARG_INT_DEFAULT(name, dest, defval) begin \
	if (!`TOOLBOX_PLUSARG_INT(name, dest)) \
		dest = defval; \
end

`define TOOLBOX_PLUSARG_STR_DEFAULT(name, dest, defval) begin \
	if (!`TOOLBOX_PLUSARG_STR(name, dest)) \
		dest = defval; \
end

`define TOOLBOX_PLUSARG_ENUM_DEFAULT(enumtype, name, dest, defval) begin \
	string tmp;\
	\
	if (!`TOOLBOX_PLUSARG_STR(name, tmp)) \
		dest = defval; \
	else \
		dest = string2enum#(enumtype)::convert(tmp); \
end

`define TOOLBOX_PLUSARG_INT_NORAND(name, dest) begin \
	if (`TOOLBOX_PLUSARG_INT(name, dest)) \
		dest.rand_mode(0); \
end

`define TOOLBOX_PLUSARG_ENUM_NORAND(name, dest) begin \
	string tmp; \
	\
	if (`TOOLBOX_PLUSARG_STR(name, tmp)) begin \
		dest = string2enum::convert(tmp); \
		dest.rand_mode(0); \
	end \
end

`define TOOLBOX_GET_OBJECT(name, dest, objtype, ctxt=null, inst_name="") \
	uvm_config_db#(objtype)::get(ctxt, inst_name, name, dest)

`define TOOLBOX_GET_OBJECT_OR_FAIL(name, dest, objtype, ctxt=null, inst_name="") begin \
	if (!`TOOLBOX_GET_OBJECT(name, dest, objtype, ctxt, inst_name)) \
		`uvm_fatal("TOOLBOX_GET_OBJECT", {"Could not retrieve ", name, `" from config db, destination dest`"}) \
end

`define TOOLBOX_GET_OBJECT_OR_CREATE(name, dest, objtype, ctxt=null, inst_name="") begin \
	if (!`TOOLBOX_GET_OBJECT(name, dest, objtype, ctxt, inst_name)) begin \
		dest = objtype::type_id::create(name); \
	end\
end

`define TOOLBOX_GET_VIF(viftype, ctxt, inst_name="") \
	`TOOLBOX_GET_OBJECT_OR_FAIL("vif", vif, viftype, ctxt, inst_name)

`define TOOLBOX_SAFE_URANDOM(dest, max, min=0) begin \
	process p; \
	string rand_state; \
	\
	p = process::self(); \
	rand_state = p.get_randstate(); \
	dest = $urandom_range(max, min); \
	p.set_randstate(rand_state); \
end

`define TOOLBOX_ANALYSIS_IMP_VECTOR_DECL(SFX) \
	class toolbox_analysis_imp_vector``SFX#(type T=int, type IMP=int) extends uvm_port_base#(uvm_tlm_if_base#(T,T)); \
		local IMP 			m_imp; \
		local int unsigned 	m_idx; \
		\
		function new (string name, IMP imp, int unsigned idx); \
			super.new(name, imp, UVM_IMPLEMENTATION, 1, 1); \
			\
			m_imp = imp; \
			m_idx = idx; \
			\
			m_if_mask = `UVM_TLM_ANALYSIS_MASK; \
		endfunction \
		\
		`UVM_TLM_GET_TYPE_NAME({"toolbox_analysis_imp_vector", `"SFX`"}) \
		\
		virtual function void write(input T t); \
			m_imp.write``SFX(t, m_idx); \
		endfunction \
	\
	endclass

`define TOOLBOX_NAMED_ANALYSIS_IMP_VECTOR_DECL(NAME, SFX, T, IMP) \
	class ``NAME extends uvm_port_base#(uvm_tlm_if_base#(T,T)); \
		local IMP 			m_imp; \
		local int unsigned 	m_idx; \
		\
		function new (string name, IMP imp, int unsigned idx); \
			super.new(name, imp, UVM_IMPLEMENTATION, 1, 1); \
			\
			m_imp = imp; \
			m_idx = idx; \
			\
			m_if_mask = `UVM_TLM_ANALYSIS_MASK; \
		endfunction \
		\
		`UVM_TLM_GET_TYPE_NAME("toolbox_analysis_imp_vector") \
		\
		virtual function void write(input T t); \
			m_imp.write``SFX(t, m_idx); \
		endfunction \
	\
	endclass
`endif //_TOOLBOX_MACROS_SVH
