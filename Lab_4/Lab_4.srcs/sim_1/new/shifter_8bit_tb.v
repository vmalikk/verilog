`timescale 1ns/1ps

// ------------------------------------------------------

module shifter_8bit_tb;

    reg        clock;
    reg  [7:0] d_in;
    reg  [2:0] op;
    reg        capture;   // active-low
    wire [7:0] d_out;

    // DUT
    shifter_8bit dut (
        .clock   (clock),
        .d_in    (d_in),
        .op      (op),
        .capture (capture),
        .d_out   (d_out)
    );

    // Clean 10 ns clock
    initial clock = 1'b0;
    always #5 clock = ~clock;

    initial begin
        // Initialize to avoid X on first sample
        capture = 1'b0;   // load enabled
        d_in    = 8'h00;
        op      = 3'b000;

        // VCD: dump ONLY essential signals for tidy waveforms
        $dumpfile("shifter_8bit_tb.vcd");
        $dumpvars(0, clock, capture, d_in, op, d_out);

        // --------------------------------------------------
        // each operation once (matches report)
        // --------------------------------------------------
        @(posedge clock); d_in = 8'h80; op = 3'b000; // <<1  -> 00
        @(posedge clock); d_in = 8'h81; op = 3'b001; // <<2  -> 04
        @(posedge clock); d_in = 8'h01; op = 3'b010; // >>1  -> 00
        @(posedge clock); d_in = 8'h03; op = 3'b011; // >>2  -> 00
        @(posedge clock); d_in = 8'h80; op = 3'b100; // ROL1 -> 01
        @(posedge clock); d_in = 8'h01; op = 3'b101; // ROR1 -> 80
        @(posedge clock); d_in = 8'hFF; op = 3'b110; // HOLD (keep previous)
        @(posedge clock); d_in = 8'h85; op = 3'b111; // ZERO -> 00

        // --------------------------------------------------
        // Robustness checks 
        // --------------------------------------------------

        // Alternating patterns
        @(posedge clock); d_in = 8'hAA; op = 3'b000; // <<1  -> 54
        @(posedge clock); d_in = 8'hAA; op = 3'b100; // ROL1 -> 55
        @(posedge clock); d_in = 8'h55; op = 3'b010; // >>1  -> 2A
        @(posedge clock); d_in = 8'h55; op = 3'b101; // ROR1 -> AA

        // Rotate vs shift contrast 
        @(posedge clock); d_in = 8'h81; op = 3'b000; // <<1 -> 02
        @(posedge clock); d_in = 8'h81; op = 3'b100; // ROL1-> 03

        // Double-overflow 
        @(posedge clock); d_in = 8'hC0; op = 3'b001; // <<2 -> 00
        @(posedge clock); d_in = 8'h03; op = 3'b011; // >>2 -> 00

        // HOLD while input changes
        @(posedge clock); d_in = 8'hA5; op = 3'b100; // ROL1 -> 4B
        @(posedge clock);              op = 3'b110;  // HOLD
        @(posedge clock); d_in = 8'h00;             // stays 4B
        @(posedge clock); d_in = 8'hFF;             // stays 4B
        @(posedge clock); d_in = 8'h12;             // stays 4B

        // capture = 1 freeze check (active-low capture)
        @(posedge clock); capture = 1'b1;           // freeze
        @(posedge clock); d_in = 8'h00; op = 3'b000; // no change
        @(posedge clock); d_in = 8'hFF; op = 3'b001; // no change
        @(posedge clock); d_in = 8'hAA; op = 3'b101; // no change
        @(posedge clock); capture = 1'b0;            // unfreeze

        // Back-to-back with feedback 
        @(posedge clock); d_in = 8'hA5; op = 3'b100; // ROL1 -> 4B
        @(posedge clock); d_in = d_out; op = 3'b101; // ROR1 -> A5

        // All-ones / all-zeros 
        @(posedge clock); d_in = 8'hFF; op = 3'b010; // >>1 -> 7F
        @(posedge clock); d_in = 8'h00; op = 3'b100; // ROL1 -> 00

        //  change off-edge, update at next posedge
        @(negedge clock); d_in = 8'h18; op = 3'b000;
        @(posedge clock);

        @(posedge clock);
        $finish;
    end

endmodule


