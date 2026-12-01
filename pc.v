// 4-bit program counter with jump
module pc (
    input        clk,
    input        rst,
    input        jump,       // 1 = load jump_addr instead of incrementing
    input  [3:0] jump_addr,
    output reg [3:0] pc_out
);
    always @(posedge clk) begin
        if (rst)
            pc_out <= 4'd0;
        else if (jump)
            pc_out <= jump_addr;
        else
            pc_out <= pc_out + 1;
    end
endmodule
