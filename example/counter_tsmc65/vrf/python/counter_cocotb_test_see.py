import logging

import cocotb
from cocotb.triggers import Timer, FallingEdge, RisingEdge
from cocotb.clock import Clock
from cocotb.result import TestFailure

import cocotb_fault_injection as fault_inj
import see_tech_info.tsmc65 as tsmc65

class CounterTestbench:
    def __init__(self, dut):
        self.dut = dut
        self.expected = []
        self.actual = []
    
    @cocotb.coroutine
    def reset(self):
        self.dut.rst <= 1
        yield Timer(1)
        yield FallingEdge(self.dut.clk)
        self.dut.rst <= 0

    @cocotb.coroutine
    def check_count(self):
        # check monotonicity
        for i in range(64*256):
            yield FallingEdge(self.dut.clk)
            self.expected.append(i % 256)
            self.actual.append(int(self.dut.q))
            if self.expected[-1] != self.actual[-1]:
                self.dut._log.info("Expected: %d, Actual: %d" %((i % 256), int(self.dut.q)))
                raise TestFailure("Mismatch in output.")

@cocotb.test()
def counter_cocotb_test_see(dut):
    dut._log.info("Running test!")

    tb = CounterTestbench(dut)
    clock = cocotb.fork(Clock(dut.clk, 25, units='ns').start())
    
    fi = fault_inj.HierarchyFaultInjector(
        root=dut.DUT,
        mttf_timer=fault_inj.BoundedRandomTimer(mttf_min=50, mttf_max=100, units="ns"),
        transient_duration_timer=Timer(1, "ns"),
        injection_strategy=fault_inj.RandomInjectionStrategy(),
        injection_goal=fault_inj.SEEsPerNode(100),
        leaf_module_info=tsmc65.see_info(),
        log_level=logging.DEBUG)

    yield tb.reset()
    cocotb.fork(fi.start())

    yield tb.check_count()

    dut._log.info("Finished!")
    fi.print_summary()

