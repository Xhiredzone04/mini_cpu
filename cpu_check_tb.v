`timescale 1ns/1ps
`ifndef REG
`define REG 1
`endif
`ifndef VAL
`define VAL 0
`endif
`ifndef CYC
`define CYC 20
`endif
module cpu_check_tb;
    reg clk = 0;
    reg rst;
    wire [3:0]  pc_out;
    wire [15:0] instr;

    cpu dut (.clk(clk), .rst(rst), .pc_out(pc_out), .instr(instr));

    always #5 clk = ~clk;

    initial begin
        rst = 1;
        #12 rst = 0;
        #(`CYC * 10);
        if (dut.u_rf.regs[`REG] === `VAL)
            $display("PASS r%0d = %0d", `REG, `VAL);
        else
            $display("FAIL r%0d = %0d, expected %0d", `REG, dut.u_rf.regs[`REG], `VAL);
        $finish;
    end
endmodule
