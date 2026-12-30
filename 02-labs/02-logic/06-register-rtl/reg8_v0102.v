`timescale 1ns/1ps

module reg8_v0102(input clock, input [7:0] d, output reg [7:0] q);
always @(posedge clock) q<=d;
endmodule
