// 4-bit Adder Verilog Module
module adder_4bit(
    input [3:0] a,      // First 4-bit operand
    input [3:0] b,      // Second 4-bit operand
    input cin,          // Carry input
    output [3:0] sum,   // 4-bit sum output
    output cout         // Carry output
);

    // Internal wire for carry propagation
    wire c1, c2, c3;
    
    // Full adder instances for each bit
    full_adder fa0(a[0], b[0], cin, sum[0], c1);
    full_adder fa1(a[1], b[1], c1, sum[1], c2);
    full_adder fa2(a[2], b[2], c2, sum[2], c3);
    full_adder fa3(a[3], b[3], c3, sum[3], cout);

endmodule

// Full adder module (helper module)
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);

    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule