`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/03/2025 11:11:47 PM
// Design Name: 
// Module Name: project_2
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


module Project2 (
    input reset_n,
    input clock,
    input [7:0] d_in,
    input [1:0] op,
    input capture,
    output [8:0] result,
    output valid
);
    
    
    // ------------------ result ------------------ 
    reg [7:0] A, B, C, D;   // hold inputs
    reg [2:0] count;        // used for counting how many times an input has been made
    
    
    // 1:4 Demux
    wire [7:0] demux_out[3:0];
    
    assign demux_out[0] = (op == 2'b00 && capture) ? d_in : A;      // if capture is high, set the output to collect input otherwise keep what was already there
    assign demux_out[1] = (op == 2'b01 && capture) ? d_in : B;
    assign demux_out[2] = (op == 2'b10 && capture) ? d_in : C;
    assign demux_out[3] = (op == 2'b11 && capture) ? d_in : D;
    
    
    // DFF for A, B, C, D
    always @(posedge clock or negedge reset_n) begin    
        if (!reset_n) begin      // reset A B C and D to 0 if reset is going down to 0 from 1
            A <= 8'b0;
            B <= 8'b0;
            C <= 8'b0;
            D <= 8'b0;
        end else if (capture) begin
            // A <= demux_out[0];
            // B <= demux_out[1];
            // C <= demux_out[2];
            // D <= demux_out[3];
        end
        
    end
    
    // Computations
    wire [8:0] adder1, adder2;
    wire [8:0] difference;
    
    adder_8bit add1(.A(A), .B(B), .S(adder1));     // computes A+B and stores in adder1
    adder_8bit add2(.A(C), .B(D), .S(adder2));     // computes C+D and stores in adder2
    
    subtractor_9bit sub1(.A(adder1), .B(adder2), .S(difference));    // computes (A+B)-(C+D) and stores in difference
    
    assign result = difference;
    
    
    
    // ------------------ valid ------------------ 
    
    // Decrement for count
    wire [2:0] subtracted_count;
    subtractor_3bit sub3(.A(count), .B(3'b001), .S(subtracted_count));
    
    
    // DFF for count
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n) begin
            count <= 3'b100;  // Reset to 4
        end else if (capture) begin
            count <= subtracted_count;  // Decrement when capture is high
        end
    end
    
    
    assign valid = ~(|count);  // valid when count equals zero

endmodule
