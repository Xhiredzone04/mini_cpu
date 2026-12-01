`timescale 1ns/1ps
module fetch_tb;
    reg clk = 0;
    reg rst, jump;
    reg [3:0] jump_addr;
    wire [3:0] pc_out;
    wire [15:0] instr;

    pc   u_pc   (.clk(clk), .rst(rst), .jump(jump), .jump_addr(jump_addr), .pc_out(pc_out));
    imem u_imem (.addr(pc_out), .instr(instr));

    always #5 clk = ~clk;

    initial begin
        rst = 1; jump = 0; jump_addr = 0;
        #12 rst = 0;
        repeat (5) begin
            #10 $display("pc=%0d instr=%h", pc_out, instr);
        end
        jump = 1; jump_addr = 0; #10;    // jump back to address 0
        jump = 0; #1;
        $display("after jump: pc=%0d instr=%h", pc_out, instr);
        $finish;
    end
endmodule
