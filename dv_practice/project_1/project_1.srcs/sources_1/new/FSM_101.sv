`timescale 1ns / 1ps

module FSM_101(input logic clk, aresetn, x,
               output logic z );
               
       //enumerate create the type state_t and the different variables
       typedef enum {s0,s1,s2} state_t;
       state_t present_state, next_state;
endmodule

