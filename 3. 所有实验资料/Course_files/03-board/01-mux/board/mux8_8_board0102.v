`timescale 1ns/1ps
module mux8_8_board0102(input clock,reset,write_en,input [2:0] sel,input [7:0] data,output [7:0] q);
reg [7:0] bank[0:7]; integer i;
always @(posedge clock or posedge reset) begin
 if(reset)for(i=0;i<8;i=i+1)bank[i]<=0;
 else if(write_en)bank[sel]<=data;
end
mux8_80102 core(bank[0],bank[1],bank[2],bank[3],bank[4],bank[5],bank[6],bank[7],sel,q);
endmodule
