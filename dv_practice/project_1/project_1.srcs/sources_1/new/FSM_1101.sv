`timescale 1ns / 1ps


module FSM_1101(input logic clk,
                input logic reset, 
                input logic data,
                output logic start_shifting);
                
       typedef  enum logic [2:0] {s0,s1,s11,s110,found}state_t;
       state_t present_state, next_state;
       
       //sequential logic
       always_ff @(posedge clk) begin 
           if (reset) present_state <= s0;
           else present_state <= next_state;
       end 
       
       //combinational logic 
       always_comb begin 
       next_state = present_state;
       case (present_state)
            s0: next_state = data? s1 : s0;
            s1 : next_state = data? s11: s0;
            s11 : next_state = data? s11 : s110;
            s110: next_state = data? found : s0; 
            found: next_state = present_state;
            default: next_state = s0;
       endcase
       end 
       //output logic
       
       assign start_shifting = (present_state == found);
       
endmodule
