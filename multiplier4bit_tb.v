`include "ha.v"
`include "faa.v"
`include "multiplier4bit.v"

module multiplier4bit_tb;
reg [3:0]a_tb,b_tb;
wire [7:0]p_tb;
multiplier4bit mu41(.a(a_tb),.b(b_tb),.p(p_tb));
initial begin
$display("###");
repeat(10) begin
{a_tb,b_tb}=$random();
#5;
$display("a=%0d\tb=%0d\tp=%0d\t",a_tb,b_tb,p_tb);
end
$display("###");
end
initial begin
$fsdbDumpfile("multiplier4bit.fsdb");
$fsdbDumpvars(0,multiplier4bit_tb);
end
endmodule
