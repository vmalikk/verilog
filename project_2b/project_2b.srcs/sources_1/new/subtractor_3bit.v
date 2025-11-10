`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2025 04:27:35 PM
// Design Name: 
// Module Name: subtractor_3bit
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


module subtractor_3bit(
    input [2:0] A,
    input [2:0] B,
    output [2:0] S
);
    
    wire [2:0] xorB;
    
    xor(xorB[0], B[0], 1'b1);
    xor(xorB[1], B[1], 1'b1);
    xor(xorB[2], B[2], 1'b1);      // calculate not B
    
    wire fa1C, fa2C, fa3C;     // carry out holder wires
    
    fa fa1(.A(A[0]), .B(xorB[0]), .Cin(1'b1), .S(S[0]), .Cout(fa1C));          // not B + 1 = 2s complement
    fa fa2(.A(A[1]), .B(xorB[1]), .Cin(fa1C), .S(S[1]), .Cout(fa2C));
    fa fa3(.A(A[2]), .B(xorB[2]), .Cin(fa2C), .S(S[2]), .Cout(fa3C));       // discard carry out
    
endmodule