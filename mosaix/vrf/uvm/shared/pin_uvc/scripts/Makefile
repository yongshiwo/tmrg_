TEST_NAME ?= pin_uvc_test_base
MODE ?= batch
OPTS ?=
PLUSARGS ?=
SEED ?= 1

ifeq (MODE, gui)
	OPTS += -gui
endif

sim:
	xrun -sv -disable_sem2009 -f $(PIN_UVC_DIR)/pin_uvc.fl -access +rwc -timescale 1ns/1ps -top pin_uvc_tb_top -uvm -uvmhome CDNS-1.2 +UVM_TESTNAME=$(TEST_NAME) $(PLUSARGS) -input $(PIN_UVC_DIR)/scripts/run.tcl $(OPTS) +svseed+$(SEED) -seed $(SEED)

comp:
	xrun -sv -disable_sem2009 -f $(PIN_UVC_DIR)/pin_uvc.fl -access +rwc -timescale 1ns/1ps -uvm -uvmhome CDNS-1.2 -elaborate -top pin_uvc_tb_top -coverage all

regr:
	xrun -sv -disable_sem2009 -f $(PIN_UVC_DIR)/pin_uvc.fl -access +rwc -timescale 1ns/1ps -top pin_uvc_tb_top -uvm -uvmhome CDNS-1.2 +UVM_TESTNAME=$(BRUN_TEST_NAME) $(PLUSARGS) -input $(PIN_UVC_DIR)/scripts/run.tcl $(OPTS) +svseed+$(BRUN_SV_SEED) -seed $(SEED) -coverage all

clean:
	rm -rf xcelium.* xrun.*
