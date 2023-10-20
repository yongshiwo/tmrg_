TEST_NAME ?= clk_gen_uvc_test_base
MODE ?= batch
OPTS =
PLUSARGS =
VERBOSITY = UVM_HIGH
SEED ?= 1

ifeq ($(MODE),gui)
	OPTS += -gui
endif

sim:
	xrun -sv -disable_sem2009 -f $(CLK_UVC_DIR)/clk_gen_uvc.fl -access +rwc -timescale 1ns/1ps -top clk_gen_uvc_tb_top -uvm -uvmhome CDNS-1.2 +UVM_TESTNAME=$(TEST_NAME) $(PLUSARGS) $(OPTS) -input $(CLK_UVC_DIR)/scripts/run.tcl  +svseed+$(SEED) -seed $(SEED) -coverage all -covoverwrite +UVM_VERBOSITY=$(VERBOSITY)
	
comp:
	xrun -sv -disable_sem2009 -f $(CLK_UVC_DIR)/clk_gen_uvc.fl -access +rwc -timescale 1ns/1ps -uvm -uvmhome CDNS-1.2 -elaborate -top clk_gen_uvc_tb_top -coverage all

regr:
	xrun -sv -disable_sem2009 -f $(CLK_UVC_DIR)/clk_gen_uvc.fl -access +rwc -timescale 1ns/1ps -top clk_gen_uvc_tb_top -uvm -uvmhome CDNS-1.2 +UVM_TESTNAME=$(BRUN_TEST_NAME) $(PLUSARGS) -input $(CLK_UVC_DIR)/scripts/run.tcl $(OPTS) +svseed+$(BRUN_SV_SEED) -seed $(BRUN_SV_SEED) -coverage all +UVM_VERBOSITY=UVM_NONE

clean:
	rm -rf xcelium.* xrun.*
