`timescale 1ns/1ps

module micro_controller0102 #(parameter SHIFT=0)(
 input clk,rst,input [3:0] t,input [7:0] ir,input swb,swa,fc,fz,
 output reg [5:0] uaddr,exec_uaddr,output reg [23:0] word);
reg [23:0] rom[0:63];
wire [3:0] p;
wire [5:0] mask;
assign p={(word[8:6]==4),(word[8:6]==3),(word[8:6]==2),(word[8:6]==1)};
micro_branch0102 branch(p,ir,swb,swa,fc,fz,mask);
initial begin
 if(SHIFT) $readmemh("mem/ucode_shift64.mem",rom);
 else $readmemh("mem/ucode.mem",rom);
end
always @(posedge clk or posedge rst) begin
 if(rst) begin uaddr<=0;exec_uaddr<=0;word<=24'h018000;end
 else begin
  if(t[0]) begin word<=rom[uaddr];exec_uaddr<=uaddr;end
  if(t[1]) uaddr<=word[5:0];
  if(t[3]) uaddr<=uaddr|mask;
 end
end
endmodule
