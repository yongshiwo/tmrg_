TEST ?= clk_gen_uvc_test
MODE ?= batch
VERBOSITY ?= UVM_HIGH
SEED ?= 1

RDIR = work
XRUN = xrun -64bit -licqueue -sv -disable_sem2009 -access +rwc -timescale 1ns/1ps

GUI_OPTS =
ifeq ($(MODE),gui)
	GUI_OPTS += -gui
endif

sim:
		@mkdir -p $(RDIR)
		cd $(RDIR) && $(XRUN) -F $(PWD)/../clk_gen_uvc.f $(PWD)/$(TEST).sv -top tb -uvm -uvmhome CDNS-1.2 +UVM_TESTNAME=$(TEST) $(GUI_OPTS) -seed $(SEED) -coverage all -covoverwrite +UVM_VERBOSITY=$(VERBOSITY)
	
clean:
		rm -rf $(RDIR)

