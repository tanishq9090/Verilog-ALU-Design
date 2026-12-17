// Testbench for the 16-bit ALU
// Applies every opcode with A = 25 and B = 10 and prints the result.

module TB;

reg  [15:0] A, B;
reg  [2:0]  Op;
wire [15:0] alu_out;

alu a1(A, B, Op, alu_out);

initial
begin
    $monitor("Time=%0t  A=%0d  B=%0d  Op=%b  alu_out=%0d (hex %h)",
             $time, A, B, Op, alu_out, alu_out);

    A = 16'd25;
    B = 16'd10;

    Op = 3'b000; #10;   // Zero
    Op = 3'b001; #10;   // Addition
    Op = 3'b010; #10;   // Subtraction
    Op = 3'b011; #10;   // AND
    Op = 3'b100; #10;   // OR
    Op = 3'b101; #10;   // NOT A
    Op = 3'b110; #10;   // NOT B
    Op = 3'b111; #10;   // Zero

    $finish;
end

endmodule
