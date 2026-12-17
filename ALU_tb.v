module TB;

reg [15:0] A, B;
reg [2:0] Op;
wire [15:0] alu_out;

alu a1(A,B,Op, alu_out);

initial
begin
    Op=3'b000; A=16'd25; B=16'd10;
    #10;

    Op=3'b001; A=16'd25; B=16'd10;
    #10;
    Op=3'b010; A=16'd25; B=16'd10;
    #10;
    Op=3'b011; A=16'd25; B=16'd10;
    #10;
    Op=3'b100; A=16'd25; B=16'd10;
    #10;
    Op=3'b101; A=16'd25; B=16'd10;
    #10;
    Op=3'b110; A=16'd25; B=16'd10;
    #10;
    Op=3'b111; A=16'd25; B=16'd10;
    #10;

    end

endmodule
