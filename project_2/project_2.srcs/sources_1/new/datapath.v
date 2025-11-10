`timescale 1ns / 1ps

//=======================================================================//
// DATAPATH MODULE
// Handles all combinational logic for input multiplexing, 
// storage, and computation
//=======================================================================//

module datapath(
    input [7:0] d_in,
    input [1:0] op,
    input capture,
    input [7:0] A_stored, B_stored, C_stored, D_stored,
    output [8:0] result
);
    
    // INPUT MULTIPLEXING - Select which operand to capture
    wire [7:0] A_next = (op == 2'b00 && capture) ? d_in : A_stored;
    wire [7:0] B_next = (op == 2'b01 && capture) ? d_in : B_stored;
    wire [7:0] C_next = (op == 2'b10 && capture) ? d_in : C_stored;
    wire [7:0] D_next = (op == 2'b11 && capture) ? d_in : D_stored;
    
    // INTERMEDIATE COMPUTATIONS
    wire [8:0] adder1, adder2;
    
    // A + B (9-bit result)
    adder8bit add1(.A(A_stored), .B(B_stored), .S(adder1));
    
    // C + D (9-bit result)
    adder8bit add2(.A(C_stored), .B(D_stored), .S(adder2));
    
    // (A + B) - (C + D) (9-bit result)
    subtractor9bit sub1(.A(adder1), .B(adder2), .D(result));
    
endmodule

//=======================================================================//
// AI was used to help modify comments