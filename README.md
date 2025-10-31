# Sequential Circuits: Latches

By Joshua Richmond and Dylan Duljkovic

## Lab Summary

In this lab, we learned about and implemented latches using Verilog. Specifically, we implemented a simple
1-bit d-latch as well as 4 8-bit registers. Each of the registers is selected using a 2-bit address input
implemented with 2 demuxes (one for the store bit and one for the data) and 1 mux (for the output). This
lab was a bit different than other labs because we had to use behavioral Verilog instead of structural
Verilog.

## Lab Questions

### Why can we not just use structural Verilog to implement latches?

We can't use structural Verilog to implement latches because that would involve creating a circular
dependency. Verilog catches this and assumes that it would create an infinite loop. Because of this, we
use behavioral Verilog so that it implements the latch correctly.

### What is the meaning of always @(*) in a sensitivity block?

The "*" wildcard simply includes any input within the always block into the sensitivity list. This can
help to simplify code and reduce unintended behavior or errors.

### What importance is memory to digital circuits?

Memory is **extremely** important to digital circuits. Memory allows the computer to temporarily store
a value longer than a single clock cycle. If computers didn't have memory, no values could be operated
on or stored unless they were a direct output of a circuit with static inputs.