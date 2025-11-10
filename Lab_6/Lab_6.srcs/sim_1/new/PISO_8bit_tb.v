`timescale 1ns / 1ps

module PISO_8bit_tb;

    reg  [7:0] parallel_in;
    reg        clk, rst, shift, load;
    wire       serial_out;

    PISO_8bit dut (parallel_in, clk, rst, shift, load, serial_out);

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task do_reset;
    begin
        rst = 1'b1; load = 1'b0; shift = 1'b0;
        @(posedge clk);
        rst = 1'b0;
        @(posedge clk);
    end
    endtask

    task do_load;
        input [7:0] val;
    begin
        parallel_in = val;
        load = 1'b1; shift = 1'b0;
        @(posedge clk);   // load happens here
        load = 1'b0;
        @(posedge clk);   // idle one cycle after load
    end
    endtask

    // Shift for N cycles (active-high), then deassert
    task do_shift_cycles;
        input integer n;
        integer k;
    begin
        load = 1'b0; shift = 1'b1;
        for (k = 0; k < n; k = k + 1) @(posedge clk);
        shift = 1'b0;
        @(posedge clk); // idle one cycle after shift burst
    end
    endtask

    // ---- Test sequence ----
    initial begin
        // defaults
        parallel_in = 8'h00;
        rst = 1'b0; load = 1'b0; shift = 1'b0;

        // bring everything up cleanly
        @(posedge clk); // settle initial
        do_reset;

        // Vector 1: 8'b10110110
        do_load(8'b10110110);
        do_shift_cycles(8);

        // small idle gap
        @(posedge clk); @(posedge clk);

        // Vector 2: 8'b01101101
        do_load(8'b01101101);

        // a slightly longer idle gap (like your original)
        @(posedge clk); @(posedge clk); @(posedge clk); @(posedge clk);

        do_shift_cycles(8);

        // done
        @(posedge clk);
        $stop;
    end

endmodule
