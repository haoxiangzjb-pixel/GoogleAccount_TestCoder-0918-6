// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  // Assuming the module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Display initial values
    $display("Time\t\tReset\tD\tQ\tQ_bar");
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    // Wait for a few clock cycles with reset active
    #20;
    
    // Deassert reset
    reset = 0;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    // Test different input values
    d = 1;
    #20;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    d = 0;
    #20;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    d = 1;
    #20;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    d = 0;
    #20;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    // Test reset functionality
    reset = 1;
    #15;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    reset = 0;
    #10;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    // More tests
    d = 1;
    #20;
    $display("%0t\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
    
    // End simulation
    #20;
    $finish;
  end
  
  // Optional: Dump waves for viewing in waveform viewer
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end
endmodule