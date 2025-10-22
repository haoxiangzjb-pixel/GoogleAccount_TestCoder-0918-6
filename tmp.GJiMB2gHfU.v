// Тестовая плата для D-триггера
`timescale 1ns/1ps

module dff_testbench();
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Инстанс D-триггера (предполагаем, что модуль называется d_flip_flop)
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
  end
  
  // Тестирование
  initial begin
    // Инициализация
    reset = 1;
    d = 0;
    #10;
    
    // Сброс
    reset = 0;
    #10;
    
    // Тестирование входных данных
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    // Завершение симуляции
    #20;
    $finish;
  end
  
  // Отображение сигналов
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, reset, d, q, q_bar);
  end

endmodule