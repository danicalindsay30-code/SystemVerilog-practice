`timescale 1ns / 1ps

module Fsm1(input logic clk,
            input logic areset, //asynchronous reset to state B
            input logic in, 
            output logic out);
            
      //Moore state machine: output only dependent on current state
      parameter A=0, B=1 ;// store the outputs of each state
      reg state, next_state;
      
      always_comb begin 
      //state transition logic 
      end
      
      always_ff @(posedge clk or  posedge areset) begin
            //always ff with asynchronous reset
            if (areset) begin 
               next_state <= 
            end 
      end 
endmodule
