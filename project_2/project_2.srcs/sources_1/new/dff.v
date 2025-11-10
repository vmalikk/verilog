`timescale 1ns / 1ps

//=======================================================================//
// D Flip-Flop with Active-Low Asynchronous Reset
//=======================================================================//

module dff_8bit(
    input clock,
    input reset_n,
    input [7:0] D,
    output reg [7:0] Q
);
    
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n)
            Q <= 8'b0;
        else
            Q <= D;
    end
    
endmodule

//=======================================================================//
// D Flip-Flop with Active-Low Asynchronous Reset (3-bit)
//=======================================================================//

module dff_3bit(
    input clock,
    input reset_n,
    input [2:0] D,
    output reg [2:0] Q
);
    
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n)
            Q <= 3'b0;
        else
            Q <= D;
    end
    
endmodule

//=======================================================================//
// D Flip-Flop with Active-Low Asynchronous Reset (1-bit)
//=======================================================================//

module dff_1bit(
    input clock,
    input reset_n,
    input D,
    output reg Q
);
    
    always @(posedge clock or negedge reset_n) begin
        if (!reset_n)
            Q <= 1'b0;
        else
            Q <= D;
    end
    
endmodule

//=======================================================================//