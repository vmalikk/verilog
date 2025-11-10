`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2025 12:05:00 AM
// Design Name: 
// Module Name: adder_8bit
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

module fa(
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);  
    // dataflow output logic
    assign S = A ^ B ^ Cin;
    assign Cout = (A & B) | (Cin & (A ^ B));
endmodule


module adder_8bit(
    input [7:0] A,
    input [7:0] B,
    output [8:0] S
);
    wire fa1C, fa2C, fa3C, fa4C, fa5C, fa6C, fa7C;      // carry out holder wires
    
    fa fa1(.A(A[0]), .B(B[0]), .Cin(1'b0), .S(S[0]), .Cout(fa1C));
    fa fa2(.A(A[1]), .B(B[1]), .Cin(fa1C), .S(S[1]), .Cout(fa2C));
    fa fa3(.A(A[2]), .B(B[2]), .Cin(fa2C), .S(S[2]), .Cout(fa3C));
    fa fa4(.A(A[3]), .B(B[3]), .Cin(fa3C), .S(S[3]), .Cout(fa4C));
    fa fa5(.A(A[4]), .B(B[4]), .Cin(fa4C), .S(S[4]), .Cout(fa5C));
    fa fa6(.A(A[5]), .B(B[5]), .Cin(fa5C), .S(S[5]), .Cout(fa6C));
    fa fa7(.A(A[6]), .B(B[6]), .Cin(fa6C), .S(S[6]), .Cout(fa7C));
    fa fa8(.A(A[7]), .B(B[7]), .Cin(fa7C), .S(S[7]), .Cout(S[8]));      // carry out gets assigned to last MSB
endmodule
