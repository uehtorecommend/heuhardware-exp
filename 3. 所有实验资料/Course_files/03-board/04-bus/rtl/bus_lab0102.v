`timescale 1ns/1ps

module bus_lab0102(input clk,rst,input [7:0] key,input [1:0] sel,
 input ld_ar,ld_r1,ld_r2,ld_ir,ld_led,read_en,write_en,
 output reg [7:0] ar,r1,r2,ir,led,output reg [7:0] bus,
 output reg [7:0] ram_q);
reg [7:0] mem[0:255];
always @* case(sel)
  0:bus=key; 1:bus=r1; 2:bus=r2; 3:bus=ram_q;
  default:bus=8'hxx;
endcase
always @(posedge clk) begin
 if(write_en && !rst) mem[ar]<=bus;
 if(read_en && !rst) ram_q<=mem[ar];
end
always @(posedge clk or posedge rst) begin
 if(rst) begin ar<=0;r1<=0;r2<=0;ir<=0;led<=0;end
 else begin
  if(ld_ar) ar<=bus;
  if(ld_r1) r1<=bus;
  if(ld_r2) r2<=bus;
  if(ld_ir) ir<=bus;
  if(ld_led) led<=bus;
 end
end
endmodule
