SLOW_CONTROL_DIR	= $(MOSAIX_GIT_ROOT)/slow_control
RDL_FILES  			= $(wildcard $(SLOW_CONTROL_DIR)/rdl/*.rdl)
ENDPOINTS  			= $(notdir $(RDL_FILES:.rdl=) )
JSON_FILES 			= $(addprefix $(SLOW_CONTROL_DIR)/.work/, $(addsuffix .json, $(ENDPOINTS)))
RTL_FILES_REG		= $(addprefix $(SLOW_CONTROL_DIR)/rtl/gen/, $(addsuffix _regs.sv, $(ENDPOINTS)))
RTL_FILES_EP		= $(addprefix $(SLOW_CONTROL_DIR)/rtl/gen/, $(addsuffix _endpoint.sv, $(ENDPOINTS)))
RTL_FILES_EP_INST	= $(addprefix $(SLOW_CONTROL_DIR)/rtl/gen/, $(addsuffix _endpoint_inst.svh, $(ENDPOINTS)))
MD_FILES			= $(addprefix $(MOSAIX_GIT_ROOT)/docs/gen/, $(addsuffix _regs.md, $(ENDPOINTS)))
RENDER_PY			= $(SLOW_CONTROL_DIR)/scripts/render.py
RDL2JSON_PY			= $(SLOW_CONTROL_DIR)/scripts/rdl2json.py

all: rtl doc

rtl: $(RTL_FILES_EP) $(RTL_FILES_REG) $(RTL_FILES_EP_INST)

doc: $(MD_FILES)

json: $(JSON_FILES)

$(SLOW_CONTROL_DIR)/rtl/gen/%_regs.sv: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/regs.sv
	\mkdir -p $(SLOW_CONTROL_DIR)/rtl/gen/
	$(RENDER_PY) -json $< -mako $(SLOW_CONTROL_DIR)/scripts/templates/regs.sv -ofile $@

$(SLOW_CONTROL_DIR)/rtl/gen/%_endpoint.sv: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/endpoint.sv
	\mkdir -p $(SLOW_CONTROL_DIR)/rtl/gen/
	$(RENDER_PY) -json $< -mako $(SLOW_CONTROL_DIR)/scripts/templates/endpoint.sv -ofile $@

$(SLOW_CONTROL_DIR)/rtl/gen/%_endpoint_inst.svh: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/endpoint_inst.svh
	\mkdir -p $(SLOW_CONTROL_DIR)/rtl/gen/
	$(RENDER_PY) -json $< -mako $(SLOW_CONTROL_DIR)/scripts/templates/endpoint_inst.svh -ofile $@

$(SLOW_CONTROL_DIR)/.work/%.json: $(SLOW_CONTROL_DIR)/rdl/%.rdl
	\mkdir -p $(SLOW_CONTROL_DIR)/.work/
	$(RDL2JSON_PY) -rdl $< -json $@

$(MOSAIX_GIT_ROOT)/docs/gen/%_regs.md: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/regs.md
	\mkdir -p $(MOSAIX_GIT_ROOT)/docs/gen/
	$(RENDER_PY) -json $< -mako $(SLOW_CONTROL_DIR)/scripts/templates/regs.md -ofile $@

clean:
	\rm $(JSON_FILES) $(RTL_FILES_EP) $(RTL_FILES_REG)

debug:
	echo $(RDL_FILES)
	echo $(ENDPOINTS)
	echo $(JSON_FILES)
	echo $(SLOW_CONTROL_DIR)/rtl/gen/_endpoint.sv
