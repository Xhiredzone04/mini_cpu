# Mini 8-bit CPU

![CI](https://github.com/Xhiredzone04/mini_cpu/actions/workflows/ci.yml/badge.svg)

A small single-cycle 8-bit CPU written in Verilog, built block by block.

## Blocks
- alu.v: 8-bit ALU (add, sub, and, or, xor, shifts, pass)
- regfile.v: 8 x 8-bit register file (1 write port, 2 read ports)
- pc.v: 4-bit program counter with jump
- imem.v: 16 x 16-bit instruction ROM
- cpu.v: top level connecting everything

## Instructions
- ADD/SUB/AND/OR/XOR (opcodes 0 to 4), SHL/SHR (5, 6), MOV (7)
- LDI (opcode 8): load an 8-bit constant
- JEQ (opcode 9): jump if two registers are equal
- JMP (opcode F): jump to an address

## Run
iverilog -o sim alu.v regfile.v pc.v imem.v cpu.v cpu_tb.v && vvp sim

## Assembler and tests
Write programs in `programs/*.asm` and run them with the assembler:

    make run PROG=multiply     # assemble to imem.v and simulate
    make check                 # self-checking regression (PASS/FAIL)

Instructions: ADD/SUB/AND/OR/XOR rd,ra,rb | SHL rd,ra | SHR rd,ra | MOV rd,rb |
LDI rd,imm | JEQ ra,rb,label (target 0-7) | JMP label | NOP | HALT

`make run` overwrites `imem.v`; restore the default with `git checkout imem.v`.
