# Mini 8-bit CPU

A small single-cycle 8-bit CPU written in Verilog, built block by block.

## Blocks
- alu.v: 8-bit ALU (add, sub, and, or, xor, shifts, pass)
- regfile.v: 8 x 8-bit register file (1 write port, 2 read ports)
- pc.v: 4-bit program counter with jump
- imem.v: 16 x 16-bit instruction ROM
- cpu.v: top level connecting everything

## Instructions
- ADD/SUB/AND/OR/XOR (opcodes 0 to 4)
- LDI (opcode 8): load an 8-bit constant
- JEQ (opcode 9): jump if two registers are equal
- JMP (opcode F): jump to an address

## Run
iverilog -o sim alu.v regfile.v pc.v imem.v cpu.v cpu_tb.v && vvp sim
bad line
