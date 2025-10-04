module multiplier32(a,b,p);
input [31:0]a,b;
output [63:0]p;
parameter c=1'b0;
wire [31:0] p1,p2,p3,p4,j,k,s1,s2,s4;
wire c1,c2,c3,c4,s3;

multiplier16 m1(a[15:0],b[15:0],p1);
multiplier16 m2(a[15:0],b[31:16],p2);
multiplier16 m3(a[31:16],b[15:0],p3);
multiplier16 m4(a[31:16],b[31:16],p4);
assign k={16'b0000000000000000,p1[31:16]};
rca32 rc1(p2,p3,c,s1,c1);
rca32 rc2(s1,k,c,s2,c2);
ha ha1(s3,c3,c1,c2);
assign j={14'b00000000000000,c3,s3,s2[31:16]};
rca32 rc3(p4,j,c,s4,c4);
assign p={s4,s2[15:0],p1[15:0]};
endmodule
