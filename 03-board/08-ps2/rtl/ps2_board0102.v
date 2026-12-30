`timescale 1ns/1ps

module ps2_board0102(input clk20,reset,ps2_clk,ps2_data,
 output speaker,output [7:0] code,output [3:0] note,output high_octave,error);
wire rst;reset_release0102 reset_filter(clk20,reset,rst);
wire [3:0] note_index;
ps2_piano0102 #(.CLOCK_HZ(20000000),.TIMEOUT_CYCLES(40000)) piano(
 clk20,rst,ps2_clk,ps2_data,speaker,code,note_index,error);
assign high_octave=note_index>7;
assign note=high_octave?note_index-4'd7:note_index;
endmodule
