`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/09/2025 11:48:28 PM
// Design Name: 
// Module Name: comBCDadd_digit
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


module combBCDadd_digit (
	input [3:0] A, B,
	input cin,
	output cout,
	output [3:0] F );

	// Your code goes here
	wire [4:0] sum_binary;
	assign sum_binary = A+B+cin;

	wire correction;
	assign correction = (sum_binary>9);

	wire [4:0] bcd_corrected;
	assign bcd_corrected = sum_binary+(correction?5'b00110:5'b00000);

    assign cout = bcd_corrected[4];
	assign F = bcd_corrected[3:0];
	
	
endmodule
