`timescale 1ns/1ps

//========================================================
// 1-bit D Flip-Flop 
//========================================================
module dff8 (
    output reg Qout,
    input      Din,
    input      Clk
);
    always @(posedge Clk)
        Qout <= Din;
endmodule


//========================================================
module shifter_8bit (
    input        clock,
    input  [7:0] d_in,
    input  [2:0] op,
    input        capture,   // active-low: 0=load, 1=hold
    output [7:0] d_out
);

   
    wire [7:0] q;
    assign d_out = q;

    // Combinational next-value selection (dataflow)
    wire [7:0] next_data =
        (op == 3'b000) ? (d_in << 1) :
        (op == 3'b001) ? (d_in << 2) :
        (op == 3'b010) ? (d_in >> 1) :
        (op == 3'b011) ? (d_in >> 2) :
        (op == 3'b100) ? {d_in[6:0], d_in[7]} :
        (op == 3'b101) ? {d_in[0],   d_in[7:1]} :
        (op == 3'b110) ? q :
                         8'b0000_0000;

    // Active-low capture: 0=load next_data; 1=hold q
    wire [7:0] d_mux = (~capture) ? next_data : q;

    // 8 DFFs for the output register
    dff8 b0 (.Qout(q[0]), .Din(d_mux[0]), .Clk(clock));
    dff8 b1 (.Qout(q[1]), .Din(d_mux[1]), .Clk(clock));
    dff8 b2 (.Qout(q[2]), .Din(d_mux[2]), .Clk(clock));
    dff8 b3 (.Qout(q[3]), .Din(d_mux[3]), .Clk(clock));
    dff8 b4 (.Qout(q[4]), .Din(d_mux[4]), .Clk(clock));
    dff8 b5 (.Qout(q[5]), .Din(d_mux[5]), .Clk(clock));
    dff8 b6 (.Qout(q[6]), .Din(d_mux[6]), .Clk(clock));
    dff8 b7 (.Qout(q[7]), .Din(d_mux[7]), .Clk(clock));

endmodule





