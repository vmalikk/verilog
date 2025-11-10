`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2025 04:30:00 PM
// Design Name: 
// Module Name: subtractor_9bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module subtractor_9bit(
    input [8:0] A,
    input [8:0] B,
    output [8:0] S
);

    wire [8:0] xorB;
    
   
    
    wire fa1C, fa2C, fa3C, fa4C, fa5C, fa6C, fa7C, fa8C, fa9C;      // carry out holder wires
    
    fa fa1(.A(A[0]), .B(xorB[0]), .Cin(1'b1), .S(S[0]), .Cout(fa1C));      // not B + 1  = 2s Complement
    fa fa2(.A(A[1]), .B(xorB[1]), .Cin(fa1C), .S(S[1]), .Cout(fa2C));
    fa fa3(.A(A[2]), .B(xorB[2]), .Cin(fa2C), .S(S[2]), .Cout(fa3C));
    fa fa4(.A(A[3]), .B(xorB[3]), .Cin(fa3C), .S(S[3]), .Cout(fa4C));
    fa fa5(.A(A[4]), .B(xorB[4]), .Cin(fa4C), .S(S[4]), .Cout(fa5C));
    fa fa6(.A(A[5]), .B(xorB[5]), .Cin(fa5C), .S(S[5]), .Cout(fa6C));
    fa fa7(.A(A[6]), .B(xorB[6]), .Cin(fa6C), .S(S[6]), .Cout(fa7C));
    fa fa8(.A(A[7]), .B(xorB[7]), .Cin(fa7C), .S(S[7]), .Cout(fa8C));
    fa fa9(.A(A[8]), .B(xorB[8]), .Cin(fa8C), .S(S[8]), .Cout(fa9C));      // carry out gets discarded

endmodule
