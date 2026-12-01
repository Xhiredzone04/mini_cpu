`timescale 1ns/1ps
module regfile_tb;
    reg clk = 0;
    reg rst, we;
    reg [2:0] waddr, raddr1, raddr2;
    reg [7:0] wdata;
    wire [7:0] rdata1, rdata2;

    regfile dut (.clk(clk), .rst(rst), .we(we), .waddr(waddr), .wdata(wdata),
                 .raddr1(raddr1), .raddr2(raddr2),
                 .rdata1(rdata1), .rdata2(rdata2));

    always #5 clk = ~clk;

    initial begin
        rst = 1; we = 0; waddr = 0; wdata = 0; raddr1 = 0; raddr2 = 0;
        #12 rst = 0;

        we = 1; waddr = 1; wdata = 8'd11; #10;   // write r1 = 11
        waddr = 2; wdata = 8'd22; #10;           // write r2 = 22
        waddr = 3; wdata = 8'd33; #10;           // write r3 = 33
        we = 0;

        raddr1 = 1; raddr2 = 2; #1;
        $display("read r1=%0d r2=%0d", rdata1, rdata2);
        raddr1 = 3; raddr2 = 0; #1;
        $display("read r3=%0d r0=%0d", rdata1, rdata2);

        waddr = 1; wdata = 8'd99; #10;           // we=0, write should be ignored
        raddr1 = 1; #1;
        $display("r1 with we=0: %0d (expect 11)", rdata1);

        we = 1; #10; we = 0;                     // now enable the write
        raddr1 = 1; #1;
        $display("r1 with we=1: %0d (expect 99)", rdata1);
        $finish;
    end
endmodule
