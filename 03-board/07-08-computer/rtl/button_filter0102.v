`timescale 1ns/1ps

module button_filter0102 #(parameter CYCLES=500000)(
 input clk,rst,button,output reg level,output reg pulse);
reg [1:0] sync;reg [31:0] count;
always @(posedge clk or posedge rst) begin
 if(rst) begin sync<=0;count<=0;level<=0;pulse<=0;end
 else begin
  sync<={sync[0],button};pulse<=0;
  if(sync[1]==level)count<=0;
  else if(count==CYCLES-1)begin level<=sync[1];pulse<=sync[1];count<=0;end
  else count<=count+1'b1;
 end
end
endmodule
