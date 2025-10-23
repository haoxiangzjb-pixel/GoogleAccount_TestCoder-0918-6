// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module dff_testbench();
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D flip-flop module
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        #10;
        reset = 0; // Release reset

        // Test data input changes
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;

        // End simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t ns, CLK=%b, RESET=%b, D=%b, Q=%b", $time, clk, reset, d, q);
    end
endmodule

// Пример модуля D-триггера для тестирования
module dff(
    input clk,
    input reset,
    input d,
    output reg q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule