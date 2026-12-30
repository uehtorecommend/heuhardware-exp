`timescale 1ns/1ps

module uart_rx0102 #(parameter CLOCK_HZ=50000000,BAUD=115200)(
 input clk,rst,rx,output reg [7:0] data,output reg valid,frame_error);
localparam DIV=(CLOCK_HZ+BAUD/2)/BAUD;
reg rx_meta,rx_sync;reg [31:0] count;reg [1:0] state;
reg [2:0] bitno;reg [7:0] shift;
always @(posedge clk or posedge rst) begin
 if(rst) begin rx_meta<=1;rx_sync<=1;end
 else begin rx_meta<=rx;rx_sync<=rx_meta;end
end
always @(posedge clk or posedge rst) begin
 if(rst) begin state<=0;count<=0;bitno<=0;shift<=0;data<=0;valid<=0;frame_error<=0;end
 else begin
  valid<=0;frame_error<=0;
  case(state)
   0:if(!rx_sync) begin count<=DIV/2-1;state<=1;end
   1:if(count!=0) count<=count-1'b1;
     else if(rx_sync) state<=0;
     else begin count<=DIV-1;bitno<=0;state<=2;end
   2:if(count!=0) count<=count-1'b1;
     else begin
      shift[bitno]<=rx_sync;count<=DIV-1;
      if(bitno==7) state<=3;else bitno<=bitno+1'b1;
     end
   3:if(count!=0) count<=count-1'b1;
     else begin
      state<=0;
      if(rx_sync) begin data<=shift;valid<=1;end
      else frame_error<=1;
     end
  endcase
 end
end
endmodule
