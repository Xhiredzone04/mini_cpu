// 16 x 16-bit instruction ROM (hardcoded program)
module imem (
    input      [3:0]  addr,
    output reg [15:0] instr
);
    always @(*) begin
        case (addr)
            4'd0: instr = 16'h8205;  // LDI r1, 5
            4'd1: instr = 16'h8403;  // LDI r2, 3
            4'd2: instr = 16'h0650;  // ADD r3, r1, r2
            4'd3: instr = 16'hF003;  // JMP 3 (loop here forever)
            default: instr = 16'h0000;
        endcase
    end
endmodule
