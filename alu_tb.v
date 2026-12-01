`timescale 1ns/1ps
module alu_tb;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] y;
    wire       zero;
    integer i;

    alu dut (.a(a), .b(b), .op(op), .y(y), .zero(zero));

    initial begin
        a = 8'd12; b = 8'd5;
        for (i = 0; i < 8; i = i + 1) begin
            op = i[2:0];
            #10;
            $display("op=%0d a=%0d b=%0d -> y=%0d zero=%b", op, a, b, y, zero);
        end
        $finish;
    end
endmodule
