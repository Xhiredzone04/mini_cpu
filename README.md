# Mini 8-bit CPU

A small 8-bit CPU written in Verilog, built block by block.

- alu.v: 8-bit ALU (add, sub, and, or, xor, shifts, pass)

Run: iverilog -o sim alu.v alu_tb.v && vvp sim
