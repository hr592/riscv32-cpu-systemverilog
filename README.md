# 32-bit RISC-V CPU in SystemVerilog

**Status: Work in Progress**

A 32-bit RISC-V-subset CPU being designed and verified in SystemVerilog.

## Project Goal

Build a working processor with an instruction decoder, register file, ALU, program counter and control logic.

## Current Progress

- 2:1 multiplexer
- 1-bit full adder and 4-bit ripple-carry adder
- 32-bit ALU supporting ADD, SUB, AND, OR and XOR
- Self-checking ALU testbench with directed, boundary and randomized tests
- D flip-flop
- 32-bit register with synchronous reset and enable

## Tools

- SystemVerilog
- Verilator
- Visual Studio Code
- macOS

## Next Steps

- Implement and verify a 32-register register file
- Implement RISC-V instruction decoding
- Integrate the CPU datapath and control logic
- Run processor-level test programs

More documentation and verification results will be added as the project develops.