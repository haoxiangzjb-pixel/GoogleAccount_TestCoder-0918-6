// D-FlipFlop with asynchronous reset
module d_flipflop (
  input clk,
  input rst,
  input d,
  output reg q,
  output q_bar
);

  // Assign the inverted output
  assign q_bar = ~q;

  // D-FlipFlop behavior
  always @(posedge clk or posedge rst) begin
    if (rst)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input data
  end

endmodule