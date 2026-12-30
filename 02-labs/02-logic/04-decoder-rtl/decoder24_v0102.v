`timescale 1ns/1ps

module decoder24_v0102(input [1:0] ba, output [3:0] f);
assign f=4'b0001 << ba;
endmodule
