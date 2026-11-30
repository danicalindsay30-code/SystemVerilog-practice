`timescale 1ns / 1ps

module fsm_example_2(input logic clk,reset,in_1
                     output logic q );
                     
       //enumaration to create the state variable and the types 
       enum{s0,s1,s2}present_state, next_state;
       
       //sequential logic: hold the current state of the state machine 
       //asynchronous reset
       always_ff @(posedge clk or posedge reset) begin 
          if (reset) present_state <= s0;
          else present_state <= next_state;
         end
        
        //combinational logic: represents the state transitions 
        
        always_comb begin
           case (present_state) 
                s0: next_state = s1;
                s1: next_state = s2;
                s2: if (in_1)
                       next_state = s0 ;
                   else 
                       next_state = s1;
           endcase
        end
        
        //output logic
        assign q = (present_state == s0)  
endmodule
