`timescale 1ns / 1ps

module Fsm1(input logic clk,
            input logic areset, //asynchronous reset to state B
            input logic in, 
            output logic out);
            
      //Moore state machine: output only dependent on current state
       //enumerated creates state variable and the types of variable
       enum {a,b }present_state, next_state;
      // sequential logic: which registers store current state of the circuit
      always_ff @(posedge clk or posedge areset) begin 
           if (areset) present_state <= b;
           else present_state <= next_state;
      end 
      //combinational logic: controls the state transition logic
      
      always_comb begin
         present_state = next_state;
         case (present_state)
              b: if (in) next_state = b;
                 else  next_state = a;
              a: if (in) next_state = a;
                 else next_state = b;
              default: next_state = b; //wasnt sure on this decided this as the default 
          endcase
         
     end 
     //output logic 
     assign out = (present_state == b )
endmodule
