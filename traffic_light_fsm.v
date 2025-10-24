// 交通灯控制器 - 有限状态机实现
// 包含红灯、绿灯、黄灯三种状态的循环控制

module traffic_light_fsm (
    input clk,          // 系统时钟
    input reset,        // 复位信号
    output reg [2:0] lights  // 3位输出，分别表示红灯、黄灯、绿灯 (R Y G)
);

    // 定义状态
    parameter RED = 3'b001;      // 红灯亮
    parameter GREEN = 3'b010;    // 绿灯亮
    parameter YELLOW = 3'b100;   // 黄灯亮
    
    // 状态寄存器
    reg [1:0] current_state, next_state;
    
    // 状态编码
    parameter S_RED = 2'b00;
    parameter S_GREEN = 2'b01;
    parameter S_YELLOW = 2'b10;
    
    // 状态转移逻辑
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= S_RED;
        else
            current_state <= next_state;
    end
    
    // 下一状态逻辑
    always @(*) begin
        case (current_state)
            S_RED: next_state = S_GREEN;      // 红灯后是绿灯
            S_GREEN: next_state = S_YELLOW;   // 绿灯后是黄灯
            S_YELLOW: next_state = S_RED;     // 黄灯后是红灯
            default: next_state = S_RED;
        endcase
    end
    
    // 输出逻辑 - 控制灯的状态
    always @(*) begin
        case (current_state)
            S_RED: lights = RED;      // 红灯亮
            S_GREEN: lights = GREEN;  // 绿灯亮
            S_YELLOW: lights = YELLOW;// 黄灯亮
            default: lights = RED;
        endcase
    end
    
endmodule

// 测试模块
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // 实例化被测模块
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // 时钟生成
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10个时间单位的周期
    end
    
    // 测试序列
    initial begin
        reset = 1;
        #10;
        reset = 0;
        
        // 运行多个周期观察状态变化
        #200;
        $finish;
    end
    
    // 监控输出
    initial begin
        $monitor("Time: %0t | State: %b | Lights (R Y G): %b", $time, uut.current_state, lights);
    end
endmodule