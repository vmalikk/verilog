`timescale 1ns / 1ps

//=======================================================================//

module fullAdder(
    input A, B, Cin,
    output S, Cout
    );

    // DATAFLOW FULL ADDER LOGIC
    assign S = A ^ B ^ Cin;
    assign Cout = ((A ^ B) & Cin) | (A & B);

endmodule

//=======================================================================//

module adder8bit(
    input [7:0] A, B,
    output [8:0] S
    );
    
    // STRUCTURAL ADDER LOGIC - RIPPLE CARRY
    wire [7:0] c;
    
    // 8-BIT RIPPLE CARRY ADDER
    fullAdder fa0(.A(A[0]), .B(B[0]), .Cin(1'b0), .S(S[0]), .Cout(c[0]));
    fullAdder fa1(.A(A[1]), .B(B[1]), .Cin(c[0]), .S(S[1]), .Cout(c[1]));
    fullAdder fa2(.A(A[2]), .B(B[2]), .Cin(c[1]), .S(S[2]), .Cout(c[2]));
    fullAdder fa3(.A(A[3]), .B(B[3]), .Cin(c[2]), .S(S[3]), .Cout(c[3]));
    fullAdder fa4(.A(A[4]), .B(B[4]), .Cin(c[3]), .S(S[4]), .Cout(c[4]));
    fullAdder fa5(.A(A[5]), .B(B[5]), .Cin(c[4]), .S(S[5]), .Cout(c[5]));
    fullAdder fa6(.A(A[6]), .B(B[6]), .Cin(c[5]), .S(S[6]), .Cout(c[6]));
    fullAdder fa7(.A(A[7]), .B(B[7]), .Cin(c[6]), .S(S[7]), .Cout(S[8]));
    
endmodule

//=======================================================================//

// AI was used to help modify comments