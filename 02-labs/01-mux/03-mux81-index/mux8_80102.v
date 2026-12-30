`timescale 1ns/1ps

module mux8_80102(input [7:0] d0,d1,d2,d3,d4,d5,d6,d7,
              input [2:0] sel, output reg [7:0] y);
always @* case(sel)
  0:y=d0; 1:y=d1; 2:y=d2; 3:y=d3;
  4:y=d4; 5:y=d5; 6:y=d6; 7:y=d7;
  default:y=8'hxx;
endcase
endmodule
