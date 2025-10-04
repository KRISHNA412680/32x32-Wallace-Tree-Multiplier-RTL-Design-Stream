`include "rca16bit.v"
`include "faa.v"

module rca16bit_tb;
reg [15:0] a_tb,b_tb;
reg c_tb;
wire [15:0] sum_tb;
wire cout_tb;
rca16bit rca161(.a(a_tb),.b(b_tb),.c(c_tb),.sum(sum_tb),.cout(cout_tb));
initial begin
$display("###");
repeat(10) begin
{a_tb,b_tb,c_tb}=$random();
#5;
$display("a=%0d\tb=%0d\tc=%0d\tsum=%0d\tcout=%0d\t",a_tb,b_tb,c_tb,sum_tb,cout_tb);
end
$display("###");
end
initial begin
$fsdbDumpfile("rca16bit.fsdb");
$fsdbDumpvars(0,rca16bit_tb);
end
endmodule
