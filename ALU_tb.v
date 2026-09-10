
module TB;

reg [3:0] A, B;
reg [2:0] Op;
wire [3:0] alu_out;

alu a1(A, B, Op, alu_out);

initial
begin

    // Operation 000 - Zero
    Op = 3'b000;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 001 - Addition
    Op = 3'b001;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 010 - Subtraction
    Op = 3'b010;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 011 - AND
    Op = 3'b011;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 100 - OR
    Op = 3'b100;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 101 - NOT A
    Op = 3'b101;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 110 - NOT B
    Op = 3'b110;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    // Operation 111 - Zero
    Op = 3'b111;
    A  = 4'b0011;
    B  = 4'b0001;
    #10;

    $finish;

end

endmodule
