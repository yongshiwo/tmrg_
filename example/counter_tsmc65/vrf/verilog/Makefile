TOPLEVEL_LANG ?= verilog
TMR ?= 1
VCD ?= 0
SEE ?= 0

# Pass TMR define to iverilog in case TMR is selected
ifeq ($(TMR), 1)
	COMPILE_ARGS:=-DTMR
	SEE:=1
endif

# Pass VCD option to iverilog in case VCD is enabled
ifeq ($(VCD), 1)
	COMPILE_ARGS:=$(COMPILE_ARGS) -DVCD
endif

# use either TMR or non-TMR version of implementation
ifeq ($(TMR), 0)
	RTL_SOURCES = ../../rtl/counter.v
else
	RTL_SOURCES = ../../tmr/counterTMR.v
endif

export RTL_SOURCES
export SEE

VRF_SOURCES += counterWrapper.v counter_verilog_test.v

VERILOG_SOURCES = $(RTL_SOURCES) $(VRF_SOURCES)


iverilog:$(VERILOG_SOURCES)
	iverilog $? -o counter $(COMPILE_ARGS)
	./counter

../../tmr/counterTMR.v:../../rtl/counter.v
	mkdir -p ../../tmr
	tmrg ../../rtl/counter.v --tmr-dir ../../tmr/
