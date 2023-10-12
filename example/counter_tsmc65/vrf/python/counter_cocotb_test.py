import logging

import cocotb
from cocotb.triggers import Timer, FallingEdge, RisingEdge
from cocotb.clock import Clock
from cocotb.result import TestFailure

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
def counter_cocotb_test(dut):
    dut._log.info("Running test!")

    tb = CounterTestbench(dut)
    clock = cocotb.fork(Clock(dut.clk, 25, units='ns').start())
    
    yield tb.reset()
    yield tb.check_count()

    dut._log.info("Finished!")
