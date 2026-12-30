`timescale 1ns/1ps

module computer_core0102 #(parameter SHIFT=0)(
 input clk,rst,tick,continuous,step,swb,swa,input [7:0] d0,
 output [7:0] bus,output reg [7:0] led,output reg out_valid,
 output [7:0] pc,ar,output reg [7:0] ir,
 output [5:0] uaddr,exec_uaddr,output [23:0] word,output [3:0] t,
 output [7:0] r0,r1,r2,output reg fc,fz);
wire busy;wire [1:0] phase;
timing40102 timing(clk,rst,tick,continuous,step,t,busy,phase);
micro_controller0102 #(.SHIFT(SHIFT)) ctrl(clk,rst,t,ir,swb,swa,fc,fz,uaddr,exec_uaddr,word);
wire [3:0] s,p;
wire m,cn,we,sw_b,ram_b,led_b,ldri,lddr1,lddr2,ldir,load,ldar;
wire r0_b,r1_b,r2_b,she_b,alu_b,pc_b,ldpc;
micro_decode0102 decode(word,s,m,cn,we,sw_b,ram_b,led_b,ldri,lddr1,lddr2,
 ldir,load,ldar,r0_b,r1_b,r2_b,she_b,alu_b,pc_b,ldpc,p);
reg [7:0] regs[0:2],dr1,dr2,ram_q;
reg [7:0] ram[0:255];
wire [7:0] alu_f,shift_q;
wire alu_c,alu_cn,eq,shift_c;
alu181_80102 alu(dr1,dr2,s,m,cn,alu_f,alu_c,alu_cn,eq);
shift80102 shift_unit(clk,rst,t[2]&&(SHIFT!=0)&&(s>=1)&&(s<=3),m,fc,s[1:0],bus,shift_q,shift_c);
wire [7:0] ri=(ir[1:0]==0)?regs[0]:(ir[1:0]==1)?regs[1]:
              (ir[1:0]==2)?regs[2]:8'h00;

assign bus=sw_b?d0:alu_b?alu_f:ram_b?ram_q:pc_b?pc:
           she_b&&SHIFT?shift_q:r0_b?ri:r1_b?regs[1]:r2_b?regs[2]:8'h00;
PC_AR0102 address_unit(clk,rst,t[3]&&ldar,pc_b,t[3]&&ldpc,t[3]&&load,bus,pc,ar);
assign r0=regs[0];assign r1=regs[1];assign r2=regs[2];
always @(posedge clk) begin
 if(!rst && t[1]) begin
  ram_q<=ram[ar];
  if(we) ram[ar]<=bus;
 end
end
always @(posedge clk or posedge rst) begin
 if(rst) begin
  ir<=0;dr1<=0;dr2<=0;led<=0;out_valid<=0;fc<=0;fz<=0;
  regs[0]<=0;regs[1]<=0;regs[2]<=0;
 end else begin
  out_valid<=0;
  if(t[2]) begin
   if(ldir) ir<=bus;
   if(lddr1) dr1<=bus;
   if(lddr2) dr2<=bus;
   if(SHIFT&&(s==1||s==2))
     fc<=(s[1:0]==1)?shift_q[7]:shift_q[0];
  end
  if(t[3]) begin
   if(ldri && ir[1:0]!=3) begin regs[ir[1:0]]<=bus;fz<=(bus==0);end
   if(ldri&&alu_b&&!m) fc<=alu_c;
   if(led_b) begin led<=bus;out_valid<=1;end
  end
 end
end
endmodule
