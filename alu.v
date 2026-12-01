// 8-bit ALU
module alu (
    input      [7:0] a,
    input      [7:0] b,
    input      [2:0] op,
    output reg [7:0] y,
    output           zero    // 1 when result is 0
);
    always @(*) begin
        case (op)
            3'd0: y = a + b;    // ADD
            3'd1: y = a - b;    // SUB
            3'd2: y = a & b;    // AND
            3'd3: y = a | b;    // OR
            3'd4: y = a ^ b;    // XOR
            3'd5: y = a << 1;   // shift left
            3'd6: y = a >> 1;   // shift right
            3'd7: y = b;        // pass B through
        endcase
    end
    assign zero = (y == 8'd0);
endmodule
