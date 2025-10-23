// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] NS_light,  // North-South light: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] EW_light   // East-West light: [2] Red, [1] Yellow, [0] Green
);

// Define states for the traffic light
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,   // North-South Green, East-West Red
          NS_YELLOW = 3'b010,  // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,   // North-South Red, East-West Green
          EW_YELLOW = 3'b100;  // North-South Red, East-West Yellow

reg [2:0] current_state, next_state;
reg [23:0] counter;  // 24-bit counter for timing
parameter NS_GREEN_TIME = 24'd50000000;   // 50 million cycles (about 1 second at 50MHz)
parameter YELLOW_TIME = 24'd10000000;    // 10 million cycles (about 0.2 seconds at 50MHz)
parameter EW_GREEN_TIME = 24'd50000000;  // 50 million cycles (about 1 second at 50MHz)

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end
    else begin
        current_state <= next_state;
        if (current_state == next_state) begin
            counter <= counter + 1'b1;
        end
        else begin
            counter <= 24'd0;
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: begin
            if (!reset) next_state = NS_GREEN;
            else next_state = IDLE;
        end
        NS_GREEN: begin
            if (counter >= NS_GREEN_TIME) next_state = NS_YELLOW;
            else next_state = NS_GREEN;
        end
        NS_YELLOW: begin
            if (counter >= YELLOW_TIME) next_state = EW_GREEN;
            else next_state = NS_YELLOW;
        end
        EW_GREEN: begin
            if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
            else next_state = EW_GREEN;
        end
        EW_YELLOW: begin
            if (counter >= YELLOW_TIME) next_state = NS_GREEN;
            else next_state = EW_YELLOW;
        end
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        IDLE: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b100;  // Red
        end
        NS_GREEN: begin
            NS_light = 3'b001;  // Green
            EW_light = 3'b100;  // Red
        end
        NS_YELLOW: begin
            NS_light = 3'b010;  // Yellow
            EW_light = 3'b100;  // Red
        end
        EW_GREEN: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b001;  // Green
        end
        EW_YELLOW: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b010;  // Yellow
        end
        default: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b100;  // Red
        end
    endcase
end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire [2:0] NS_light, EW_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 50MHz clock (20ns period, 10ns half period)
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_light, EW_light (R=4, Y=2, G=1)");
        reset = 1;
        #50;
        reset = 0;
        
        // Run simulation for some time to see state transitions
        #150000000;  // Run for about 3 seconds at 50MHz
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("%0t ns: NS=[%b], EW=[%b] (NS_R=%b,NS_Y=%b,NS_G=%b | EW_R=%b,EW_Y=%b,EW_G=%b)", 
                 $time, NS_light, EW_light,
                 NS_light[2], NS_light[1], NS_light[0],
                 EW_light[2], EW_light[1], EW_light[0]);
    end

endmodule