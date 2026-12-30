`timescale 1ns/1ps

module uart_demo0102 #(parameter CLOCK_HZ=50000000,BAUD=115200,HELLO_INTERVAL=CLOCK_HZ)(
 input clk,rst,rx,output tx,output reg overflow,output frame_error);
wire [7:0] rx_data;wire rx_valid,ready;
uart_rx0102 #(CLOCK_HZ,BAUD) receiver(clk,rst,rx,rx_data,rx_valid,frame_error);
reg [7:0] fifo[0:15];reg [3:0] wr,rd;reg [4:0] used;
reg [3:0] greeting_index;reg [7:0] greeting_byte;reg [31:0] greeting_timer;
wire greeting=greeting_index<13;
wire pop=!greeting&&used!=0&&ready;
wire push=rx_valid&&(used<16||pop);
wire valid=greeting||(used!=0);
uart_tx0102 #(CLOCK_HZ,BAUD) transmitter(clk,rst,greeting?greeting_byte:fifo[rd],valid,ready,tx);
always @* case(greeting_index)
 0:greeting_byte="H";1:greeting_byte="E";2:greeting_byte="L";
 3:greeting_byte="L";4:greeting_byte="O";5:greeting_byte=" ";
 6:greeting_byte="K";7:greeting_byte="O";8:greeting_byte="X";
 9:greeting_byte="I";10:greeting_byte="N";11:greeting_byte=13;
 12:greeting_byte=10;default:greeting_byte=0;
endcase
always @(posedge clk or posedge rst) begin
 if(rst) begin wr<=0;rd<=0;used<=0;greeting_index<=0;greeting_timer<=0;overflow<=0;end
 else begin
  if(greeting) begin
   greeting_timer<=0;
   if(ready)greeting_index<=greeting_index+1'b1;
  end else if(greeting_timer<HELLO_INTERVAL-1)greeting_timer<=greeting_timer+1'b1;
  else if(ready&&used==0&&!rx_valid)begin greeting_index<=0;greeting_timer<=0;end
  if(push) begin fifo[wr]<=rx_data;wr<=wr+1'b1;end
  if(pop) rd<=rd+1'b1;
  case({push,pop}) 2'b10:used<=used+1'b1;2'b01:used<=used-1'b1;default:;endcase
  if(rx_valid&&!push) overflow<=1;
 end
end
endmodule
