`timescale 1ns/1ps

module d_flip_flop_test;

    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D flip-flop module
    // Assuming the D flip-flop module is named 'd_flip_flop'
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        #10;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test different input combinations
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        // End simulation
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | CLK: %b RESET: %b D: %b | Q: %b Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule