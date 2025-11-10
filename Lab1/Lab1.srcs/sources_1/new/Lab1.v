`timescale 1ns / 1ps

// Full adder module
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


// 4-Bit RCA
module rca_4bit(

    output [3:0] sum,           // Define Outputs
    
    output CarryOut,
    
    input [3:0] A, B            // Define Inputs
    
);

    wire j1, j2, j3;
    
    full_adder fa0 (sum[0], j1, A[0], B[0], 1'b0);
    
    full_adder fa1 (sum[1], j2, A[1], B[1], j1);
    
    full_adder fa2 (sum[2], j3, A[2], B[2], j2);
    
    full_adder fa3 (sum[3], CarryOut, A[3], B[3], j3);
    
endmodule


// Testbench for 4-bit RCA

module rca_4bit_tb;

    reg  [3:0] A, B;
    
    wire [3:0] sum;
    
    wire       CarryOut;

    rca_4bit dut(sum, CarryOut, A, B);

    initial begin
        // Case 1
        A = 4'b1010; B = 4'b0110;  // mixed carries
        
        #10 $display("t=%0t | sum=%b (%0d)  CarryOut=%b  ||  A=%b (%0d)  B=%b (%0d)",
        
                     $time, sum, sum, CarryOut, A, A, B, B);

        // Case 2
        A = 4'b1111; B = 4'b0001;  // long carry chain
        
        #10 $display("t=%0t | sum=%b (%0d)  CarryOut=%b  ||  A=%b (%0d)  B=%b (%0d)",
        
                     $time, sum, sum, CarryOut, A, A, B, B);

        // Case 3
        A = 4'b1000; B = 4'b1000;  // MSB add
        
        #10 $display("t=%0t | sum=%b (%0d)  CarryOut=%b  ||  A=%b (%0d)  B=%b (%0d)",
        
                     $time, sum, sum, CarryOut, A, A, B, B);

        // Case 4
        A = 4'b0000; B = 4'b0000;  // baseline zeros
        
        #10 $display("t=%0t | sum=%b (%0d)  CarryOut=%b  ||  A=%b (%0d)  B=%b (%0d)",
        
                     $time, sum, sum, CarryOut, A, A, B, B);

        // Case 5
        A = 4'b0111; B = 4'b0001;  // carry into bit 3 only
        
        #10 $display("t=%0t | sum=%b (%0d)  CarryOut=%b  ||  A=%b (%0d)  B=%b (%0d)",
        
                     $time, sum, sum, CarryOut, A, A, B, B);

        // Case 6
        A = 4'b1111; B = 4'b1111;  // max + max
        
        #10 $display("t=%0t | sum=%b (%0d)  CarryOut=%b  ||  A=%b (%0d)  B=%b (%0d)",
        
                     $time, sum, sum, CarryOut, A, A, B, B);

        $finish;
    end
endmodule