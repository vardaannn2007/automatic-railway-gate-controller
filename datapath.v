module datapath (input clk,input reset,input train_in,input train_out,
                 input pedestrian_detected,input obstacle_detected,
                 output reg train_present,output reg hazard_present);

    always @(posedge clk or posedge reset) 
      begin
        if (reset)
            train_present <= 0;
        else 
          begin
            if (train_in && !train_out)
                train_present <= 1;
            else if (train_out)
                train_present <= 0;
          end
      end

    always @(posedge clk or posedge reset) 
      begin
        if (reset)
            hazard_present <= 0;
        else
            hazard_present <= pedestrian_detected || obstacle_detected;
      end
endmodule


