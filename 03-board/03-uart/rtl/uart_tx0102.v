`timescale 1ns/1ps

module uart_tx0102 #(parameter CLOCK_HZ=50000000,BAUD=115200)(
 input clk,rst,input [7:0] data,input valid,output ready,output reg tx);
localparam DIV=(CLOCK_HZ+BAUD/2)/BAUD;
reg [31:0] count;reg [3:0] bitno;reg [9:0] frame;reg busy;
assign ready=!busy;
always @(posedge clk or posedge rst) begin
 if(rst) begin count<=0;bitno<=0;frame<=10'h3ff;busy<=0;tx<=1;end
 else if(!busy) begin
  tx<=1;
  if(valid) begin frame<={1'b1,data,1'b0};tx<=0;busy<=1;count<=DIV-1;bitno<=0;end
 end else if(count!=0) count<=count-1'b1;
 else begin
  count<=DIV-1;
  if(bitno==9) begin busy<=0;tx<=1;end
  else begin frame<={1'b1,frame[9:1]};tx<=frame[1];bitno<=bitno+1'b1;end
 end
end
endmodule
