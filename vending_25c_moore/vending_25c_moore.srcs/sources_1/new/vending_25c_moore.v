`timescale 1ns / 1ps


module vending_25c_moore(
    input  wire clock,    // system clock
    input  wire reset_n,  // active-low reset
    input  wire D,        // dime input (10c)
    input  wire Q,        // quarter input (25c)
    output reg  P,        // product dispense
    output reg  C         // change dispense
    );

    // State encodings (3-bit)
    localparam S_ZERO       = 3'd0; // 0 cents
    localparam S_TEN        = 3'd1; // 10 cents
    localparam S_TWENTY     = 3'd2; // 20 cents
    localparam S_VEND_EXACT = 3'd3; // 25 cents - vend no change
    localparam S_VEND_CHG   = 3'd4; // 25 cents - vend with change

    reg [2:0] cur_state, nxt_state;

    wire [1:0] coin_in = {D, Q};

    always @* begin
        // Default assignments
        nxt_state = cur_state;
        P = 1'b0;
        C = 1'b0;

        case (cur_state)
            S_ZERO: begin
                case (coin_in)
                    2'b10: nxt_state = S_TEN;         // +10
                    2'b01: nxt_state = S_VEND_EXACT;  // +25 -> vend exact
                    default: nxt_state = S_ZERO;      // 00 or 11 -> stay
                endcase
            end

            S_TEN: begin
                case (coin_in)
                    2'b10: nxt_state = S_TWENTY;      // +10 (20)
                    2'b01: nxt_state = S_VEND_CHG;     // +25 (35)
                    default: nxt_state = S_TEN;       // 00/11 -> stay
                endcase
            end

            S_TWENTY: begin
                case (coin_in)
                    2'b10: nxt_state = S_VEND_CHG;     // +10 (30)
                    2'b01: nxt_state = S_VEND_CHG;     // +25 (45)
                    default: nxt_state = S_TWENTY;    // 00/11 -> stay
                endcase
            end

            S_VEND_EXACT: begin
                P = 1'b1; C = 1'b0;
                case (coin_in)
                    2'b00, 2'b11: nxt_state = S_ZERO;      // retu rn to 0
                    2'b10:        nxt_state = S_TEN;       // +10 -> 10
                    2'b01:        nxt_state = S_VEND_EXACT; // remain (25)
                    default:      nxt_state = S_VEND_EXACT;
                endcase
            end

            S_VEND_CHG: begin
                P = 1'b1; C = 1'b1; // vend + give change
                case (coin_in)
                    2'b00, 2'b11: nxt_state = S_ZERO;      // return to 0
                    2'b10:        nxt_state = S_TEN;       // +10 -> 10
                    2'b01:        nxt_state = S_VEND_EXACT; // +25 -> 25
                    default:      nxt_state = S_VEND_CHG;
                endcase
            end

            default: nxt_state = S_ZERO;
        endcase
    end

    always @(posedge clock) begin
        if (!reset_n)
            cur_state <= S_ZERO;
        else
            cur_state <= nxt_state;
    end

endmodule