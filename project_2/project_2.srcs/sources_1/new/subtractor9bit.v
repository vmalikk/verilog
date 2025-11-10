`timescale 1ns / 1ps

//=======================================================================//

module invertB(
    input  [8:0] B,
    output [8:0] Bout
    );

    assign Bout = ~B;
  
endmodule

//=======================================================================//

module subtractor9bit(
    input  [8:0] A, B,
    output [8:0] D
    );

    
    wire [8:0] notB;
    wire [8:0] b;
    
    // INVERT B
    genvar i;
    generate
        for (i = 0; i < 9; i = i + 1) begin
            assign notB[i] = ~B[i];
        end
    endgenerate
    
    // 9-BIT RIPPLE CARRY ADDER WITH INVERTED B + 1
    fullAdder fs0(.A(A[0]), .B(notB[0]), .Cin(1'b1), .S(D[0]), .Cout(b[0]));
    fullAdder fs1(.A(A[1]), .B(notB[1]), .Cin(b[0]), .S(D[1]), .Cout(b[1]));
    fullAdder fs2(.A(A[2]), .B(notB[2]), .Cin(b[1]), .S(D[2]), .Cout(b[2]));
    fullAdder fs3(.A(A[3]), .B(notB[3]), .Cin(b[2]), .S(D[3]), .Cout(b[3]));
    fullAdder fs4(.A(A[4]), .B(notB[4]), .Cin(b[3]), .S(D[4]), .Cout(b[4]));
    fullAdder fs5(.A(A[5]), .B(notB[5]), .Cin(b[4]), .S(D[5]), .Cout(b[5]));
    fullAdder fs6(.A(A[6]), .B(notB[6]), .Cin(b[5]), .S(D[6]), .Cout(b[6]));
    fullAdder fs7(.A(A[7]), .B(notB[7]), .Cin(b[6]), .S(D[7]), .Cout(b[7]));
    fullAdder fs8(.A(A[8]), .B(notB[8]), .Cin(b[7]), .S(D[8]), .Cout(b[8]));
    
endmodule

//=======================================================================//

module subtractor_3bit(
    input [2:0] A,
    input [2:0] B,
    output [2:0] S
);
    
    // STRUCTURAL SUBTRACTOR LOGIC - TWO'S COMPLEMENT
    wire [2:0] notB;
    wire [2:0] c;
    
    // INVERT B
    assign notB[0] = ~B[0];
    assign notB[1] = ~B[1];
    assign notB[2] = ~B[2];
    
    // 3-BIT RIPPLE CARRY ADDER WITH INVERTED B + 1
    fullAdder fa1(.A(A[0]), .B(notB[0]), .Cin(1'b1), .S(S[0]), .Cout(c[0]));
    fullAdder fa2(.A(A[1]), .B(notB[1]), .Cin(c[0]), .S(S[1]), .Cout(c[1]));
    fullAdder fa3(.A(A[2]), .B(notB[2]), .Cin(c[1]), .S(S[2]), .Cout(c[2]));
    
endmodule

// AI was used to help modify comments