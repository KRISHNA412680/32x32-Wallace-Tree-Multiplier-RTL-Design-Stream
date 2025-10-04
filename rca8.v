module rca8(a,b,c,sum,cout);
input [7:0]a,b;
input c;
output [7:0] sum;
output cout;
wire [7:0]carry;
faa fa1(a[0],b[0],c,sum[0],carry[0]);
faa fa2(a[1],b[1],carry[0],sum[1],carry[1]);
faa fa3(a[2],b[2],carry[1],sum[2],carry[2]);
faa fa4(a[3],b[3],carry[2],sum[3],carry[3]);
faa fa5(a[4],b[4],carry[3],sum[4],carry[4]);
faa fa6(a[5],b[5],carry[4],sum[5],carry[5]);
faa fa7(a[6],b[6],carry[5],sum[6],carry[6]);
faa fa8(a[7],b[7],carry[6],sum[7],carry[7]);
assign cout=carry[7];
endmodule
