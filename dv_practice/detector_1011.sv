`timescale 1ns/1ps

module moore_1011 (input logic clk,
                  input logic rst,
                  input logic din,
                  output logic found);
        
        //create the type state_t that
        typedef enum logic [2:0] {s0,s1,s10,s101,s1011} state_t;
        //here we define the names of the states
        state_t present_state, next_state;

        //sequential logic: stores the state of teh system in a register
        always_ff @(posedge clk) begin 
            if (rst ) present_state <= s0;
            else present_state <= next_state; 
        end 

        //combinational logic: handles state transition logic 

        always_comb begin
            next_state = present_state;
            case (present_state )
                 s0 : next_state = (din) ? s1 : s0;
                 s1 : next_state = (din) ? s1: s10;
                 s10 : next_state = (din) ? s101 : s0;
                 s101: next_state =  (din) ? s1011: s10;
                 s1011: next_state = (din) ? s1 : s10;
                 default: next_state = s0;
            endcase 
        end

        //output logic 
        assign found = (present_state == s1011);
endmodule


