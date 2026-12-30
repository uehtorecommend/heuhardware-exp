`timescale 1ns/1ps

module uart_board0102(input clk20,reset,rx,output tx,output overflow,frame_error);
wire rst;reset_release0102 reset_filter(clk20,reset,rst);
uart_demo0102 #(.CLOCK_HZ(20000000)) uart(clk20,rst,rx,tx,overflow,frame_error);
endmodule
