module round_robin_arbiter(input  logic       clk,
                           input  logic       rst,
                           input  logic [3:0] req,
                           output logic [3:0] grant);   // one-hot

    logic [1:0] ptr;      // who has top priority this cycle
    logic [1:0] idx;      // which requester we're checking
    logic [1:0] winner;   // who got the grant
    logic       found;

    // PIECE 1: who wins this cycle (combinational)
    always_comb begin
        grant  = 4'b0000;           // defaults EVERY time
        found  = 1'b0;
        winner = ptr;
        for (int i =0; i<4;i++) begin 
             idx = ptr + i[1:0]; //2 bit add wraps 3+1 = 0
             if (req[idx] && !found) begin 
                found = 1'b1;
                winner = idx;
                grant[idx] = 1'b1;
         end
                
             end 
        end 
        //sequential: updates the ranking 
        always_ff @(posedge clk) begin 
          if (rst) ptr = 2'b0;
          else ptr = winner + 1'b1;    
        end
 
 endmodule