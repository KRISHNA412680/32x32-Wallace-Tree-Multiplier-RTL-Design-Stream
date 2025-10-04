module multiplier16(a,b,p);
input [15:0]a,b;
output [31:0]p;
parameter c=1'b0;
wire [15:0] p1,p2,p3,p4,j,k,s1,s2,s4;
wire c1,c2,c3,c4,s3;

multiplier8 m1(a[7:0],b[7:0],p1);
multiplier8 m2(a[7:0],b[15:8],p2);
multiplier8 m3(a[15:8],b[7:0],p3);
multiplier8 m4(a[15:8],b[15:8],p4);
assign k={8'b00000000,p1[15:8]};
rca16bit rc1(p2,p3,c,s1,c1);
rca16bit rc2(s1,k,c,s2,c2);
ha ha1(s3,c3,c1,c2);
assign j={6'b000000,c3,s3,s2[15:8]};
rca16bit rc3(p4,j,c,s4,c4);
assign p={s4,s2[7:0],p1[7:0]};
endmodule
