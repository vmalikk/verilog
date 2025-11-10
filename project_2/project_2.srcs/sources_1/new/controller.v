`timescale 1ns / 1ps

//=======================================================================//
// CONTROLLER MODULE
// Handles all sequential logic for input storage (DFFs),
// counting captured inputs, and generating valid signal
//=======================================================================//

module controller(
    input reset_n,
    input clock,
    input [7:0] d_in,
    input [1:0] op,
    input capture,
    output reg [7:0] A,
    output reg [7:0] B,
    output reg [7:0] C,
    output reg [7:0] D,
    output valid
);
    
    // STATE: Stores captured operands
    wire [7:0] A_next, B_next, C_next, D_next;
    
    // INPUT MULTIPLEXING
    assign A_next = (op == 2'b00 && capture) ? d_in : A;
    assign B_next = (op == 2'b01 && capture) ? d_in : B;
    assign C_next = (op == 2'b10 && capture) ? d_in : C;
    assign D_next = (op == 2'b11 && capture) ? d_in : D;
    
    // DFFs for storing operands
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n) begin
            A <= 8'b0;
            B <= 8'b0;
            C <= 8'b0;
            D <= 8'b0;
        end else begin
            A <= A_next;
            B <= B_next;
            C <= C_next;
            D <= D_next;
        end
    end
    
    // CONTROL
    reg [2:0] count;
    wire [2:0] count_next;
    
    // ENCODER
    wire [1:0] encoder_output;
    assign encoder_output = (capture == 1'b1) ? 2'b01 : 
                            (valid == 1'b1)   ? 2'b00 : 
                            (reset_n == 0)    ? 2'b10 : 2'b11;
    
    // DECREMENTER
    wire [2:0] count_decremented;
    subtractor_3bit sub_count(.A(count), .B(3'b001), .S(count_decremented));
    
    // MULTIPLEXER
    assign count_next = (encoder_output == 2'b11) ? count :           // keep same
                        (encoder_output == 2'b10) ? 3'b100 :          // reset to 4
                        (encoder_output == 2'b01) ? count_decremented : // decrement
                        3'b0;                                           // all inputs captured
    
    // DFF for count
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n) begin
            count <= 3'b100;  // Expecting 4 inputs
        end else begin
            count <= count_next;
        end
    end
    
    // VALID SIGNAL: 
    assign valid = (count == 3'b0);
    
endmodule

//=======================================================================//

// AI was used to help modify comments