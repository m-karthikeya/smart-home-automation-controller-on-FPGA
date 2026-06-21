`timescale 1ns / 1ps

module smart_home_ctrl (
    input wire clk,
    input wire rst,
    
    // Sensor Inputs
    input wire motion_sensor,
    input wire light_sensor,  // 0 = Dark, 1 = Bright
    input wire temp_high,
    input wire door_sensor,   // 1 = Door Opened
    
    // Manual Overrides
    input wire manual_override,
    input wire manual_light,
    input wire manual_fan,
    input wire arm_system,
    
    // Appliance Outputs
    output reg room_light,
    output reg fan_ac,
    output reg alarm,
    output reg energy_save_led
);

    // FSM States for Security
    localparam DISARMED = 2'b00;
    localparam ARMED    = 2'b01;
    localparam ALARM_ST = 2'b10;

    reg [1:0] current_state, next_state;

    // FSM Sequential Logic
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= DISARMED;
        else
            current_state <= next_state;
    end

    // FSM Combinational Logic
    always @(*) begin
        next_state = current_state; // default
        alarm = 1'b0;

        case (current_state)
            DISARMED: begin
                if (arm_system) next_state = ARMED;
            end
            ARMED: begin
                if (!arm_system) next_state = DISARMED;
                else if (door_sensor) next_state = ALARM_ST;
            end
            ALARM_ST: begin
                alarm = 1'b1;
                if (!arm_system) next_state = DISARMED;
            end
            default: next_state = DISARMED;
        endcase
    end

    // Appliance Automation Logic
    always @(*) begin
        if (rst) begin
            room_light = 1'b0;
            fan_ac = 1'b0;
            energy_save_led = 1'b0;
        end else if (manual_override) begin
            // Manual mode takes priority
            room_light = manual_light;
            fan_ac = manual_fan;
            energy_save_led = 1'b0;
        end else begin
            // Automatic mode
            room_light = (motion_sensor && !light_sensor) ? 1'b1 : 1'b0;
            fan_ac = temp_high ? 1'b1 : 1'b0;
            energy_save_led = (!motion_sensor && !temp_high) ? 1'b1 : 1'b0;
        end
    end

endmodule