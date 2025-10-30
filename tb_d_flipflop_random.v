// Testbench for D Flip-Flop
module tb_d_flipflop;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Assuming the D-FF module is named 'd_flipflop' with inputs clk, reset, d and outputs q, q_bar
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clock every 5 time units
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    
    // Test reset functionality
    #10;
    reset = 1;
    #10;
    reset = 0;
    d = 1;
    #10;
    d = 0;
    
    // End simulation
    #20;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%0t | CLK=%b RESET=%b D=%b | Q=%b Q_BAR=%b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule