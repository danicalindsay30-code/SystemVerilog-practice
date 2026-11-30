`timescale 1ns / 1ps


module mealy(input logic clk, aresetn,x,
             output logic z );
       typedef enum logic [1:0] {s0,s1,s2} state_t; 
       
       state_t present_state,next_state;
       
       
       //sequential log 
       always_ff @(posedge clk or posedge aresetn) begin
          if (aresetn == 0) present_state <= s0;
          else present_state <= next_state;
       end
       
       //combinational log
       always_comb begin 
          next_state = present_state;
          case (present_state)
               s0 : next_state =  x? s1 : s0;
               s1 : next_state = x? s1 : s2;
               s2 :next_state =  x? s1 : s0;
               default : next_state = s0;
           endcase
       end
       //output logic 
       assign z = (present_state == s2) && x 
endmodule
