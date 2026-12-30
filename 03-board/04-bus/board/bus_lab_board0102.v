`timescale 1ns/1ps
module bus_lab_board0102(input clock,input [1:0] sel,input [2:0] command,input [7:0] data,input view_n,output [31:0] display);
wire [7:0] ar,r1,r2,ir,led,bus,ram_q;
wire reset=(command==7);
bus_lab0102 core(clock,reset,data,sel,command==0,command==1,command==2,command==3,command==4,command==5,command==6,ar,r1,r2,ir,led,bus,ram_q);
assign display=view_n?{r1,led,ar,bus}:{r2,ir,ram_q,bus};
endmodule
