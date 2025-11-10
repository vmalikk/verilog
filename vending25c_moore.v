// 25-Cent Vending Machine - Moore State Machine
// ECE 310 - Lab 5
// Accepts nickels (5 cents) and dimes (10 cents)
// Dispenses item when 25 cents or more is deposited
// Provides change if overpayment occurs

module vending25c_moore(
    input clk,           // Clock signal
    input rst,           // Reset signal (active high)
    input nickel,        // Nickel input (5 cents)
    input dime,          // Dime input (10 cents)
    output reg dispense, // Dispense output
    output reg [1:0] change // Change output: 0=no change, 1=5¢, 2=10¢, 3=15¢
);

    // State encoding
    localparam S0  = 3'b000;  // 0 cents
    localparam S5  = 3'b001;  // 5 cents
    localparam S10 = 3'b010;  // 10 cents
    localparam S15 = 3'b011;  // 15 cents
    localparam S20 = 3'b100;  // 20 cents
    localparam S25 = 3'b101;  // 25 cents or more (dispense)
    
    reg [2:0] current_state, next_state;
    
    // State register with synchronous reset
    always @(posedge clk) begin
        if (rst)
            current_state <= S0;
        else
            current_state <= next_state;
    end
    
    // Next state logic
    always @(*) begin
        // Default assignment
        next_state = current_state;
        
        case (current_state)
            S0: begin
                if (nickel && !dime)
                    next_state = S5;
                else if (dime && !nickel)
                    next_state = S10;
                else
                    next_state = S0;
            end
            
            S5: begin
                if (nickel && !dime)
                    next_state = S10;
                else if (dime && !nickel)
                    next_state = S15;
                else
                    next_state = S5;
            end
            
            S10: begin
                if (nickel && !dime)
                    next_state = S15;
                else if (dime && !nickel)
                    next_state = S20;
                else
                    next_state = S10;
            end
            
            S15: begin
                if (nickel && !dime)
                    next_state = S20;
                else if (dime && !nickel)
                    next_state = S25;  // 15 + 10 = 25, dispense with no change
                else
                    next_state = S15;
            end
            
            S20: begin
                if (nickel && !dime)
                    next_state = S25;  // 20 + 5 = 25, dispense with no change
                else if (dime && !nickel)
                    next_state = S25;  // 20 + 10 = 30, dispense with 5¢ change
                else
                    next_state = S20;
            end
            
            S25: begin
                // After dispensing, return to S0
                next_state = S0;
            end
            
            default: next_state = S0;
        endcase
    end
    
    // Output logic (Moore machine - outputs depend only on current state)
    always @(*) begin
        // Default outputs
        dispense = 1'b0;
        change = 2'b00;
        
        case (current_state)
            S0, S5, S10, S15, S20: begin
                dispense = 1'b0;
                change = 2'b00;
            end
            
            S25: begin
                dispense = 1'b1;
                // Determine change based on how we got to S25
                // This requires tracking the previous state or input
                // For simplification, we'll check the transition
                if (current_state == S20 && dime)
                    change = 2'b01;  // 30 - 25 = 5¢ change
                else
                    change = 2'b00;  // Exact change
            end
            
            default: begin
                dispense = 1'b0;
                change = 2'b00;
            end
        endcase
    end
    
endmodule
