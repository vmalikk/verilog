`timescale 1ns / 1ps

module SIPO_8bit(
    input serial_in,
    input clk,
    input rst,
    input shift,
    output reg [7:0] parallel_out
);

    reg [7:0] shift_register;
    reg [7:0] next_shift_register;
    
    always @* begin
        next_shift_register = shift_register;
        if (shift) begin
            next_shift_register = {shift_register[6:0], serial_in};
        end
    end

    always @(posedge clk) begin
        if(rst) begin
            shift_register <= 8'b0;
        end else begin
            shift_register <= next_shift_register;
        end
    end
    
    always @(*) begin
        parallel_out = shift_register;
    end
endmodule