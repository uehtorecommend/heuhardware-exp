`timescale 1ns/1ps

module computer_shift_board0102(input clk50,reset,continuous,step,swb,swa,show_result,
 input [7:0] d0,output [31:0] display);
computer_board0102 #(.SHIFT(1)) system(clk50,reset,continuous,step,swb,swa,show_result,d0,display);
endmodule
