module multiplier4bit (
    input  [3:0] a, b,
    output [7:0] p
);
wire a0b0, a0b1, a0b2, a0b3;
wire a1b0, a1b1, a1b2, a1b3;
wire a2b0, a2b1, a2b2, a2b3;
wire a3b0, a3b1, a3b2, a3b3;
assign a0b0 = a[0] & b[0];
assign a0b1 = a[0] & b[1];
assign a0b2 = a[0] & b[2];
assign a0b3 = a[0] & b[3];
assign a1b0 = a[1] & b[0];
assign a1b1 = a[1] & b[1];
assign a1b2 = a[1] & b[2];
assign a1b3 = a[1] & b[3];
assign a2b0 = a[2] & b[0];
assign a2b1 = a[2] & b[1];
assign a2b2 = a[2] & b[2];
assign a2b3 = a[2] & b[3];
assign a3b0 = a[3] & b[0];
assign a3b1 = a[3] & b[1];
assign a3b2 = a[3] & b[2];
assign a3b3 = a[3] & b[3];
wire s0,s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11;
wire c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11;
assign p[0]=a0b0;
ha ha1(s0,c0,a2b1,a3b0);
ha ha2(s1,c1,a2b2,a3b1);
ha ha3(s3,c3,a1b1,a2b0);
ha ha4(s2,c2,a0b1,a1b0);
assign p[1]=s2;
faa fa1(a0b3,a1b2,s0,s4,c4);
faa fa2(a1b3,s1,c0,s5,c5);
faa fa3(a2b3,a3b2,c1,s6,c6);
faa fa4(a0b2,s3,c2,s7,c7);
faa fa5(c3,s4,c7,s8,c8);
faa fa6(c4,s5,c8,s9,c9);
faa fa7(c5,s6,c9,s10,c10);
faa fa8(c6,a3b3,c10,s11,c11);

assign p[2]=s7;
assign p[3]=s8;
assign p[4]=s9;
assign p[5]=s10;
assign p[6]=s11;
assign p[7]=c11;
endmodule
