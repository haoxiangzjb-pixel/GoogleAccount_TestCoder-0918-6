// Testbench for D-FlipFlop
module dff_testbench;
  // Declare inputs
  reg clk;
  reg rst;
  reg d;
  
  // Declare outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-FlipFlop module (assuming module name is d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10 time units period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units
  end
  
  // Test stimulus
  initial begin
    // Initialize inputs
    rst = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t, Reset Active - q = %b, q_bar = %b", $time, q, q_bar);
    
    // Release reset
    rst = 0;
    #10;
    $display("Time: %0t, Reset Released - q = %b, q_bar = %b", $time, q, q_bar);
    
    // Test data input d = 1
    d = 1;
    #20;  // Wait for a few clock cycles
    $display("Time: %0t, d = 1 - q = %b, q_bar = %b", $time, q, q_bar);
    
    // Test data input d = 0
    d = 0;
    #20;  // Wait for a few clock cycles
    $display("Time: %0t, d = 0 - q = %b, q_bar = %b", $time, q, q_bar);
    
    // Test toggling d
    d = 1;
    #10;
    $display("Time: %0t, d = 1 - q = %b, q_bar = %b", $time, q, q_bar);
    
    d = 0;
    #10;
    $display("Time: %0t, d = 0 - q = %b, q_bar = %b", $time, q, q_bar);
    
    // Finish simulation
    #20;
    $finish;
  end
  
  // Monitor important signals
  initial begin
    $monitor("Time: %0t | clk = %b, rst = %b, d = %b, q = %b, q_bar = %b", 
             $time, clk, rst, d, q, q_bar);
  end
  
endmodule