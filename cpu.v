// Single-cycle 8-bit CPU: pc + imem + regfile + alu + control
module cpu (
    input         clk,
    input         rst,
    output [3:0]  pc_out,
    output [15:0] instr
);
    wire [7:0] a, b, y;
    wire       zero;

    // control: decode the opcode
    wire [3:0] opcode = instr[15:12];
    wire is_ldi = (opcode == 4'h8);
    wire is_jeq = (opcode == 4'h9);
    wire is_jmp = (opcode == 4'hF);
    wire is_alu = (opcode <= 4'h4);
    wire we     = is_ldi | is_alu;

    wire       jump      = is_jmp | (is_jeq & zero);
    wire [3:0] jump_addr = is_jmp ? instr[3:0] : {1'b0, instr[11:9]};
    wire [7:0] wdata     = is_ldi ? instr[7:0] : y;

    pc u_pc (
        .clk(clk), .rst(rst), .jump(jump),
        .jump_addr(jump_addr), .pc_out(pc_out)
    );

    imem u_imem (.addr(pc_out), .instr(instr));

    regfile u_rf (
        .clk(clk), .rst(rst), .we(we),
        .waddr(instr[11:9]), .wdata(wdata),
        .raddr1(instr[8:6]), .raddr2(instr[5:3]),
        .rdata1(a), .rdata2(b)
    );

    alu u_alu (.a(a), .b(b), .op(instr[14:12]), .y(y), .zero(zero));
endmodule
