`timescale 1ns/1ps
module micro_controller_board0102(input CLK1,S0,RST1,RST2,SWB,SWA,FC,FZ,input [5:0] I,output [7:0] uaddr,output [23:0] M);
reg [1:0] phase;reg active;wire [5:0] executing,address;assign uaddr={2'b00,address};
wire [3:0] t=active?(4'b0001<<phase):4'b0000;
always @(posedge CLK1 or negedge RST1) begin
 if(!RST1)begin phase<=0;active<=1;end
 else if(active)begin
  if(phase==3)begin phase<=0;active<=S0;end
  else phase<=phase+1'b1;
 end
end
micro_controller0102 core(CLK1,RST2,t,{I,2'b00},SWB,SWA,FC,FZ,address,executing,M);
endmodule
