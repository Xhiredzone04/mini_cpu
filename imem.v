// 16 x 16-bit instruction ROM: countdown loop
module imem (
    input      [3:0]  addr,
    output reg [15:0] instr
);
    always @(*) begin
        case (addr)
            4'd0: instr = 16'h8203;  // LDI r1, 3
            4'd1: instr = 16'h8401;  // LDI r2, 1
            4'd2: instr = 16'h1250;  // SUB r1, r1, r2
            4'd3: instr = 16'h9A40;  // JEQ r1, r0, 5  (r0 is always 0)
            4'd4: instr = 16'hF002;  // JMP 2
            4'd5: instr = 16'hF005;  // JMP 5 (stop here forever)
            default: instr = 16'h0000;
        endcase
    end
endmodule
