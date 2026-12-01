`timescale 1ns / 1ps
//unit = 1ns , precision = 1ps so delay rounded to 1ps


module round_robin_arbiter_tb();
//istantiate the testbench model

//define the testbench logic signals that will drive our dut ports 
logic clk_tb, rst_tb;
logic [3:0] req_tb, grant_tb;
//instantiate the dut and connect the dut ports to tb signals 
round_robin_arbiter dut(.clk(clk_tb),.rst(rst_tb),.req(req_tb),.grant(grant_tb));


//generate clock signal
//initial is a something i forgot but it means to start this as soon as the module starts
initial begin
clk_tb =0;
forever #10 clk_tb = ~clk_tb;
//generates a 20ns clock period
end

logic [3:0] pattern1 = 4'b1111;
logic [3:0] pattern2 = 4'b0000;
logic [3:0] pattern3 = 4'b0011;
logic [3:0] pattern4 = 4'b0011;
logic [3:0] rand_pattern;
//edge cases all request, no orequest, priority move check
//generate input stimuli //self checking test bench
initial begin
//edge cases 
@(posedge clk_tb)
req = pattern1;


@(posedge clk_tb)
req = pattern2;


@(posedge clk_tb)
req = pattern3;

@(posedge clk_tb)
req_tb = pattern1;

//generate random stimuli
repeat(20)
rand_pattern = $urandom_range(15,0);
req_tb = rand_pattern;


//self_checking
end  

$monitor("time = %0t, req = %0b, grant = %b" $time,)
endmodule
