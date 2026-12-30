`timescale 1ns/1ps

module ps2_rx0102 #(parameter TIMEOUT_CYCLES=100000)(
 input clk,rst,ps2_clk,ps2_data,output reg [7:0] data,output reg valid,error);
reg [1:0] cs,ds;reg [7:0] filter;reg filtered,previous;
reg [3:0] bits;reg [7:0] shift;reg parity;
reg [31:0] timeout_count;
wire falling=previous&&!filtered;
always @(posedge clk or posedge rst) begin
 if(rst) begin cs<=3;ds<=3;filter<=8'hff;filtered<=1;previous<=1;end
 else begin
  cs<={cs[0],ps2_clk};ds<={ds[0],ps2_data};filter<={filter[6:0],cs[1]};
  if(&filter) filtered<=1;else if(~|filter) filtered<=0;
  previous<=filtered;
 end
end
always @(posedge clk or posedge rst) begin
 if(rst) begin bits<=0;shift<=0;parity<=0;data<=0;valid<=0;error<=0;timeout_count<=0;end
 else begin
  valid<=0;error<=0;
  if(falling) begin
   timeout_count<=0;
   if(bits==0) begin if(!ds[1]) bits<=1;end
   else if(bits<=8) begin shift[bits-1]<=ds[1];bits<=bits+1'b1;end
   else if(bits==9) begin parity<=ds[1];bits<=10;end
   else begin
    bits<=0;
    if(ds[1]&&((^shift)^parity)) begin data<=shift;valid<=1;end
    else error<=1;
   end
  end else if(bits!=0) begin
   if(timeout_count==TIMEOUT_CYCLES-1) begin bits<=0;timeout_count<=0;error<=1;end
   else timeout_count<=timeout_count+1'b1;
  end else timeout_count<=0;
 end
end
endmodule
