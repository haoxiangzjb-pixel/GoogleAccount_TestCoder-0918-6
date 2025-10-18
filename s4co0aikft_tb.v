// Testbench for D Flip-Flop
module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Display header
        $display("Time\tReset\tD\tQ\tQ_bar");
        $display("----\t-----\t--\t--\t-----");
        
        // Apply reset
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Release reset and test different inputs
        reset = 0;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test D = 1
        d = 1;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test D = 0
        d = 0;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test D = 1 again
        d = 1;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Apply reset again
        reset = 1;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Release reset and continue
        reset = 0;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

endmodule