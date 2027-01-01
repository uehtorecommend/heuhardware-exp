`timescale 1ns/1ps

module PC_AR0102(input clk,rst,ld_ar,pc_b,pc_inc,pc_load,
 input [7:0] bus,output reg [7:0] pc,ar);
always @(posedge clk or posedge rst) begin
 if(rst) begin pc<=0;ar<=0;end
 else begin
  if(ld_ar) ar<=pc_b?pc:bus;
  if(pc_load) pc<=bus;
  else if(pc_inc) pc<=pc+8'd1;
 end
end
endmodule
