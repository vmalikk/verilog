`timescale 1ns / 1ps

// DUT Module Name (it should be Project2 for ECE-310 Project-2). This is the name of your top level module.
`define DUT_MODULE_NAME Project2


// Below is an example for one of the test cases is called in the initial block.
/*

    // TEST CASE-1
    
    // Set inputs A, B, C, and D
    Ain = 8'h00; Bin = 8'h00; Cin = 8'h00; Din = 8'h00;
    
    // Set the order of inputs (in this case, it is in the order A B C D)
    OP_in = {A, B, C, D};
    
    // Delay between inputs (in this case, it is 1 cycle for all)
    de[0] = 1; de[1] = 1; de[2] = 1; de[3] = 1;
    
    // Expected result
    correct_result = (Ain + Bin) - (Cin + Din); 
    
    // Assert reset to the DUT for 1 cycle
    assert_reset(); 
    
    // Display inputs and order of inputs for debug
    $display("TEST CASE 1: A=%h B=%h C=%h D=%h OP(order of inputs)=%b",Ain,Bin,Cin,Din,OP_in); 
    
    // Run a single test with timeout
    test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]); // single test
    
    // Display DUT output and expected output
    $display("EXPECTED: %h",correct_result); // 
    $display("RECEIVED: %h",received);
    
    // Update score 'i'
    if (pass) i = i + 1;
    
    // Reset pass/fail for next test case
    pass = 0;
        

*/


module project_2_tb;
    
    // Inputs to be fed into DUT
    reg reset_n, clock, capture;
    reg [1:0] op;
    reg [7:0] d_in;
    
    // Outputs from DUT
    wire [8:0] result;
    reg [8:0] result_d = 'd0;
    wire valid;
    reg valid_d = 'b0;
    reg val_high_for_one_cycle = 'b0; // not used
    reg valid_asserted_multicycle = 'b0; // not used
    
    // Internal testbench registers
    reg [7:0] Ain, Bin, Cin, Din;
    reg [8:0] correct_result;
    reg [4:0] cycle_counter;
    reg timeout,valid_asserted, correct, done,pass;
    reg [8:0] received;
    integer i, j;
    integer test_case=0;
    reg [7:0] OP_in;
    integer de [0:3];

    // max number of clock cycles after all inputs before result and valid should availalble from the DUT.
    parameter TIMEOUT_CYCLES = 10;
    
    // Clock generation parameters
    parameter CLOCK_PERIOD = 10; // 100 MHz
    parameter CLOCK_HALF_PERIOD = CLOCK_PERIOD/2;
    
    // Used to alter the order of inputs.
    parameter [1:0]
        A = 2'b00,
        B = 2'b01,
        C = 2'b10,
        D = 2'b11;
    
    // Instantiate the DUT (Device Under Test)
    `DUT_MODULE_NAME dut (
        .reset_n    (reset_n),  // input  wire reset_n
        .clock      (clock),    // input  wire clock
        .d_in       (d_in),     // input  wire [7:0] d_in
        .op         (op),       // input  wire [7:0] d_in
        .capture    (capture),  // input  wire capture
        .result     (result),   // output wire [8:0] result (may be wire or reg in your module)
        .valid      (valid)     // output wire valid (may be wire or reg in your module)
    );
    
    // Clock generation.
    initial begin
        clock = 0;
        forever #CLOCK_HALF_PERIOD clock = ~clock;
    end

    // Delay task.
    task delay_task;
        input integer delay_time;
        begin
            if(delay_time > 0) begin
                capture = 0;
                repeat(delay_time) @(posedge clock); // Delay as timing control
            end
        end
    endtask
    
    // Task that asserts reset_n for 1 cycle.
    task assert_reset;
    begin
        @(posedge clock);
        reset_n = 0;
        @(posedge clock);
        reset_n = 1;
    end
    endtask

    task t_display_test_input;
        input [7:0] d_in;
        input [1:0] op;
        begin
            case (op)
                'd0: $display("[%0t]: Sending A = %d", $realtime, d_in);
                'd1: $display("[%0t]: Sending B = %d", $realtime, d_in);
                'd2: $display("[%0t]: Sending C = %d", $realtime, d_in);
                'd3: $display("[%0t]: Sending D = %d", $realtime, d_in);
            endcase
        end
    endtask

    // Main test task without fork-join, using sequential logic
    task test_task;    
        input [7:0] op_tb;
        input [31:0] ABCD;
        input [8:0] expected_result;
        input integer delay0, delay1, delay2, delay3; // Individual delay values
    
        begin
            correct = 0;
            timeout = 0;
            val_high_for_one_cycle = 'b0;
            capture <= 0;
            @(posedge clock);
        
            delay_task(delay0);
            d_in <= ABCD[31:24];
            op <= op_tb[7:6];
            capture <= 1;
            @(posedge clock);
            t_display_test_input(d_in, op);
            
            delay_task(delay1);
            d_in <= ABCD[23:16];
            op <= op_tb[5:4];
            capture <= 1;
            @(posedge clock);
            t_display_test_input(d_in, op);
            
            delay_task(delay2);
            d_in <= ABCD[15:8];
            op <= op_tb[3:2];
            capture <= 1;
            @(posedge clock);
            t_display_test_input(d_in, op);
            
            delay_task(delay3);
            d_in <= ABCD[7:0];
            op <= op_tb[1:0];
            capture <= 1;
            @(posedge clock);
            capture <= 0;
            t_display_test_input(d_in, op);
            
            done = 1;

            while(!timeout && !valid_asserted)begin           
                if (valid == 1'b1) begin
                    correct = (expected_result == result);
                    received = result;
                    pass = correct;
                    @ (posedge clock);
                    @ (posedge clock);
                    if (correct) begin
                        if (valid_asserted_multicycle) begin // both valid and valid_d are high
                            $display("[%0t]: PARTIAL FAIL: Result correct but valid high for more than 1 cycle. IGNORE THIS WARNING.", $realtime); // Ignore this warning, not applicable
                            val_high_for_one_cycle = 'b0;
                        end else begin // only vaid_d is high, which is correct behavior
                            $display("[%0t]: PASS: Test case passed!", $realtime);
                            val_high_for_one_cycle = 'b1;
                        end
                    end
                    else begin
                        $display("[%0t]: FAIL: Test case failed! Incorrect result.", $realtime);
                    end
                    valid_asserted = 1'b1;
                end  
                else begin
                    cycle_counter = cycle_counter + 1;
                    if(cycle_counter > TIMEOUT_CYCLES)begin
                            $display("[%0t]: FAIL: Test case failed! Timed out! Valid not received in %2d cycles", $realtime, TIMEOUT_CYCLES);
                            received = 9'bX;
                            pass = 0;
                            cycle_counter = 0;
                            timeout = 1;
                    end
                end
                @(posedge clock);
            end

            valid_asserted = 0;
            done = 0;
            cycle_counter = 0;
        end
    endtask

    task t_display_tc_start;
        input [7:0] Ain;
        input [7:0] Bin;
        input [7:0] Cin;
        input [7:0] Din;
        input [7:0] OP_in;
        begin
            $display("");
            $display("");
            $display("[%0t]: TEST CASE %2d: A=%h B=%h C=%h D=%h OP(order of inputs)=%2b %2b %2b %2b, Del-0: %1d, Del-1: %1d, Del-2: %1d, Del-3: %1d", 
                    $realtime, test_case, Ain, Bin, Cin, Din, OP_in[7:6], OP_in[5:4], OP_in[3:2], OP_in[1:0],de[0], de[1], de[2], de[3]); // display inputs and order of inputs.
            test_case = test_case + 1;
        end
    endtask
    
    task t_display_tc_end;
        input [8:0] correct_result;
        input [8:0] received;
        begin
            $display("[%0t]: EXPECTED: %d", $realtime, correct_result); // 
            $display("[%0t]: RECEIVED: %d", $realtime, received);
        end
    endtask
    
    task t_update_score;
        begin
            if (pass) begin
                if (val_high_for_one_cycle)
                    i = i + 1;
                else
                    j = j + 1;
            end
            pass = 0;
        end
    endtask

    
    initial begin
        // Clear testbench registers
        i = 0; // tests passing
        j = 0; // result correct, but valid high for too long
        reset_n = 1;
        cycle_counter = 0;
        capture = 0;
        valid_asserted = 0;
        correct = 0;
        timeout = 0;
        done = 0;
        pass = 0;
        test_case = 0;
        Ain = 0;
        Bin = 0;
        Cin = 0;
        Din = 0;
        OP_in = 0;
        de[0] = 0;
        de[1] = 0;
        de[2] = 0;
        de[3] = 0;
        correct_result = 0;

        repeat(2) @(posedge clock);
        reset_n = 0;
        repeat(2) @(posedge clock);
        reset_n = 1;
        
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////   
        
        // TEST CASES
        
        // TEST CASE-1
        $display("");
        Ain = 8'hA5; Bin = 8'h5A; Cin = 8'h4E; Din = 8'h33; // Inputs A, B, C, and D
        OP_in = {A, B, C, D}; // Order of inputs
        de[0] = 1; de[1] = 1; de[2] = 1; de[3] = 1; // delay between inputs
        correct_result = (Ain + Bin) - (Cin + Din); // expected result
        assert_reset(); // assert reset for 1 cycle
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]); // single test
        t_display_tc_end(correct_result, received);
        t_update_score();

        repeat(5) @(posedge clock);
        
        // TEST CASE-2
        Ain = 8'hE4; Bin = 8'h55; Cin = 8'hD6; Din = 8'h55;
        correct_result = (Ain + Bin) - (Cin + Din);
        de[0] = (1*0); de[1] = (1*1); de[2] = (1*0); de[3] = (1*1); // Different delays
        assert_reset();
        repeat(5) @(posedge clock); // wait cycles after reset
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);

        // TEST CASE-3
        Ain = 8'hF5; Bin = 8'h1F; Cin = 8'hF0; Din = 8'h04;
        correct_result = (Ain + Bin) - (Cin + Din);
        de[0] = (1*1); de[1] = (1*0); de[2] = (1*1); de[3] = (1*0); // Different delays
        assert_reset(); 
        repeat(1) @(posedge clock); // wait cycles after reset      
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-4
        Ain = 8'hEF; Bin = 8'h01; Cin = 8'h0F; Din = 8'h01;
        correct_result = (Ain + Bin) - (Cin + Din);
        de[0] = (1*0); de[1] = (1*0); de[2] = (1*0); de[3] = (1*0); // Different delays
        assert_reset();
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-5
        Ain = 8'h92; Bin = 8'hDD; Cin = 8'h26; Din = 8'h24;
        correct_result = (Ain + Bin) - (Cin + Din);
        de[0] = (1*0); de[1] = (1*0); de[2] = (1*6); de[3] = (1*0); // Different delays
        assert_reset();        
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-6
        Ain = 8'h92; Bin = 8'h56; Cin = 8'h3D; Din = 8'h24;
        OP_in = {C, D, B, A}; // Change order for variation
        de[0] = (1*6); de[1] = (1*1); de[2] = (1*4); de[3] = (1*0); // Different delays
        correct_result = (Ain + Bin) - (Cin + Din);
        assert_reset();    
        repeat(2) @(posedge clock); // wait cycles after reset   
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Cin, Din, Bin, Ain}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-7
        Ain = 8'h81; Bin = 8'h72; Cin = 8'h9F; Din = 8'h2A;
        OP_in = {D, C, A, B}; // Different operation order
        de[0] = (1*0); de[1] = (1*6); de[2] = (1*8); de[3] = (1*0); // Different delays
        correct_result = (Ain + Bin) - (Cin + Din);
        assert_reset();        
        repeat(5) @(posedge clock); // wait cycles after reset
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Din, Cin, Ain, Bin}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-8
        Ain = 8'hFA; Bin = 8'h17; Cin = 8'hFF; Din = 8'h12;
        OP_in = {D, A, B, C}; 
        de[0] = (1*3); de[1] = (1*0); de[2] = (1*0); de[3] = (1*4); // Different delays
        correct_result = (Ain + Bin) - (Cin + Din);
        assert_reset();        
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Din, Ain, Bin, Cin}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-9
        Ain = 8'hD4; Bin = 8'h23; Cin = 8'h03; Din = 8'hF4;
        OP_in = {A, C, B, D}; 
        de[0] = (1*5); de[1] = (1*10); de[2] = (1*1); de[3] = (1*7); // Different delays
        correct_result = (Ain + Bin) - (Cin + Din);
        assert_reset();        
        repeat(5) @(posedge clock); // wait cycles after reset
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Cin, Bin, Din}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();
        
        repeat(5) @(posedge clock);
        
        // TEST CASE-10
        Ain = 8'hE0; Bin = 8'h75; Cin = 8'h82; Din = 8'h11;
        OP_in = {A, B, C, D}; 
        de[0] = (1*5); de[1] = (1*5); de[2] = (1*5); de[3] = (1*5); // Different delays
        correct_result = (Ain + Bin) - (Cin + Din);
        assert_reset();       
        repeat(1) @(posedge clock); // wait cycles after reset
        t_display_tc_start(Ain, Bin, Cin, Din, OP_in);
        test_task(OP_in, {Ain, Bin, Cin, Din}, correct_result, de[0], de[1], de[2], de[3]);
        t_display_tc_end(correct_result, received);
        t_update_score();

///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
      
        repeat(5) @(posedge clock);
        
        $display("");
        $display("");
        $display("[%0t]: Num Tests                                                                    = 10", $realtime);
        $display("[%0t]: Num Tests Pass (Result and valid behavior correct)                           = %2d", $realtime, i);
        //$display("[%0t]: Num Tests Partial Pass (Result correct but valid high for more than 1 cycle) = %2d", $realtime, j);
        $display("");
        $display("");
        $finish;
    end

    always@ (posedge clock) begin
        valid_d <= valid;
        result_d <= result;

        if (~reset_n) begin
            valid_asserted_multicycle <= 'b0;
        end else if (valid && valid_d) begin
            valid_asserted_multicycle <= 'b1;
        end
    end
endmodule
