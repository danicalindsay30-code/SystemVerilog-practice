`timescale 1ns / 1ps

module fsm2(input logic clk, areset, j,k
            output logic out
    );
    
    //use enumerate to create a variable type and state the variations of them and name them
    enum {off, on} present_state, next_state;
    
    //sequential logic: stores the current state in a register
    always_ff @(posedge clk or posedge areset ) begin 
        if (areset) present_state <= off;
        else present_state <= next_state;
    end 
    
    //combinational logic controls state transitions
    
    always_comb begin
        present_state = next_state;//cant remember the reason please remind me
        
        case (present_state)
             off: if (j) next_state = on;
                  else next_state = off;
             on: if (k) next_state = off;
                 else   next_state = on; 
             default: next_state  = off;
        endcase
     end
     
     //output logic 
     assign out = (present_state == on);
endmodule

