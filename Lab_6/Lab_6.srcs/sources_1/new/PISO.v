`timescale 1ns / 1ps

module PISO_8bit(
    input  [7:0] parallel_in,
    input        clk,
    input        rst,
    input        shift,
    input        load,
    output reg   serial_out
);

    reg [7:0] shift_register;

    always @(posedge clk) begin
        if (rst) begin
            shift_register <= 8'b0;
            serial_out     <= 1'b0;
        end 
        else begin
            case ({load, shift})
                2'b10: begin
                    // LOAD: capture input
                    shift_register <= parallel_in;
                    serial_out     <= 1'b0;
                end
                2'b01: begin
                    serial_out     <= shift_register[0];
                    shift_register <= {1'b0, shift_register[7:1]};
                end
                default: begin
                    shift_register <= shift_register;
                    serial_out     <= serial_out;
                end
            endcase
        end
    end

endmodule
