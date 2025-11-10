`timescale 1ns/1ps
module PISO_tb;
    reg         clk = 0;
    reg         rst = 1;
    reg         load = 0;
    reg         shift = 0;
    reg  [7:0]  parallel_in = 8'h00;
    wire        serial_out;

    // 100 MHz clock
    always #5 clk = ~clk;

    // DUT: MSB-first
    PISO_8bit #(.MSB_FIRST(1), .HOLD_ON_LOAD(1)) dut (
        .parallel_in(parallel_in),
        .load(load),
        .clk(clk),
        .rst(rst),
        .shift(shift),
        .serial_out(serial_out)
    );

    // Helper: perform one load cycle (no overlap with shift)
    task do_load(input [7:0] val);
    begin
        load = 1; shift = 0; parallel_in = val;
        @(posedge clk); // register captures parallel_in here
        load = 0;
    end
    endtask

    // Helper: shift N bits and capture serial_out after each shift edge
    task shift_and_capture_msb(output [7:0] captured);
        integer i;
    begin
        shift = 1;
        for (i = 0; i < 8; i = i + 1) begin
            @(posedge clk);           // shift occurs on this edge
            captured[7-i] = serial_out; // MSB-first: first bit -> [7], last -> [0]
        end
        shift = 0;
    end
    endtask

    initial begin
        $display("Starting PISO_8bit tests...");

        // Reset
        repeat (2) @(posedge clk);
        rst = 0;

        // ---- Test Vector: 0xD5 -> expect 11010101 (MSB-first) ----
        reg [7:0] got;
        reg [7:0] exp;
        exp = 8'b11010101;

        do_load(8'hD5);               // clean load on its own clock
        shift_and_capture_msb(got);   // then shift for 8 clocks

        if (got !== exp) begin
            $display("[%0t] FAIL PISO: expected %b, got %b", $time, exp, got);
            $finish;
        end else begin
            $display("[%0t] PASS PISO: %b", $time, got);
        end

        $finish;
    end
endmodule
