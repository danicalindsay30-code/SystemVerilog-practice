`timescale 1ns / 1ps

module fifo_synch1#(parameter WIDTH = 8, 
                    parameter DEPTH = 8)
                    (input logic clk,
                     input logic rst,
                     input logic wr_en,
                     input logic rd_en,
                     input logic [WIDTH-1:0] din,
                     output logic [WIDTH-1:0] dout,
                     output logic full,empty);
                     
      localparam AW = $clog2(DEPTH); // the address with which in this case
                                    // log2(8) = 3 
      //internal storag
      logic [WIDTH-1:0] mem [DEPTH] ;
      //creates the memory which is 8 elements each 8 bits
      

      
      //pointers aw+1 for a wrap  bit 
      logic [AW:0] wr_ptr;
      logic [AW:0] rd_ptr;
      
  
     
      //fifo staus 
      assign empty = (wr_ptr == rd_ptr);
      assign full = (wr_ptr[AW-1:0] == rd_ptr[AW-1:0]) && (wr_ptr[AW] != rd_ptr[AW]);
      
     //sequential logic  
      always_ff @(posedge clk) begin 
          if (rst) begin
              wr_ptr <='0;
              rd_ptr <= '0;
          end 
          else begin 
               if (wr_en && !full) begin 
                   mem[wr_ptr[AW-1:0]] <= din;
                   wr_ptr <= wr_ptr + 1'b1;
               end 
               if (rd_en && !empty) begin
                   dout <= mem[rd_ptr[AW-1:0]];
                   rd_ptr <= rd_ptr + 1'b1;
                   end
               end 
      end 
endmodule
