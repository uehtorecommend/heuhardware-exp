`timescale 1ns/1ps

module ps2_piano0102 #(parameter CLOCK_HZ=50000000,TIMEOUT_CYCLES=100000)(
 input clk,rst,ps2_clk,ps2_data,output reg speaker,
 output [7:0] scan_code,output reg [3:0] note,output error);
wire pressed,extended,event_valid;
reg [7:0] active_code;reg [3:0] decoded_note;
reg [31:0] half_period,count;
ps2_keyboard0102 #(TIMEOUT_CYCLES) keyboard(clk,rst,ps2_clk,ps2_data,
 scan_code,pressed,extended,event_valid,error);
always @* begin
 case(scan_code)
  8'h16:decoded_note=1;8'h1e:decoded_note=2;8'h26:decoded_note=3;
  8'h25:decoded_note=4;8'h2e:decoded_note=5;8'h36:decoded_note=6;8'h3d:decoded_note=7;
  8'h3e,8'h15:decoded_note=8;8'h45,8'h1d:decoded_note=9;8'h24:decoded_note=10;
  8'h2d:decoded_note=11;8'h2c:decoded_note=12;8'h35:decoded_note=13;8'h3c:decoded_note=14;
  default:decoded_note=0;
 endcase
 case(note)
  1:half_period=CLOCK_HZ/524;2:half_period=CLOCK_HZ/588;
  3:half_period=CLOCK_HZ/660;4:half_period=CLOCK_HZ/698;
  5:half_period=CLOCK_HZ/784;6:half_period=CLOCK_HZ/880;7:half_period=CLOCK_HZ/988;
  8:half_period=CLOCK_HZ/1046;9:half_period=CLOCK_HZ/1174;
  10:half_period=CLOCK_HZ/1318;11:half_period=CLOCK_HZ/1396;
  12:half_period=CLOCK_HZ/1568;13:half_period=CLOCK_HZ/1760;14:half_period=CLOCK_HZ/1976;
  default:half_period=1;
 endcase
 if(half_period<1) half_period=1;
end
always @(posedge clk or posedge rst) begin
 if(rst) begin note<=0;active_code<=0;count<=0;speaker<=0;end
 else begin
  if(event_valid&&!extended) begin
   if(pressed&&decoded_note!=0) begin note<=decoded_note;active_code<=scan_code;count<=0;speaker<=0;end
   else if(!pressed&&scan_code==active_code) begin note<=0;count<=0;speaker<=0;end
  end else if(note==0) begin count<=0;speaker<=0;end
  else if(count>=half_period-1) begin count<=0;speaker<=!speaker;end
  else count<=count+1'b1;
 end
end
endmodule
