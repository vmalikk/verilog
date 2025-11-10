`timescale 1ns / 1ps



module Project2(
    input reset_n,
    input clock,
    input [7:0] d_in,
    input [1:0] op,
    input capture,
    output [8:0] result,
    output valid
);
    
    // Internal signals connecting datapath and controller
    wire [7:0] A, B, C, D;
    wire [8:0] result_comb;
    reg [8:0] result_reg;
    wire [8:0] result_next;
    wire valid_internal;
    reg valid_reg;

    
    assign result_next = valid_internal ? result_comb : result_reg;
    assign result = result_reg;
    assign valid = valid_reg;
    
    // Result register with conditional load 
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n) begin
            result_reg <= 9'b0;
            valid_reg <= 1'b0;
        end else begin
            result_reg <= result_next;
            valid_reg <= valid_internal;
        end
    end
    
    // Instantiate controller
    controller ctrl(
        .reset_n(reset_n),
        .clock(clock),
        .d_in(d_in),
        .op(op),
        .capture(capture),
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .valid(valid_internal)
    );
    
    // Instantiate datapath 
    datapath dp(
        .d_in(d_in),
        .op(op),
        .capture(capture),
        .A_stored(A),
        .B_stored(B),
        .C_stored(C),
        .D_stored(D),
        .result(result_comb)
    );
    
endmodule

//=======================================================================//
// AI was used to help modify comments