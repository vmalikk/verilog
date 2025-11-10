`timescale 1ns / 1ps

// Full Adder module - used by both adders and subtractors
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
