`include "ha.v"
`include "faa.v"
`include "rca8.v"
`include "multiplier8.v"
`include "multiplier4bit.v"


module multiplier8_tb;
reg [7:0]a_tb,b_tb;
wire [15:0]p_tb;
multiplier8 mul8(.a(a_tb),.b(b_tb),.p(p_tb));
initial begin
$display("###");
repeat(20) begin
{a_tb,b_tb}=$random();
#5;
$display("a=%0d\tb=%0d\tp=%0d\t",a_tb,b_tb,p_tb);
end
$display("###");
end
initial begin
$fsdbDumpfile("multiplier8.fsdb");
$fsdbDumpvars(0,multiplier8_tb);
end
endmodule
