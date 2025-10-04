`include "ha.v"
`include "faa.v"
`include "rca16bit.v"
`include "rca8.v"
`include "multiplier8.v"
`include "multiplier4bit.v"
`include "multiplier16.v"


module multiplier16_tb;
reg [15:0]a_tb,b_tb;
wire [31:0]p_tb;
multiplier16 mul16(.a(a_tb),.b(b_tb),.p(p_tb));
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
$fsdbDumpfile("multiplier16.fsdb");
$fsdbDumpvars(0,multiplier16_tb);
end
endmodule
