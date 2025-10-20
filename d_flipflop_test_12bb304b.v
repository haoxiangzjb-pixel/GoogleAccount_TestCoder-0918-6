// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module d_flipflop_test;
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D flip-flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        d = 0;
        #10;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test data changes
        d = 1; #20;
        d = 0; #20;
        d = 1; #20;
        d = 0; #20;
        
        // Additional tests
        #20;
        $display("Test completed");
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b", $time, clk, reset, d, q);
    end
endmodule

// Простой D-триггер для тестирования (если не существует отдельного файла)
module d_flipflop (
    input clk,
    input reset,
    input d,
    output reg q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end
endmodule