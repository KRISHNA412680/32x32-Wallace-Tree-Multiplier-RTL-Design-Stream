module multiplier8(a,b,p);
input [7:0]a,b;
output [15:0]p;
parameter c=1'b0;
wire [7:0] p1,p2,p3,p4,j,k,s1,s2,s4;
wire c1,c2,c3,c4,s3;

multiplier4bit m1(a[3:0],b[3:0],p1);
multiplier4bit m2(a[3:0],b[7:4],p2);
multiplier4bit m3(a[7:4],b[3:0],p3);
multiplier4bit m4(a[7:4],b[7:4],p4);
assign k={4'b0000,p1[7:4]};
rca8 rc1(p2,p3,c,s1,c1);
rca8 rc2(s1,k,c,s2,c2);
ha ha1(s3,c3,c1,c2);
assign j={2'b00,c3,s3,s2[7:4]};
rca8 rc3(p4,j,c,s4,c4);
assign p={s4,s2[3:0],p1[3:0]};
endmodule

