module fsm_controller (input clk,input reset,input train_in,
                      	input train_present,input hazard_present,
                       
                       output reg barrier,output reg warning_signal,
                       output reg emergency_alert);

    parameter IDLE              = 3'b000,
              TRAIN_APPROACHING = 3'b001,
              BARRIER_CLOSING   = 3'b010,
              TRAIN_PASSING     = 3'b011,
              BARRIER_OPENING   = 3'b100,
              EMERGENCY         = 3'b101;

    reg [2:0] current_state, next_state;

    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;

        else
            current_state <= next_state;
    end

    always @(*) begin
        next_state = current_state;
        case (current_state)
            IDLE: begin
                if (train_in)
                    next_state = TRAIN_APPROACHING;
            end

            TRAIN_APPROACHING: begin
                if (hazard_present)
                    next_state = EMERGENCY;

                else
                    next_state = BARRIER_CLOSING;
            end

            BARRIER_CLOSING: begin
                if (hazard_present)
                    next_state = EMERGENCY;

                else
                    next_state = TRAIN_PASSING;
            end

            TRAIN_PASSING: begin
                if (hazard_present)
                    next_state = EMERGENCY;

                else if (!train_present)
                    next_state = BARRIER_OPENING;
            end

            BARRIER_OPENING: begin
                if (hazard_present || train_present || train_in)
                    next_state = EMERGENCY;

                else
                    next_state = IDLE;
            end

            EMERGENCY: begin
                if (!hazard_present) begin

                    if (train_present)
                        next_state = TRAIN_PASSING;

                    else
                        next_state = BARRIER_OPENING;

                end
            end

            default: next_state = IDLE;

        endcase
    end

    always @(*) begin

        barrier = 0;
        warning_signal = 0;
        emergency_alert = 0;

        case (current_state)

            IDLE: begin
            end

            TRAIN_APPROACHING: begin
                warning_signal = 1;
            end

            BARRIER_CLOSING: begin
                barrier = 1;
                warning_signal = 1;
            end

            TRAIN_PASSING: begin
                barrier = 1;
                warning_signal = 1;
            end

            BARRIER_OPENING: begin
                warning_signal = 1;
            end

            EMERGENCY: begin
                barrier = 1;
                warning_signal = 1;
                emergency_alert = 1;
            end

            default: begin
                barrier = 1;
                warning_signal = 1;
                emergency_alert = 1;
            end

        endcase
    end

endmodule
