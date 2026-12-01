`timescale 1ns / 1ps

module synch_fifo#(parameter WIDTH= 8, 
                   parameter DEPTH = 4)
                 (input logic clk,rst,wr_en,rd_en,
                  input logic [WIDTH-1:0]     din,               
                  output logic [WIDTH-1:0]dout,
                  output logic full, empty);
                   
    localparam AW = $clog2(DEPTH); //address bits calculates using log 2
    //thats why depth must always be power of 2
    
    //internal storage
    logic [WIDTH-1:0] mem [DEPTH]; //depth slots, each width bits 
    logic [AW:0] wr_ptr, rd_ptr; //AW+1 the extra bit for the number of loops:wrap bit 
    //fifo status 
    assign empty = (wr_ptr == rd_ptr);
    assign full =(wr_ptr[AW-1:0] == rd_ptr[AW-1:0]) && (wr_ptr[AW] != rd_ptr[AW]);
    
    //sequential logic 
    always_ff @(posedge clk) begin 
       if  (rst) begin 
            wr_ptr <= 0;
            rd_ptr <=0;
            for (int i =0 ; i<DEPTH; i++)
                 mem[i] <= '0;
            end 
       else begin 
            if (wr_en && !full) begin
               mem[wr_ptr[AW-1:0]] <= din;
               wr_ptr <= wr_ptr + 1'b1;
            end
            if (rd_en && !empty) begin 
                 dout <= mem[rd_ptr[AW-1:0]];
                 rd_ptr <= rd_ptr + 1'b1 ;
            end 
       end 
    end
endmodule
