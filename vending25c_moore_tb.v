// Testbench for 25-Cent Vending Machine - Moore State Machine
// ECE 310 - Lab 5

`timescale 1ns / 1ps

module vending25c_moore_tb;

    // Testbench signals
    reg clk;
    reg rst;
    reg nickel;
    reg dime;
    wire dispense;
    wire [1:0] change;
    
    // Instantiate the vending machine
    vending25c_moore uut (
        .clk(clk),
        .rst(rst),
        .nickel(nickel),
        .dime(dime),
        .dispense(dispense),
        .change(change)
    );
    
    // Clock generation (10ns period = 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        rst = 1;
        nickel = 0;
        dime = 0;
        
        // Display header
        $display("\n=== 25-Cent Vending Machine Testbench ===\n");
        $display("Time\tRst\tNickel\tDime\tDispense\tChange\tState");
        $display("----\t---\t------\t----\t--------\t------\t-----");
        
        // Wait for a few clock cycles
        repeat(3) @(posedge clk);
        
        // Test Case 1: Reset the machine
        $display("\n--- Test Case 1: Reset ---");
        rst = 0;
        @(posedge clk);
        
        // Test Case 2: Insert 5 nickels (5 + 5 + 5 + 5 + 5 = 25 cents)
        $display("\n--- Test Case 2: Five Nickels (Exact Change) ---");
        rst = 1;
        @(posedge clk);
        rst = 0;
        @(posedge clk);
        
        nickel = 1; dime = 0;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        @(posedge clk);
        
        // Test Case 3: Insert 1 dime and 3 nickels (10 + 5 + 5 + 5 = 25 cents)
        $display("\n--- Test Case 3: One Dime + Three Nickels ---");
        rst = 1;
        @(posedge clk);
        rst = 0;
        @(posedge clk);
        
        dime = 1; nickel = 0;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        @(posedge clk);
        
        // Test Case 4: Insert 2 dimes and 1 nickel (10 + 10 + 5 = 25 cents)
        $display("\n--- Test Case 4: Two Dimes + One Nickel ---");
        rst = 1;
        @(posedge clk);
        rst = 0;
        @(posedge clk);
        
        dime = 1; nickel = 0;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        
        dime = 1;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        @(posedge clk);
        
        // Test Case 5: Insert 3 dimes (10 + 10 + 10 = 30 cents, expect 5¢ change)
        $display("\n--- Test Case 5: Three Dimes (Overpayment - 5 cents change) ---");
        rst = 1;
        @(posedge clk);
        rst = 0;
        @(posedge clk);
        
        dime = 1; nickel = 0;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        
        dime = 1;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        
        dime = 1;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        @(posedge clk);
        
        // Test Case 6: Test reset during transaction
        $display("\n--- Test Case 6: Reset During Transaction ---");
        rst = 1;
        @(posedge clk);
        rst = 0;
        @(posedge clk);
        
        dime = 1;
        @(posedge clk);
        dime = 0;
        @(posedge clk);
        
        nickel = 1;
        @(posedge clk);
        nickel = 0;
        @(posedge clk);
        
        // Reset in the middle
        rst = 1;
        @(posedge clk);
        rst = 0;
        @(posedge clk);
        @(posedge clk);
        
        // Test Case 7: No input (idle state)
        $display("\n--- Test Case 7: No Input (Idle) ---");
        nickel = 0;
        dime = 0;
        repeat(5) @(posedge clk);
        
        // Finish simulation
        $display("\n=== Testbench Complete ===\n");
        #100;
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        $display("%0t\t%b\t%b\t%b\t%b\t\t%d\t%b", 
                 $time, rst, nickel, dime, dispense, change, uut.current_state);
    end
    
    // Check for successful dispense
    always @(posedge clk) begin
        if (dispense) begin
            if (change == 2'b00)
                $display(">>> DISPENSED with EXACT CHANGE at time %0t", $time);
            else if (change == 2'b01)
                $display(">>> DISPENSED with 5-CENT CHANGE at time %0t", $time);
            else if (change == 2'b10)
                $display(">>> DISPENSED with 10-CENT CHANGE at time %0t", $time);
            else
                $display(">>> DISPENSED with 15-CENT CHANGE at time %0t", $time);
        end
    end
    
    // Generate VCD file for waveform viewing
    initial begin
        $dumpfile("vending25c_moore.vcd");
        $dumpvars(0, vending25c_moore_tb);
    end
    
endmodule
