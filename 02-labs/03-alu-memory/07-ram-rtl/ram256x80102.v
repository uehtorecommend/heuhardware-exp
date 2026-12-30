`timescale 1ns/1ps

module ram256x80102(input clock,wren,input [7:0] address,data,output reg [7:0] q);
reg [7:0] mem[0:255];

always @(posedge clock) begin
  q<=mem[address];
  if(wren) mem[address]<=data;
end
endmodule
