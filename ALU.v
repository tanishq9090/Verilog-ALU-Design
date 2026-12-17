// 16-bit Arithmetic Logic Unit (ALU)
// Performs arithmetic and logical operations on two 16-bit inputs,
// selected by a 3-bit opcode.

module alu(A, B, Op, alu_out);

input  [15:0] A, B;
input  [2:0]  Op;
output reg [15:0] alu_out;

always @(*)
begin
    case (Op)
        3'b000: alu_out = 16'b0;   // Zero
        3'b001: alu_out = A + B;   // Addition
        3'b010: alu_out = A - B;   // Subtraction
        3'b011: alu_out = A & B;   // AND
        3'b100: alu_out = A | B;   // OR
        3'b101: alu_out = ~A;      // NOT A
        3'b110: alu_out = ~B;      // NOT B
        3'b111: alu_out = 16'b0;   // Zero
        default: alu_out = 16'b0;
    endcase
end

endmodule
