`timescale 1ns/1ps

module rom64x240102 #(parameter INIT_FILE="mem/ucode.mem")
 (input clock,input [5:0] address,output reg [23:0] q);
reg [23:0] mem[0:63];
initial $readmemh(INIT_FILE,mem);
always @(posedge clock) q<=mem[address];
endmodule
