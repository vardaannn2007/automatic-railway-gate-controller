module top_module (
    input clk,
    input reset,

    input train_in,
    input train_out,
    input pedestrian_detected,
    input obstacle_detected,

    output barrier,
    output warning_signal,
    output emergency_alert
);

    wire train_present;
    wire hazard_present;

    datapath DP (
        .clk(clk),
        .reset(reset),

        .train_in(train_in),
        .train_out(train_out),

        .pedestrian_detected(pedestrian_detected),
        .obstacle_detected(obstacle_detected),

        .train_present(train_present),
        .hazard_present(hazard_present)
    );

    fsm_controller FC (
        .clk(clk),
        .reset(reset),

        .train_in(train_in),
        .train_present(train_present),
        .hazard_present(hazard_present),

        .barrier(barrier),
        .warning_signal(warning_signal),
        .emergency_alert(emergency_alert)
    );

endmodule

