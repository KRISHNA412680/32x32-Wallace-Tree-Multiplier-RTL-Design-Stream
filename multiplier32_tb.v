`include "ha.v"
`include "faa.v"
`include "rca16bit.v"
`include "rca32.v"
`include "rca8.v"
`include "multiplier8.v"
`include "multiplier4bit.v"
`include "multiplier16.v"
`include "multiplier32.v"

module multiplier32_tb;
reg [31:0]a_tb,b_tb;
wire [63:0]p_tb;
multiplier32 mul32(.a(a_tb),.b(b_tb),.p(p_tb));
initial
begin
$display("#################");
repeat(10)
begin
{a_tb,b_tb}=$random();
#10;
$display("a=%0d\tb=%0d\tp=%0d\t",a_tb,b_tb,p_tb);
end
$display("##################");
end
initial
begin
$fsdbDumpfile("multiplier32.fsdb");
$fsdbDumpvars(0,multiplier32_tb);
end
endmodule
