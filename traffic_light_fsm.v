// Traffic Light Controller using Finite State Machine
// Controls a basic traffic light system with pedestrian crossing
module traffic_light_fsm (
    input clk,
    input reset,
    input pedestrian_request,  // Pedestrian button press
    output reg [2:0] ns_light, // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light  // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,      // North-South green, East-West red
          NS_YELLOW = 3'b010,     // North-South yellow, East-West red
          EW_GREEN = 3'b011,      // East-West green, North-South red
          EW_YELLOW = 3'b100,     // East-West yellow, North-South red
          PED_WAIT = 3'b101;      // Wait state when pedestrian requested during NS_GREEN

// Internal state registers
reg [2:0] current_state, next_state;

// Timer for state duration
reg [23:0] timer;  // 24-bit timer for longer timing
parameter NS_GREEN_TIME = 24'd5000000,   // 5 seconds at 1MHz clock
          NS_YELLOW_TIME = 24'd2000000,  // 2 seconds at 1MHz clock
          EW_GREEN_TIME = 24'd5000000,   // 5 seconds at 1MHz clock
          EW_YELLOW_TIME = 24'd2000000,  // 2 seconds at 1MHz clock
          PED_WAIT_TIME = 24'd1000000;   // 1 second at 1MHz clock

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        timer <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            timer <= 24'd0;  // Reset timer when changing states
        end else begin
            timer <= timer + 24'd1;  // Increment timer
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: 
            next_state = NS_GREEN;
            
        NS_GREEN:
            if (pedestrian_request || (timer >= NS_GREEN_TIME))
                next_state = PED_WAIT;
            else
                next_state = NS_GREEN;
                
        PED_WAIT:
            if (timer >= PED_WAIT_TIME)
                next_state = NS_YELLOW;
            else
                next_state = PED_WAIT;
                
        NS_YELLOW:
            if (timer >= NS_YELLOW_TIME)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
                
        EW_GREEN:
            if (timer >= EW_GREEN_TIME)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
                
        EW_YELLOW:
            if (timer >= EW_YELLOW_TIME)
                next_state = NS_GREEN;  // Cycle back to NS_GREEN
            else
                next_state = EW_YELLOW;
                
        default:
            next_state = IDLE;
    endcase
end

// Output logic - light control
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100;  // NS Red initially
        ew_light <= 3'b100;  // EW Red initially
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b001;  // NS Green
                ew_light <= 3'b100;  // EW Red
            end
            NS_YELLOW: begin
                ns_light <= 3'b010;  // NS Yellow
                ew_light <= 3'b100;  // EW Red
            end
            EW_GREEN: begin
                ns_light <= 3'b100;  // NS Red
                ew_light <= 3'b001;  // EW Green
            end
            EW_YELLOW: begin
                ns_light <= 3'b100;  // NS Red
                ew_light <= 3'b010;  // EW Yellow
            end
            PED_WAIT: begin
                ns_light <= 3'b001;  // NS Green (wait for pedestrian crossing)
                ew_light <= 3'b100;  // EW Red
            end
            default: begin
                ns_light <= 3'b100;  // NS Red
                ew_light <= 3'b100;  // EW Red
            end
        endcase
    end
end

endmodule