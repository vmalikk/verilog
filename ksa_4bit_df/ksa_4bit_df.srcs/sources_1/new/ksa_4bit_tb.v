`timescale 1ns / 1ps

module rca4_tb;

    reg  [3:0] X, Y;
    wire [3:0] Z;
    wire       C_out;

    // DUT (positional order: sum, CarryOut, A, B)
    rca_4bit uut(Z, C_out, X, Y);

    initial begin
        // Case 1 - Identity w/ zero operand.
        // Why: Verifies baseline correctness and no spurious carry when adding 0.
        X = 4'b0000; Y = 4'b1011;  // 0 + 11 = 11
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 2 - LSB carry generation only.
        // Why: Ensures basic carry create/consume from bit0 into bit1.
        X = 4'b0001; Y = 4'b0001;  // 1 + 1 = 2
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 3 - Two-bit propagate chain (ripple through bits 1→2).
        // Why: Validates multi-stage ripple behavior of a ripple-carry adder.
        X = 4'b0011; Y = 4'b0001;  // 3 + 1 = 4 (carry ripples through two bits)
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 4 - No-carry mixed bits.
        // Why: Confirms sum is correct when no carries should be generated or propagated.
        X = 4'b0100; Y = 4'b0010;  // 4 + 2 = 6
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 5 - Alternating patterns to all ones without overflow.
        // Why: Stresses independent bits; ensures no unexpected carry out.
        X = 4'b1010; Y = 4'b0101;  // 10 + 5 = 15
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 6 - Mid-chain generate+propagate producing upper carry.
        // Why: Tests create at bit1 and propagate through bit2 into bit3.
        X = 4'b0110; Y = 4'b0010;  // 6 + 2 = 8
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 7 - MSB overflow w/o intermediate complexity.
        // Why: Validates final carry out when MSB+MSB causes overflow.
        X = 4'b1000; Y = 4'b1000;  // 8 + 8 = 16 -> Cout=1, Z=0000
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        // Case 8 - Mixed high values causing overflow with non-zero sum.
        // Why: Checks combined generate/propagate across several bits + Cout=1.
        X = 4'b1110; Y = 4'b0101;  // 14 + 5 = 19 -> Cout=1, Z=0011
        #10 $display("t=%0t | X=%b(%0d) Y=%b(%0d) -> Z=%b(%0d) C_out=%b",
                     $time, X, X, Y, Y, Z, Z, C_out);

        $finish;
    end
endmodule
