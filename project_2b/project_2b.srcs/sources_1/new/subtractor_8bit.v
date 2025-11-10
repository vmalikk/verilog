`timescale 1ns / 1ps

module subtractor_8bit(
    input [7:0] A,
    input [7:0] B,
    output [7:0] S
);

    wire [7:0] xorB;
    
    xor(xorB[0], B[0], 1'b1);
    xor(xorB[1], B[1], 1'b1);
    xor(xorB[2], B[2], 1'b1);
    xor(xorB[3], B[3], 1'b1);
    xor(xorB[4], B[4], 1'b1);
    xor(xorB[5], B[5], 1'b1);
    xor(xorB[6], B[6], 1'b1);
    xor(xorB[7], B[7], 1'b1);      // calculate not B
    
    wire fa1C, fa2C, fa3C, fa4C, fa5C, fa6C, fa7C, fa8C;      // carry out holder wires
    
    fa fa1(.A(A[0]), .B(xorB[0]), .Cin(1'b1), .S(S[0]), .Cout(fa1C));      // not B + 1  = 2s Complement
    fa fa2(.A(A[1]), .B(xorB[1]), .Cin(fa1C), .S(S[1]), .Cout(fa2C));
    fa fa3(.A(A[2]), .B(xorB[2]), .Cin(fa2C), .S(S[2]), .Cout(fa3C));
    fa fa4(.A(A[3]), .B(xorB[3]), .Cin(fa3C), .S(S[3]), .Cout(fa4C));
    fa fa5(.A(A[4]), .B(xorB[4]), .Cin(fa4C), .S(S[4]), .Cout(fa5C));
    fa fa6(.A(A[5]), .B(xorB[5]), .Cin(fa5C), .S(S[5]), .Cout(fa6C));
    fa fa7(.A(A[6]), .B(xorB[6]), .Cin(fa6C), .S(S[6]), .Cout(fa7C));
    fa fa8(.A(A[7]), .B(xorB[7]), .Cin(fa7C), .S(S[7]), .Cout(fa8C));      // carry out gets discarded

endmodule