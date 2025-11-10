`timescale 1ns/1ps

module ksa_4bit_tb;
    reg  [3:0] A, B;
    wire [3:0] S;
    wire       Cout;

\    ksa_4bit_df dut(A, B, S, Cout);

    initial begin
        // 1) Zero add (pass-through)
        A = 4'b0000; B = 4'b1011;  // 0 + 11 = 11, Cout=0
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 2) LSB generate only
        A = 4'b0001; B = 4'b0001;  // 1 + 1 = 2, Cout=0
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 3) Two-bit propagation via prefix merges
        A = 4'b0011; B = 4'b0001;  // 3 + 1 = 4, Cout=0
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 4) No-carry mixed inputs
        A = 4'b0100; B = 4'b0010;  // 4 + 2 = 6, Cout=0
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 5) Alternating pattern, no overflow
        A = 4'b1010; B = 4'b0101;  // 10 + 5 = 15, Cout=0
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 6) Mid-chain generate/propagate to MSB
        A = 4'b0110; B = 4'b0010;  // 6 + 2 = 8, Cout=0
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 7) MSB overflow
        A = 4'b1000; B = 4'b1000;  // 8 + 8 = 16, Cout=1, S=0000
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        // 8) High-value overflow with nonzero sum
        A = 4'b1110; B = 4'b0101;  // 14 + 5 = 19, Cout=1, S=0011
        #10 $display("A: %b B: %b S: %b Cout: %b", A, B, S, Cout);

        $finish;
    end
endmodule
