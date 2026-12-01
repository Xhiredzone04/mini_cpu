// 8 x 8-bit register file: 1 write port, 2 read ports
module regfile (
    input        clk,
    input        rst,        // synchronous reset, clears all registers
    input        we,         // write enable
    input  [2:0] waddr,      // which register to write
    input  [7:0] wdata,      // data to write
    input  [2:0] raddr1,     // read port 1 address
    input  [2:0] raddr2,     // read port 2 address
    output [7:0] rdata1,
    output [7:0] rdata2
);
    reg [7:0] regs [0:7];
    integer i;

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1)
                regs[i] <= 8'd0;
        end else if (we) begin
            regs[waddr] <= wdata;
        end
    end

    assign rdata1 = regs[raddr1];
    assign rdata2 = regs[raddr2];
endmodule
