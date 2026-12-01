`timescale 1ns / 1ps


module fifo_synch1_tb();
//create tb module 

logic clk_tb, rst_tb, wr_en_tb, rd_en_tb;
logic [7:0] din_tb;
parameter WIDTH = 8;
parameter DEPTH = 8;

//instantiate the dut 
fifo_synch1 dut(.clk(clk_tb),
                .rst(rst_tb),
                .wr_en(wr_en_tb),
                .rd_en(rd_en_tb),
                .din(din_tb));
                
 //clock generation 
 initial begin
 clk_tb = 0;
 forever clk_tb = ~clk_tb;
 end
 
 //queue model 
 //edge test case 1 write and read same cycle
 //case 2: write wrap around
 //case 3: write when full
 //case 4: read when empty 
 
 logic [WIDTH-1:0] pattern;
 
 //generate input stimuli 
 initial begin
 //Reset: start every input at a known value 
 rst_tb = 1; wr_en_tb =0; rd_en_tb =0;din_tb = 0;
 
 repeat (2) @(negedge clk_tb );
 rst_tb = 0;
 
//fill it always apply inputs on negedge 
repeat (DEPTH+1) begin 
@(negedge clk_tb); 
wr_en_tb = 1;
din_tb = $urandom_range(255,0);
end 
@(negedge clk_tb);
wr_en_tb = 0;

//case 2 : read when empty 

repeat(DEPTH+1) begin
@(negedge clk_tb);
rd_en_tb = 1;
din_tb = $urandom_range(255,0); 
end 

//ranodm 
repeat (500) begin 
@(negedge clk_tb);
wr_en_tb = $urandom_range(1,0);
rd_en_tb = $urandom_range(1,0);
din_tb = $urandom_range(255,0);

end 


 end
endmodule
