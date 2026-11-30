`timescale 1ns / 1ps

module fsm_example_1(input logic clk, reset,
                     output logic q);
        enum {s0,s1,s2} present_state, next_state;
        
        //state register
        //the registers must store the state of the system
        always_ff @(posedge clk)begin 
           if (reset) present_state <= s0;
           else present_state <= next_state;
        end 
        
        //comninational: handles the next state logic
        always_comb begin 
           case (present_state) // Moore is dependent only on the present state 
                s0 : next_state = s1;
                s1 : next_state = s2;
                s2 : next_state = s0;
                default : next_state = s0;
           endcase
        end 
        
        //output logic
        assign q= (present_state == s0);
endmodule
