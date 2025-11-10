`timescale 1ns / 1ps

module vending_25c_moore_tb;

    reg  clk_tb;
    reg  rst_n_tb;
    reg  dime_tb;
    reg  quarter_tb;
    wire prod_tb;
    wire chg_tb;

    // Time parameters
    localparam integer CLK_HALF = 5;   
    localparam integer T10      = 10;  
    localparam integer T20      = 20; 
    localparam integer T50      = 50;  

    vending_25c_moore dut (
        .clock   (clk_tb),
        .reset_n (rst_n_tb),
        .D       (dime_tb),
        .Q       (quarter_tb),
        .P       (prod_tb),
        .C       (chg_tb)
    );

    initial clk_tb = 1'b0;
    always  #CLK_HALF clk_tb = ~clk_tb;

    task automatic drive(input reg d_val, input reg q_val, input integer dur_ns);
    begin
        dime_tb    = d_val;
        quarter_tb = q_val;
        #(dur_ns);
    end
    endtask

    task automatic apply_reset;
    begin
        rst_n_tb   = 1'b0;
        dime_tb    = 1'b0;
        quarter_tb = 1'b0;
        #T10;
        rst_n_tb = 1'b1;
        #T10;
    end
    endtask

    initial begin : tb_sequence
        // Testcase 0: initial reset
        apply_reset();

        // Test 1
        drive(1'b0, 1'b1, T10); // quarter (25)
        drive(1'b0, 1'b0, T20); // clear

        // Reset
        apply_reset();

        // Test 2
        drive(1'b1, 1'b0, T10); // dime (10)
        drive(1'b1, 1'b0, T10); // dime (20)
        drive(1'b1, 1'b0, T10); // dime (30) [continuous 30ns of D=1]
        drive(1'b0, 1'b0, T50); // clear

        // Reset
        apply_reset();

        // Test 3
        drive(1'b1, 1'b0, T10); // dime (10)
        drive(1'b1, 1'b1, T10); // invalid (11)
        drive(1'b0, 1'b0, T10); // invalid (00)
        drive(1'b0, 1'b1, T10); // quarter (35)
        drive(1'b0, 1'b0, T50); // clear

        // Reset
        apply_reset();

        // Test 4
        drive(1'b1, 1'b0, T10); // dime (10)
        drive(1'b1, 1'b0, T10); // dime (20)
        drive(1'b0, 1'b1, T10); // quarter (45)
        drive(1'b0, 1'b0, T50); // clear

        $finish;
    end

endmodule

