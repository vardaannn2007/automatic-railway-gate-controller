`timescale 1ns/1ps

module train_tb;

    reg clk, reset;
    reg train_in, train_out;
    reg pedestrian_detected, obstacle_detected;

    wire barrier;
    wire warning_signal;
    wire emergency_alert;

    top_module DUT (
        .clk(clk),
        .reset(reset),

        .train_in(train_in),
        .train_out(train_out),

        .pedestrian_detected(pedestrian_detected),
        .obstacle_detected(obstacle_detected),

        .barrier(barrier),
        .warning_signal(warning_signal),
        .emergency_alert(emergency_alert)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;

        train_in = 0;
        train_out = 0;
        pedestrian_detected = 0;
        obstacle_detected = 0;

        #12 reset = 0;

        // TEST 1: Normal train crossing
        $display("TEST 1: NORMAL TRAIN CROSSING");

        @(negedge clk);
        train_in = 1;

        @(negedge clk);
        train_in = 0;

        repeat(3) @(negedge clk);

        train_out = 1;

        @(negedge clk);
        train_out = 0;

        repeat(3) @(negedge clk);

        // TEST 2: Pedestrian detection
        $display("TEST 2: PEDESTRIAN DETECTION");

        train_in = 1;

        @(negedge clk);
        train_in = 0;

        pedestrian_detected = 1;

        repeat(3) @(negedge clk);

        pedestrian_detected = 0;

        repeat(2) @(negedge clk);

        train_out = 1;

        @(negedge clk);
        train_out = 0;

        repeat(3) @(negedge clk);

        // TEST 3: Obstacle detection
        $display("TEST 3: OBSTACLE DETECTION");

        train_in = 1;

        @(negedge clk);
        train_in = 0;

        repeat(3) @(negedge clk);

        obstacle_detected = 1;

        repeat(3) @(negedge clk);

        train_out = 1;

        @(negedge clk);
        train_out = 0;

        obstacle_detected = 0;

        repeat(3) @(negedge clk);

        $display("SIMULATION COMPLETED");

        $finish;

    end

    initial begin

        $monitor(
            "TIME=%0t | IN=%b | OUT=%b | PRESENT=%b | BARRIER=%b | WARNING=%b | EMERGENCY=%b",
            $time,
            train_in,
            train_out,
            DUT.train_present,
            barrier,
            warning_signal,
            emergency_alert
        );

    end

endmodule

