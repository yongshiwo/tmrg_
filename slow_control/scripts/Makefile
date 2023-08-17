SLOW_CONTROL_DIR	= $(MOSAIX_GIT_ROOT)/slow_control
RDL_FILES  			= $(wildcard $(SLOW_CONTROL_DIR)/rdl/*.rdl)
ENDPOINTS  			= $(notdir $(RDL_FILES:.rdl=) )

JSON_FILES 			= $(addprefix $(SLOW_CONTROL_DIR)/.work/, $(addsuffix .json, $(ENDPOINTS)))
RTL_FILES_REG		= $(addprefix $(SLOW_CONTROL_DIR)/rtl/gen/, $(addsuffix _regs.sv, $(ENDPOINTS)))
RTL_FILES_EP		= $(addprefix $(SLOW_CONTROL_DIR)/rtl/gen/, $(addsuffix _endpoint.sv, $(ENDPOINTS)))
RTL_FILES_EP_INST	= $(addprefix $(SLOW_CONTROL_DIR)/rtl/gen/, $(addsuffix _endpoint_inst.svh, $(ENDPOINTS)))
MD_FILES			= $(addprefix $(MOSAIX_GIT_ROOT)/docs/gen/, $(addsuffix _regs.md, $(ENDPOINTS)))
UVM_CSV_FILES		= $(addprefix $(SLOW_CONTROL_DIR)/.work/, $(addsuffix _regs.csv, $(ENDPOINTS)))
UVM_REG_FILES		= $(addprefix $(SLOW_CONTROL_DIR)/vrf/uvm/gen/, $(addsuffix _regs_pkg.sv, $(ENDPOINTS)))
ALL_FILES			= $(JSON_FILES) $(RTL_FILES_EP) $(RTL_FILES_REG) $(RTL_FILES_EP_INST) $(MD_FILES) $(UVM_CSV_FILES) $(UVM_REG_FILES)

RENDER_PY			= $(SLOW_CONTROL_DIR)/scripts/render.py
RDL2JSON_PY			= $(SLOW_CONTROL_DIR)/scripts/rdl2json.py
VREGUVM				= /eda/siemens/2021-22/RHELx86/QUESTA-CORE-PRIME_2021.3_2/questasim/RUVM_2021.3/vreguvm

all: rtl doc vrf

rtl: $(RTL_FILES_EP) $(RTL_FILES_REG) $(RTL_FILES_EP_INST)

vrf: $(UVM_REG_FILES)

doc: $(MD_FILES)

json: $(JSON_FILES)

csv: $(UVM_CSV_FILES)

$(SLOW_CONTROL_DIR)/.work/%.json: $(SLOW_CONTROL_DIR)/rdl/%.rdl
	\mkdir -p $(SLOW_CONTROL_DIR)/.work/
	$(RDL2JSON_PY) -rdl $< -json $@

$(SLOW_CONTROL_DIR)/rtl/gen/%_regs.sv: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/regs.sv
	\mkdir -p $(SLOW_CONTROL_DIR)/rtl/gen/
	$(RENDER_PY) -json $< -mako $(word 2,$^) -ofile $@

$(SLOW_CONTROL_DIR)/rtl/gen/%_endpoint.sv: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/endpoint.sv
	\mkdir -p $(SLOW_CONTROL_DIR)/rtl/gen/
	$(RENDER_PY) -json $< -mako $(word 2,$^) -ofile $@

$(SLOW_CONTROL_DIR)/rtl/gen/%_endpoint_inst.svh: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/endpoint_inst.svh
	\mkdir -p $(SLOW_CONTROL_DIR)/rtl/gen/
	$(RENDER_PY) -json $< -mako $(word 2,$^) -ofile $@

$(MOSAIX_GIT_ROOT)/docs/gen/%_regs.md: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/regs.md
	\mkdir -p $(MOSAIX_GIT_ROOT)/docs/gen/
	$(RENDER_PY) -json $< -mako $(word 2,$^) -ofile $@

$(SLOW_CONTROL_DIR)/.work/%_regs.csv: $(SLOW_CONTROL_DIR)/.work/%.json $(SLOW_CONTROL_DIR)/scripts/templates/regs.csv
	\mkdir -p $(SLOW_CONTROL_DIR)/.work/
	$(RENDER_PY) -json $< -mako $(word 2,$^) -ofile $@

$(SLOW_CONTROL_DIR)/vrf/uvm/gen/%_regs_pkg.sv: $(SLOW_CONTROL_DIR)/.work/%_regs.csv
	\mkdir -p $(SLOW_CONTROL_DIR)/vrf/uvm/gen/
	$(VREGUVM) -block $*_reg_block -csvin $< -uvmout $@ -autoinstance
	\sed -i 's/Creation Date.*//' $@
	\sed -i 's/Created by.*//' $@

check_latest:
	git diff --exit-code --name-only $(ALL_FILES)

clean:
	\rm -f $(ALL_FILES)

debug:
	echo $(RDL_FILES)
	echo $(ENDPOINTS)
	echo $(JSON_FILES)
	echo $(SLOW_CONTROL_DIR)/rtl/gen/_endpoint.sv
