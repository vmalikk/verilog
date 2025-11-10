`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 08:34:53 PM
// Design Name: 
// Module Name: ksa_4bit_df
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



// 4-bit Kogge-Stone style (same logic, restyled)
module ksa_4bit_df(
    input  wire [3:0] A, B,
    output wire [3:0] S,
    output wire       Cout
);

// base propagate/generate
wire [3:0] P_a, G_a;
// stage-1 (distance-1) prefix
wire [3:0] P_b, G_b;
// stage-2 (distance-2) prefix
wire [3:0] P_c, G_c;
// carry into each bit (Cw[0]..Cw[3])
wire [3:0] Cw;

// stage-0
assign P_a = A ^ B;
assign G_a = A & B;

// stage-1
assign P_b[0] = P_a[0];
assign G_b[0] = G_a[0];
assign P_b[1] = P_a[1] & P_a[0];
assign G_b[1] = (P_a[1] & G_a[0]) | G_a[1];
assign P_b[2] = P_a[2] & P_a[1];
assign G_b[2] = (P_a[2] & G_a[1]) | G_a[2];
assign P_b[3] = P_a[3] & P_a[2];
assign G_b[3] = (P_a[3] & G_a[2]) | G_a[3];

// stage-2
assign P_c[0] = P_b[0];
assign G_c[0] = G_b[0];
assign P_c[1] = P_b[1];
assign G_c[1] = G_b[1];
assign P_c[2] = P_b[2] & P_b[0];
assign G_c[2] = (P_b[2] & G_b[0]) | G_b[2];
assign P_c[3] = P_b[3] & P_b[1];
assign G_c[3] = (P_b[3] & G_b[1]) | G_b[3];

// carries (into bit i) and final carry-out
assign Cw     = { G_c[2], G_b[1], G_b[0], 1'b0 }; // {C3,C2,C1,C0}
assign Cout   = G_c[3];

// sums
assign S = P_a ^ Cw;

endmodule
