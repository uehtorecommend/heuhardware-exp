`timescale 1ns/1ps

module ps2_keyboard0102 #(parameter TIMEOUT_CYCLES=100000)(
 input clk,rst,ps2_clk,ps2_data,output reg [7:0] code,
 output reg pressed,extended,event_valid,output error);
wire [7:0] data;wire valid;
reg release_prefix,extended_prefix;
ps2_rx0102 #(TIMEOUT_CYCLES) receiver(clk,rst,ps2_clk,ps2_data,data,valid,error);
always @(posedge clk or posedge rst) begin
 if(rst) begin code<=0;pressed<=0;extended<=0;event_valid<=0;release_prefix<=0;extended_prefix<=0;end
 else begin
  event_valid<=0;
  if(error) begin release_prefix<=0;extended_prefix<=0;end
  else if(valid) begin
   if(data==8'he0) extended_prefix<=1;
   else if(data==8'hf0) release_prefix<=1;
   else if(data==8'haa||data==8'hfa) begin release_prefix<=0;extended_prefix<=0;end
   else begin
    code<=data;pressed<=!release_prefix;extended<=extended_prefix;event_valid<=1;
    release_prefix<=0;extended_prefix<=0;
   end
  end
 end
end
endmodule
