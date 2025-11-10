`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/09/2025 11:54:16 PM
// Design Name: 
// Module Name: comBCDadd_digit_tb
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


module combBCDadd_digit_tb;

  reg [3:0] A, B;
  reg cin;

  wire cout;
  wire [3:0] F;

  reg [3:0] i, j;

  combBCDadd_digit DUT (
    A, B, cin, cout, F
  );

  initial begin
    $monitor( "%1d + %1d + %1b = %1b%1d", A, B, cin, cout, F );

    {cin, A, B} = 9'h0_00;
    for( i=0; i<10; i=i+1 ) // A
      for( j=0; j<10; j=j+1 ) // B
        #10 {cin, A, B} = { 1'b0, i, j };

    #10 {cin, A, B} = 9'h1_00;
    for( i=0; i<10; i=i+1 ) // A
      for( j=0; j<10; j=j+1 ) // B
        #10 {cin, A, B} = { 1'b1, i, j };

    #10 $stop;
  end

endmodule
