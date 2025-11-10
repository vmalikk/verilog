`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2025 05:27:41 PM
// Design Name: 
// Module Name: p1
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


module full_adder(
    output sum, CarryOut,       // Define outputs
    
    input  A, B, CarryIn        // Define inputs
);
    wire w1, w2, w3;            // Internal Wires
    
    xor(w1, A, B);              // First XOR gate
    
    xor(sum, w1, CarryIn);      // Second XOR output sum
    
    and(w2, A, B);              // First AND gate
    
    and(w3, w1, CarryIn);       // Second AND gate
    
    or(CarryOut, w2, w3);       // OR gate for CarryOut
    
endmodule


module half_adder(
    output sum, CarryOut,
    input A,B
  
);

    xor(sum, A, B);
    and (CarryOut, A,B);
    
endmodule


module wallace_8x8(
    input[7:0] a,b,
    output[15:0] prod);

    wire p[7:0][7:0];
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_i
            for (j = 0; j < 8; j = j + 1) begin : gen_j
                and and_gates ((p[i][j]), (a[i]), (b[j]));
            end
        end
    endgenerate
    
    wire 
        fa0s,fa1s,fa2s,fa3s,fa4s,fa5s,fa6s,fa7s,fa8s,fa9s,fa10s,
        fa11s,fa12s,fa13s,fa14s,fa15s,fa16s,fa17s,fa18s,fa19s,fa20s,
        fa21s,fa22s,fa23s,fa24s,fa25s,fa26s,fa27s,fa28s,fa29s,fa30s,
        fa31s,fa32s,fa33s,fa34s,fa35s,fa36s,fa37s,fa38s,fa39s,fa40s,
        fa41s,fa42s,fa43s,fa44s,fa45s,fa46s,fa47s,

        fa0c,fa1c,fa2c,fa3c,fa4c,fa5c,fa6c,fa7c,fa8c,fa9c,fa10c,
        fa11c,fa12c,fa13c,fa14c,fa15c,fa16c,fa17c,fa18c,fa19c,fa20c,
        fa21c,fa22c,fa23c,fa24c,fa25c,fa26c,fa27c,fa28c,fa29c,fa30c,
        fa31c,fa32c,fa33c,fa34c,fa35c,fa36c,fa37c,fa38c,fa39c,fa40c,
        fa41c,fa42c,fa43c,fa44c,fa45c,fa46c,fa47c,

        ha0s,ha1s,ha2s,ha3s,ha4s,ha5s,ha6s,ha7s,ha8s,ha9s,ha10s,ha11s,ha12s,
        ha13s,ha14s,ha15s,ha16s,
        
        ha0c,ha1c,ha2c,ha3c,ha4c,ha5c,ha6c,ha7c,ha8c,ha9c,ha10c,ha11c,ha12c,
        ha13c,ha14c,ha15c,ha16c;


            half_adder ha0 (ha0s, ha0c, p[1][0], p[0][1]);
            
            full_adder fa0 (fa0s, fa0c, p[2][0], p[1][1], p[0][2]);
            full_adder fa1 (fa1s, fa1c, p[3][0], p[2][1], p[1][2]);
            full_adder fa2 (fa2s, fa2c, p[4][0], p[3][1], p[2][2]);
            full_adder fa3 (fa3s, fa3c, p[5][0], p[4][1], p[3][2]);
            full_adder fa4 (fa4s, fa4c, p[6][0], p[5][1], p[4][2]);
            full_adder fa5 (fa5s, fa5c, p[7][0], p[6][1], p[5][2]);
            
            half_adder ha2 (ha2s, ha2c, p[7][1], p[6][2]);
            half_adder ha1 (ha1s, ha1c, p[1][3], p[0][4]);
            
            full_adder fa6  (fa6s,  fa6c,  p[2][3], p[1][4], p[0][5]);
            full_adder fa7  (fa7s,  fa7c,  p[3][3], p[2][4], p[1][5]);
            full_adder fa8  (fa8s,  fa8c,  p[4][3], p[3][4], p[2][5]);
            full_adder fa9  (fa9s,  fa9c,  p[5][3], p[4][4], p[3][5]);
            full_adder fa10 (fa10s, fa10c, p[6][3], p[5][4], p[4][5]);
            full_adder fa11 (fa11s, fa11c, p[7][3], p[6][4], p[5][5]);
            
            half_adder ha3 (ha3s, ha3c, p[7][4], p[6][5]);
            
            
    //----------------------------------------------------------
    
            half_adder ha4  (ha4s, ha4c, ha0c,fa0s);
            full_adder fa12  (fa12s,  fa12c,  fa1s, fa0c, p[0][3]);
            full_adder fa13  (fa13s,  fa13c,  fa1c, ha1s, fa2s);
            full_adder fa14  (fa14s,  fa14c,  ha1c, fa2c, fa3s);
            full_adder fa15  (fa15s,  fa15c,  fa3c, p[0][6],fa6c);
            full_adder fa16  (fa16s,  fa16c,  p[0][7], p[1][6], fa4c);
            full_adder fa17  (fa17s,  fa17c,  p[2][6], fa5c, p[1][7]);
            full_adder fa18 (fa18s, fa18c, p[3][6], p[7][2], p[2][7]);
            
            half_adder ha5 (ha5s, ha5c, fa7s, fa4s);
            
            full_adder fa19  (fa19s,  fa19c,  fa5s, fa7c, fa8s);
            full_adder fa20  (fa20s,  fa20c,  fa8c, fa9s, ha2s);
            full_adder fa21  (fa21s,  fa21c,  fa10s, fa9c, ha2c);
            full_adder fa22  (fa22s,  fa22c,  p[3][7], fa11s, fa10c);
            full_adder fa23  (fa23s,  fa23c,  p[4][7], fa11c, ha3s);
            full_adder fa24  (fa24s,  fa24c,  p[5][7], p[6][6], ha3c);
            
            half_adder ha6 (ha6s, ha6c, p[7][6], p[6][7]); 

       
//--------------------------------------------------------------------------
            half_adder ha7 (ha7s, ha7c,ha4c, fa12s);
            half_adder ha8 (ha8s, ha8c,fa12c, fa13s);
            
            full_adder fa25  (fa25s,  fa25c,  fa13c, fa14s, fa6s);
            full_adder fa26  (fa26s,  fa26c,  fa15s, fa14c, ha5s);
            full_adder fa27  (fa27s,  fa27c,  fa15c, ha5c, fa16s);
            full_adder fa28  (fa28s,  fa28c,  fa16c, fa19c, fa17s);
            full_adder fa29  (fa29s,  fa29c,  fa17c, fa20c, fa18s);
            full_adder fa30  (fa30s,  fa30c,  fa18c, fa21c, fa22s);

            half_adder ha9 (ha9s, ha9c,p[5][6], fa23s);
            half_adder ha10 (ha10s, ha10c,fa23c, fa24s);
            
            
//-----------------------------------------------------------------------------

            half_adder ha11 (ha11s, ha11c,ha7c, ha8s);
            half_adder ha12 (ha12s, ha12c,ha8c, fa25s);
            half_adder ha13 (ha13s, ha13c,fa25c, fa26s);
            
            full_adder fa31  (fa31s,  fa31c,  fa26c, fa27s, fa19s);
            full_adder fa32  (fa32s,  fa32c,  fa27c, fa28s, fa20s);
            full_adder fa33  (fa33s,  fa33c,  fa28c, fa29s, fa21s);
            full_adder fa34  (fa34s,  fa34c,  fa29c, fa30s, p[4][6]);
            full_adder fa35  (fa35s,  fa35c,  fa30c, ha9s, fa22c);
            full_adder fa36  (fa36s,  fa36c,  ha9c, ha10s, p[7][5]);
            full_adder fa37  (fa37s,  fa37c,  ha10c, ha6s, fa24c);
            
            half_adder ha14 (ha14s, ha14c, ha6c, p[7][7]);
            
            
            
            
//--------------------------------------------------------------------------------

            half_adder ha15 (ha15s, ha15c,ha11c, ha12s);
            
            full_adder fa38  (fa38s,  fa38c,  ha15c, ha12c, ha13s);
            full_adder fa39  (fa39s,  fa39c,  fa38c, ha13c, fa31s);
            full_adder fa40  (fa40s,  fa40c,  fa39c, fa31c, fa32s);
            full_adder fa41  (fa41s,  fa41c,  fa40c, fa32c,fa33s);
            full_adder fa42  (fa42s,  fa42c,  fa41c, fa33c, fa34s);
            full_adder fa43  (fa43s,  fa43c,  fa42c, fa34c, fa35s);
            full_adder fa44  (fa44s,  fa44c,  fa43c, fa35c, fa36s);
            full_adder fa45  (fa45s,  fa45c,  fa44c, fa36c, fa37s);
            full_adder fa46  (fa46s,  fa46c,  fa45c, fa37c, ha14s);

            half_adder ha16 (ha16s, ha16c,fa46c, ha14c);

            
// Final product bit mapping (LSB → MSB) using buffers
buf (prod[0],  p[0][0]);   // LSB
buf (prod[1],  ha0s);
buf (prod[2],  ha4s);
buf (prod[3],  ha7s);
buf (prod[4],  ha11s);
buf (prod[5],  ha15s);
buf (prod[6],  fa38s);
buf (prod[7],  fa39s);
buf (prod[8],  fa40s);
buf (prod[9],  fa41s);
buf (prod[10], fa42s);
buf (prod[11], fa43s);
buf (prod[12], fa44s);
buf (prod[13], fa45s);
buf (prod[14], fa46s);
buf (prod[15], ha16s);     // MSB


    
 endmodule
 
 
module wallace_multiplier_tb;
    reg [7:0] a, b;
    wire [15:0] P;
    wallace_8x8 dut(a, b, P);
    
    initial
    begin
        // 1) Baseline all zero case
        a = 8'b00000000; b = 8'b00000000;   // 0 * 0
        #10 $display("A=%b B=%b -> P=%b (dec=%0d)", a, b, P, P);

        // 2) Maximum * Maximum
        a = 8'b11111111; b = 8'b11111111;   // 255 * 255 = 65025
        #10 $display("A=%b B=%b -> P=%b (dec=%0d)", a, b, P, P);

        // 3) Power-of-two operands
        a = 8'b10000000; b = 8'b10000000;   // 128 * 128 = 16384
        #10 $display("A=%b B=%b -> P=%b (dec=%0d)", a, b, P, P);

        // 4) Alternating bits × Alternating bits
        a = 8'b10101010; b = 8'b01010101;   // 170 * 85 = 14450
        #10 $display("A=%b B=%b -> P=%b (dec=%0d)", a, b, P, P);

        // 5) High value × small value
        a = 8'b11111110; b = 8'b00000011;   // 254 * 3 = 762
        #10 $display("A=%b B=%b -> P=%b (dec=%0d)", a, b, P, P);

        // 6) Mid-range random × Mid-range random
        a = 8'b10011011; b = 8'b01100101;   // 155 * 101 = 15655
        #10 $display("A=%b B=%b -> P=%b (dec=%0d)", a, b, P, P);

        $finish;
    end
endmodule

