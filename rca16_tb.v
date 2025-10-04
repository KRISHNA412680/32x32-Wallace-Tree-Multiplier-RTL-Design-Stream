`include "rca16.v"
`include "faa.v"

module rca16_tb;
reg [15:0] a_tb,b_tb;
reg c_tb;
wire [15:0] sum_tb,carry_tb;
rca16 faa1(.a(a_tb),.b(b_tb),.c(c_tb),.sum(sum_tb),.carry(carry_tb));
initial begin
$display("###");
repeat(10) begin
{a_tb,b_tb,c_tb}=$random();
#5;
$display("a=%0d\tb=%0d\tc=%0d\tsum=%0d\tcout=%0d\t",a_tb,b_tb,c_tb,sum_tb,carry_tb);
end
$display("###");
end
initial begin
$fsdbDumpfile("rca16.fsdb");
$fsdbDumpvars(0,rca16_tb);
end
endmodule

