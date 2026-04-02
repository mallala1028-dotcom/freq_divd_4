//f/4 freq_divd//
module freq_divd(input clk,rst,output reg clkout);
reg[1:0]count;
always @(posedge clk)
begin
if(rst)begin
clkout<=0;
count<=0;
end
else begin
count<=count+1;
end
 if(count==3)
clkout<=~clkout;
end
endmodule

//test_bench_freq_4//
module tb_freq_divd;
reg clk;
reg rst;
wire clkout;
freq_divd dut(.*);
always #50 clk=~clk;
initial begin
clk=1'b0;
rst=1'b1;
#100 rst=1'b0;
end
endmodule
