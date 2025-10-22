// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with RED, YELLOW, GREEN lights
// States: RED -> GREEN -> YELLOW -> RED (cycle repeats)

module traffic_light_controller (
    input wire clk,          // System clock
    input wire reset,        // Active high reset
    output reg [2:0] lights  // 3-bit output: [2]RED, [1]YELLOW, [0]GREEN
);

    // Define states for the traffic light FSM
    parameter RED_STATE    = 3'b000;
    parameter GREEN_STATE  = 3'b001;
    parameter YELLOW_STATE = 3'b010;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state transitions
    reg [17:0] timer;  // 18-bit timer for longer delays
    parameter RED_TIME    = 18'd50000;  // Time for red light (arbitrary units)
    parameter GREEN_TIME  = 18'd30000;  // Time for green light
    parameter YELLOW_TIME = 18'd5000;   // Time for yellow light
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 18'b0;
        end else begin
            current_state <= next_state;
            if ((current_state == RED_STATE && timer == RED_TIME-1) ||
                (current_state == GREEN_STATE && timer == GREEN_TIME-1) ||
                (current_state == YELLOW_STATE && timer == YELLOW_TIME-1)) begin
                timer <= 18'b0;  // Reset timer when changing state
            end else begin
                timer <= timer + 1'b1;  // Increment timer otherwise
            end
        end
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (timer == RED_TIME-1) 
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            GREEN_STATE: begin
                if (timer == GREEN_TIME-1)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            YELLOW_STATE: begin
                if (timer == YELLOW_TIME-1)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            default: next_state = RED_STATE;  // Safe default
        endcase
    end
    
    // Output logic - determines light outputs based on current state
    always @(*) begin
        case (current_state)
            RED_STATE:    lights = 3'b100;  // RED only
            GREEN_STATE:  lights = 3'b001;  // GREEN only
            YELLOW_STATE: lights = 3'b010;  // YELLOW only
            default:      lights = 3'b100;  // Default to RED for safety
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5 time units
    end
    
    // Initialize and run test
    initial begin
        $display("Time, Lights (R,Y,G)");
        $monitor("%0t, %b", $time, lights);
        
        // Initialize
        reset = 1;
        #15;
        reset = 0;
        
        // Run for a while to see state transitions
        #100000;
        
        $finish;
    end
endmodule