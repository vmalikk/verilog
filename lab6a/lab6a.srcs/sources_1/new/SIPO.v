`timescale 1ns / 1ps

module SIPO_8bit(
    input        serial_in,
    input        clk,
    input        rst,
    input        shift,
    output reg [7:0] parallel_out
);

    reg [7:0] next_shift_reg;

    always @* begin
        next_shift_reg = parallel_out; // default: hold current value
        case (shift)
            1'b1: next_shift_reg = {parallel_out[6:0], serial_in}; 
            1'b0: next_shift_reg = parallel_out;                   
        endcase
    end

    // Sequential update
    always @(posedge clk) begin
        if (rst)
            parallel_out <= 8'b0;     
        else
            parallel_out <= next_shift_reg;
    end

endmodule
