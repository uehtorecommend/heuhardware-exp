`timescale 1ns/1ps

module timing40102(input clk,rst,tick,continuous,step,
 output [3:0] t,output reg busy,output reg [1:0] phase);
reg step_d,pending;
wire request=step&&!step_d;
assign t=busy&&tick ? (4'b0001<<phase):4'b0000;
always @(posedge clk or posedge rst) begin
 if(rst) begin busy<=0;phase<=0;step_d<=0;pending<=0;end
 else begin
  step_d<=step;
  if(request) pending<=1;
  if(tick) begin
   if(!busy) begin
    if(continuous||pending||request) begin busy<=1;phase<=0;pending<=0;end
   end else if(phase==3) begin
    phase<=0;
    busy<=continuous||pending||request;
    pending<=0;
   end else phase<=phase+1'b1;
  end
 end
end
endmodule
