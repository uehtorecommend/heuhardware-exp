`timescale 1ns/1ps

module micro_decode0102(input [23:0] word,
 output [3:0] s,output m,cn,we,sw_b,ram_b,led_b,
 output ldri,lddr1,lddr2,ldir,load,ldar,
 output r0_b,r1_b,r2_b,she_b,alu_b,pc_b,ldpc,
 output [3:0] p);
assign s=word[23:20]; assign m=word[19];
assign cn=word[18]; assign we=word[17];
assign sw_b=word[16:15]==0; assign ram_b=word[16:15]==1;
assign led_b=word[16:15]==2;
assign ldri=word[14:12]==1; assign lddr1=word[14:12]==2;
assign lddr2=word[14:12]==3; assign ldir=word[14:12]==4;
assign load=word[14:12]==5; assign ldar=word[14:12]==6;
assign r0_b=word[11:9]==1; assign r1_b=word[11:9]==2;
assign r2_b=word[11:9]==3; assign she_b=word[11:9]==4;
assign alu_b=word[11:9]==5; assign pc_b=word[11:9]==6;
assign p[0]=word[8:6]==1; assign p[1]=word[8:6]==2;
assign p[2]=word[8:6]==3; assign p[3]=word[8:6]==4;
assign ldpc=word[8:6]==6;
endmodule
