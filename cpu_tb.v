`timescale 1ns/1ps
module cpu_tb;
    reg clk = 0;
    reg rst;
    wire [3:0]  pc_out;
    wire [15:0] instr;

    cpu dut (.clk(clk), .rst(rst), .pc_out(pc_out), .instr(instr));

    always #5 clk = ~clk;

    initial begin
        rst = 1;
        #12 rst = 0;
        repeat (6) begin
            #10 $display("t=%0t pc=%0d instr=%h r1=%0d r2=%0d r3=%0d",
                $time, pc_out, instr,
                dut.u_rf.regs[1], dut.u_rf.regs[2], dut.u_rf.regs[3]);
        end
        $finish;
    end
endmodule
